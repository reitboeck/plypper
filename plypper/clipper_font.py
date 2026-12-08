"""Bitmap fonts used by the Light Lib Clipper functions."""

from dataclasses import dataclass
from struct import unpack_from

from .flipper_rom import FONT_16
from .storage import FilePaths


@dataclass(frozen=True)
class Font:
    signature: str
    name: str
    height: int
    average_width: int
    glyphs: tuple
    first: int = 0
    fallback: int = 0
    fixed: bool = True
    bold: bool = False
    italic: bool = False
    strikeout: bool = False

    def glyph(self, character):
        index = character - self.first
        if not 0 <= index < len(self.glyphs):
            index = self.fallback
        return self.glyphs[index]

    def handle(self, number):
        return [self.signature, None, self.fixed, self.name, self.bold, self.italic,
                self.strikeout, self.height, self.average_width, 10, number]


def fnd_font(data):
    return Font("LLIBFND", "ROM", 16, 8, tuple(
        (8, tuple(data[start:start + 16])) for start in range(0, 4096, 16)
    ))


ROM_FONT = fnd_font(FONT_16)


def fnt_font(data):
    if len(data) < 118:
        return None
    version, size = unpack_from("<HI", data)
    table, entry = {0x0200: (118, "<HH"), 0x0300: (148, "<HI")}.get(version, (0, ""))
    if not table or not table <= size <= len(data) or unpack_from("<H", data, 66)[0]:
        return None
    fixed_width, height, _, average, _, first, last, fallback = unpack_from("<HHBHHBBB", data, 86)
    count = last - first + 1
    entry_size = 4 if version == 0x0200 else 6
    table_end = table + (count + 1) * entry_size
    if not 1 <= height <= 255 or count <= 0 or table_end > size:
        return None
    if version == 0x0300 and unpack_from("<I", data, 118)[0] & 0xEC:
        return None
    glyphs = []
    for index in range(count):
        width, offset = unpack_from(entry, data, table + index * entry_size)
        stride = (width + 7) // 8
        if width > 255 or stride and not table_end <= offset <= size - stride * height:
            return None
        # FNT stores vertical byte columns, even for glyphs more than eight pixels wide.
        rows = tuple(int.from_bytes(data[offset + row:offset + stride * height:height], "big")
                     >> (stride * 8 - width) for row in range(height))
        glyphs.append((width, rows))
    name_offset = unpack_from("<I", data, 105)[0]
    name = data[name_offset:size].partition(b"\0")[0].decode("cp437") if table_end <= name_offset < size else ""
    # Light Lib exposes these three header bytes in order in its font array.
    return Font("LLIBFNT", name, height, average, tuple(glyphs), first,
                fallback if fallback < count else 0, bool(fixed_width), *map(bool, data[80:83]))


def read_font(name, program):
    if not isinstance(name, str) or not name or "\0" in name:
        return None
    try:
        path = FilePaths.native(name)
        if not path.is_file() and not path.is_absolute():
            path = FilePaths.native(str(program.parent / path))
        if path.suffix.upper() not in (".FND", ".FNT"):
            return None
        data = path.read_bytes()
    except (OSError, ValueError):
        return None
    if path.suffix.upper() == ".FND":
        return fnd_font(data) if len(data) == 4096 else None
    return fnt_font(data)
