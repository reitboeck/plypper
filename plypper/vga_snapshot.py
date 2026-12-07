"""Pack Light Lib VGA screen images as 16-color planar data."""

from struct import pack, unpack_from


BLOCK_BYTES = 20480
BLOCK_LENGTH = BLOCK_BYTES + 8
HEADER_LENGTH = 6
PLANES = (8, 4, 2, 1)
PIXEL_BITS = (128, 64, 32, 16, 8, 4, 2, 1)


def capture(surface, x, y, columns, rows, cell_width, cell_height):
    width, height = columns * cell_width, rows * cell_height
    plane_width = width // 8
    block_rows = BLOCK_BYTES // (plane_width * 4)
    blocks = []
    for first in range(0, height, block_rows):
        lines = min(height - first, block_rows)
        data = bytearray(BLOCK_LENGTH)
        data[:HEADER_LENGTH] = pack("<HHH", width, lines, 0)
        pos = HEADER_LENGTH
        for line in range(y + first, y + first + lines):
            start = line * surface.width + x
            pixels = surface.pixels[start:start + width]
            for plane in PLANES:
                for offset in range(0, width, 8):
                    data[pos] = sum(bit for color, bit in zip(pixels[offset:offset + 8], PIXEL_BITS) if color & plane)
                    pos += 1
        blocks.append(data.decode("cp437"))
    return [rows, columns, block_rows, len(blocks), height, BLOCK_LENGTH, *blocks, None]


def restore(surface, x, y, width, height, snapshot):
    blocks = decode_blocks(snapshot)
    line = 0
    for pixels_wide, lines, data in blocks:
        plane_width = pixels_wide // 8
        stride = plane_width * 4
        visible = min(width, pixels_wide)
        for row in range(min(lines, height - line)):
            start = HEADER_LENGTH + row * stride
            destination = (y + line + row) * surface.width + x
            colors = bytearray(visible)
            for plane, mask in enumerate(PLANES):
                offset = start + plane * plane_width
                for column, value in enumerate(data[offset:offset + visible // 8]):
                    if value:
                        pixel = column * 8
                        for index, bit in enumerate(PIXEL_BITS, pixel):
                            if value & bit:
                                colors[index] |= mask
            surface.pixels[destination:destination + visible] = colors
        line += lines
        if line >= height:
            break


def decode_blocks(snapshot):
    if (len(snapshot) < 8 or type(snapshot[3]) is not int or
            not 1 <= snapshot[3] <= len(snapshot) - 6):
        raise ValueError("Invalid VGA screen buffer")
    blocks = []
    for block in snapshot[6:6 + snapshot[3]]:
        if not isinstance(block, str) or len(block) != BLOCK_LENGTH:
            raise ValueError("Invalid VGA screen block")
        data = block.encode("cp437")
        width, height = unpack_from("<HH", data)
        if not width or width % 8 or not height or width // 2 * height > BLOCK_BYTES:
            raise ValueError("Invalid VGA screen block dimensions")
        blocks.append((width, height, data))
    return blocks
