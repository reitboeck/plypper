"""Light Lib's ordered RGB reduction for 16-color VGA bitmaps."""

from itertools import product


# Light Lib's RGB values for matching colors differ from the displayed VGA DAC palette.
MATCH_PALETTE = (
    (0, 0, 0), (0, 0, 128), (0, 128, 0), (0, 128, 128),
    (128, 0, 0), (128, 0, 128), (128, 128, 0), (192, 192, 192),
    (128, 128, 128), (0, 0, 255), (0, 255, 0), (0, 255, 255),
    (255, 0, 0), (255, 0, 255), (255, 255, 0), (255, 255, 255),
)
HALFTONE = (
    (0, 25, 6, 31, 1, 27, 7, 33),
    (38, 12, 44, 19, 39, 14, 46, 20),
    (9, 35, 3, 28, 11, 36, 4, 30),
    (47, 22, 41, 15, 49, 23, 43, 17),
    (2, 27, 8, 34, 0, 26, 7, 32),
    (40, 15, 47, 21, 39, 13, 45, 19),
    (11, 37, 5, 31, 10, 35, 3, 29),
    (50, 24, 43, 18, 48, 23, 42, 16),
)
HALFTONE_LEVELS = tuple(
    bytes(value // 51 + (value % 51 > threshold) for value in range(256))
    for threshold in range(51)
)
DIB_BLOCK_BYTES = 16 * 1024


def nearest_color(rgb, palette):
    gray = rgb[0] == rgb[1] == rgb[2]
    best_distance = float("inf")
    best_index = 0
    for index, color in enumerate(palette):
        distance = sum((value - component) ** 2 for value, component in zip(rgb, color))
        if distance == 0:
            return index
        if distance < best_distance:
            best_distance = distance
            if gray == (color[0] == color[1] == color[2]) or distance < 8000:
                best_index = index
    return best_index


COLOR_CUBE = bytes(nearest_color(rgb, MATCH_PALETTE) for rgb in product(range(0, 256, 51), repeat=3))


def indexed_palette(palette):
    # The 256-entry working palette reserves the first 16 entries for VGA colors.
    if len(palette) > 240:
        working = (*MATCH_PALETTE, *palette[:240])
        palette = palette[:240] + [working[nearest_color(rgb, working)] for rgb in palette[240:]]
    return palette


def dithered_color(red, green, blue, threshold):
    levels = HALFTONE_LEVELS[threshold]
    return COLOR_CUBE[levels[red] * 36 + levels[green] * 6 + levels[blue]]


def dither_rows(rows, width, stride, palette=None):
    block_rows = max(1, DIB_BLOCK_BYTES // stride)
    if palette is not None:
        palette = indexed_palette(palette)
        colors = tuple(bytes(dithered_color(*rgb, threshold) for threshold in range(51)) for rgb in palette)
    pixels = bytearray()
    for row, line in enumerate(rows):
        pattern = HALFTONE[(row % block_rows) & 7]
        if palette is None:
            for x in range(width):
                blue, green, red = line[x * 3:x * 3 + 3]
                pixels.append(dithered_color(red, green, blue, pattern[x & 7]))
        else:
            pixels.extend(colors[index][pattern[x & 7]] for x, index in enumerate(line))
    return bytes(pixels)
