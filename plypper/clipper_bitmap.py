"""Load Windows bitmaps and icons used by CA-Clipper graphic controls."""

from dataclasses import dataclass
from struct import unpack_from

from .clipper_dither import dither_rows
from .storage import FilePaths, data_path
from .terminal import VGA_PALETTE


VGA_RGB = tuple(bytes.fromhex(color[1:]) for color in VGA_PALETTE)
NIBBLES = tuple(bytes((value >> 4, value & 15)) for value in range(256))
BI_RGB, BI_RLE8, BI_RLE4 = 0, 1, 2
RLE_DEPTH = {BI_RLE8: 8, BI_RLE4: 4}
MAX_RLE_PIXELS = 4096 * 4096


@dataclass(frozen=True)
class Bitmap:
    width: int
    height: int
    pixels: bytes
    transparent: bytes = b""


# A neutral stand-in for the 16-pixel image supplied when a program omits the filename.
DEFAULT_BITMAP = Bitmap(16, 16, bytes(16) + (b"\0" + b"\x01" * 14 + b"\0") * 14 + bytes(16))


def gbmp_load(vm, name=None, *_):
    if not isinstance(name, str):
        bitmap = DEFAULT_BITMAP
    else:
        bitmap = named_bitmap(vm.program_path, name)
    return [bitmap.width, bitmap.height, bitmap] if bitmap is not None else None


def named_bitmap(program, name):
    if "\0" in name:
        return None
    local_name = name.replace("\\", "/")
    if local_name.startswith("./"):
        local_name = local_name[2:]
    if not any(char in local_name for char in ":/"):
        return bitmap_resource(program, local_name)
    try:
        return decode_bitmap(FilePaths.native(name).read_bytes())
    except (OSError, ValueError):
        return None


def bitmap_resource(program, name):
    if not isinstance(name, str) or not name or any(ch in name for ch in ":/\\\0"):
        return None
    try:
        library_path = data_path(program.with_suffix(".bml"), "")
        data = library_member(library_path.read_bytes(), name) if library_path.is_file() else None
        if data is None:
            data = data_path(program.parent / name, "").read_bytes()
    except (OSError, ValueError):
        return None
    return decode_bitmap(data)


def decode_bitmap(data):
    return read_icon(data) if data.startswith(b"\0\0\1\0") else read_bitmap(data)


def library_member(library, name):
    if len(library) < 14 or library[:4] != b"BML(":
        return None
    count, start, directory = unpack_from("<HII", library, 4)
    if not 14 <= start <= directory or directory + 24 * count > len(library):
        return None
    for entry in range(directory, directory + 24 * count, 24):
        member = library[entry:entry + 13].split(b"\0", 1)[0].decode("cp437")
        if member.casefold() == name.casefold():
            offset, length = unpack_from("<II", library, entry + 16)
            if start <= offset <= offset + length <= directory:
                return library[offset:offset + length]
            return None
    return None


def read_bitmap(data):
    if len(data) < 54 or data[:2] != b"BM":
        return None
    return read_dib(data[14:], unpack_from("<I", data, 10)[0] - 14)


def read_icon(data):
    if len(data) < 22 or not unpack_from("<H", data, 4)[0]:
        return None
    size, offset = unpack_from("<II", data, 14)
    if offset < 22 or offset + size > len(data):
        return None
    return read_dib(data[offset:offset + size], icon=True)


def read_dib(data, offset=None, *, icon=False):
    if len(data) < 40:
        return None
    header, width, height, planes, depth, compression = unpack_from("<IiiHHI", data)
    if header < 40 or width <= 0 or height == 0 or planes != 1 or depth not in (4, 8, 24):
        return None
    if compression != BI_RGB and (height < 0 or RLE_DEPTH.get(compression) != depth):
        return None
    if icon:
        if width % 16 or height <= 0 or height % 32 or depth != 4 or compression != BI_RGB:
            return None
        height //= 2
    colors_used = unpack_from("<I", data, 32)[0]
    count = (colors_used or 1 << depth) if depth <= 8 else colors_used
    if offset is None:
        offset = header + count * 4
    if (depth <= 8 and count > 1 << depth) or not header + count * 4 <= offset <= len(data):
        return None
    stride = ((width * depth + 31) // 32) * 4
    end = offset + stride * abs(height)
    order = range(abs(height) - 1, -1, -1) if height > 0 else range(-height)
    if compression == BI_RGB:
        if end > len(data):
            return None
        packed_width = (width * depth + 7) // 8
        rows = (data[offset + row * stride:offset + row * stride + packed_width] for row in order)
        if depth == 4:
            rows = (b"".join(NIBBLES[value] for value in line)[:width] for line in rows)
    else:
        size = unpack_from("<I", data, 20)[0]
        if size and offset + size > len(data):
            return None
        encoded = data[offset:offset + size] if size else data[offset:]
        decoded = decode_rle(encoded, width, height, depth)
        if decoded is None:
            return None
        rows = (decoded[row * width:(row + 1) * width] for row in order)

    if depth == 24:
        pixels = dither_rows(rows, width, stride)
    else:
        palette = [(data[pos + 2], data[pos + 1], data[pos]) for pos in range(header, header + count * 4, 4)]
        palette.extend([(0, 0, 0)] * ((1 << depth) - count))
        if depth == 8:
            pixels = dither_rows(rows, width, stride, palette)
        else:
            mapping = bytes(min(range(16), key=lambda index: sum(
                (value - component) ** 2 for value, component in zip(color, VGA_RGB[index])
            )) for color in palette)
            pixels = b"".join(bytes(mapping[index] for index in line) for line in rows)

    transparent = b""
    if icon:
        # Light Lib reads successive width/8 mask bytes, including on 16-pixel icons.
        mask_width = width // 8
        if end + mask_width * height > len(data):
            return None
        transparent = bytes(bool(data[end + row * mask_width + x // 8] & (128 >> (x % 8)))
                            for row in order for x in range(width))
    return Bitmap(width, abs(height), pixels, transparent)


def decode_rle(data, width, height, depth):
    # A delta can skip most of the raster, so the file length cannot bound this allocation.
    if width * height > MAX_RLE_PIXELS:
        return None
    pixels = bytearray(width * height)
    offset = x = y = 0
    while offset + 2 <= len(data):
        count, value = data[offset:offset + 2]
        offset += 2
        if count:
            pattern = NIBBLES[value] if depth == 4 else bytes((value,))
            run = (pattern * ((count + len(pattern) - 1) // len(pattern)))[:count]
        elif value == 0:
            x, y = 0, y + 1
            if y > height:
                return None
            continue
        elif value == 1:
            return pixels
        elif value == 2:
            if offset + 2 > len(data):
                return None
            x, y = x + data[offset], y + data[offset + 1]
            offset += 2
            if x > width or y >= height:
                return None
            continue
        else:
            count = value
            length = (count + 1) // 2 if depth == 4 else count
            end = offset + length + (length & 1)
            if end > len(data):
                return None
            literal = data[offset:offset + length]
            offset = end
            run = b"".join(NIBBLES[byte] for byte in literal)[:count] if depth == 4 else literal
        if y >= height or x + count > width:
            return None
        start = y * width + x
        pixels[start:start + count] = run
        x += count
    return None
