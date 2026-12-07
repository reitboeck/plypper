"""Load indexed Windows bitmaps used by CA-Clipper graphic controls."""

from dataclasses import dataclass
from struct import unpack_from

from .storage import data_path
from .terminal import VGA_PALETTE


VGA_RGB = tuple(bytes.fromhex(color[1:]) for color in VGA_PALETTE)


@dataclass(frozen=True)
class Bitmap:
    width: int
    height: int
    pixels: bytes
    transparent: bytes = b""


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
    if header < 40 or width <= 0 or height == 0 or planes != 1 or depth not in (4, 8) or compression:
        return None
    if icon:
        if width % 16 or height <= 0 or height % 32 or depth != 4:
            return None
        height //= 2
    count = unpack_from("<I", data, 32)[0] or 1 << depth
    if offset is None:
        offset = header + count * 4
    stride = ((width * depth + 31) // 32) * 4
    end = offset + stride * abs(height)
    if count > 1 << depth or header + count * 4 > offset or end > len(data):
        return None
    palette = []
    for pos in range(header, header + count * 4, 4):
        b, g, r = data[pos:pos + 3]
        palette.append(min(range(16), key=lambda index: sum(
            (value - component) ** 2 for value, component in zip((r, g, b), VGA_RGB[index])
        )))
    palette.extend([0] * ((1 << depth) - count))
    scanlines = range(abs(height) - 1, -1, -1) if height > 0 else range(-height)
    pixels = bytearray()
    for row in scanlines:
        line = data[offset + row * stride:offset + (row + 1) * stride]
        for x in range(width):
            bit = x * depth
            index = (line[bit // 8] >> (8 - depth - bit % 8)) & ((1 << depth) - 1)
            pixels.append(palette[index])
    transparent = b""
    if icon:
        # Light Lib reads successive width/8 mask bytes, including on 16-pixel icons.
        mask_width = width // 8
        if end + mask_width * height > len(data):
            return None
        transparent = bytes(bool(data[end + row * mask_width + x // 8] & (128 >> (x % 8)))
                            for row in scanlines for x in range(width))
    return Bitmap(width, abs(height), bytes(pixels), transparent)
