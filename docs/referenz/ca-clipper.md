# Original CA-Clipper 5.3 libraries

[Deutsch](ca-clipper.de.md) · [DOS comparison suite](../../referenz/dos/README.md)

These cases use the libraries supplied with CA-Clipper 5.3. The [EXTEND.LIB OMF inventory](../../referenz/dos/fall219/erwartet/EXPORTS.TXT) lists the 190 public symbols from the tested original, including internal TBrowse, report and label entry points.

| Library | Newly verified functions | Comparison |
| --- | --- | --- |
| `EXTEND.LIB` | `AMPM()`, `DAYS()`, `ELAPTIME()`, `SECS()`, `TSTRING()`, `LENNUM()`, `MOD()`, `FKLABEL()`, `FKMAX()`, `GETE()`, `RAT()`, `PAD()`, `PADC()`, `PADL()`, `PADR()`, `ISLOWER()`, `ISUPPER()`, `SOUNDEX()`, `HARDCR()`, `MEMOTRAN()`, `MEMOLINE()` and `READKEY()` | [Case 219](../../referenz/dos/fall219/README.md) |
| `CLIPPER.LIB` | `ATAIL()`, `DBTABLEEXT()`, `HEADER()`, `RECSIZE()`, `LUPDATE()`, `DBRLOCKLIST()` and `DBRUNLOCK()` | [Case 220](../../referenz/dos/fall220/README.md) |
| `EXTEND.LIB` and `CLIPPER.LIB` | `ADIR()`, `DEFPATH()`, `MAKEDIR()` and DOS paths in `FCREATE()` and `FOPEN()` | [Case 221](../../referenz/dos/fall221/README.md) |
| `EXTEND.LIB` and `CLIPPER.LIB` | `MLPos()`, `MLCToPos()` and `MPosToLC()` | [Case 222](../../referenz/dos/fall222/README.md) |
| `EXTEND.LIB` | `CurDir()`, `DirChange()`, `DirRemove()`, `DiskChange()`, `DiskName()`, `DiskSpace()`, `IsDisk()`, `MakeDir()` | [Case 223](../../referenz/dos/fall223/README.md) |
| `EXTEND.LIB` | All 14 `_COLOR` exports for color pairs and default palettes | [Case 224](../../referenz/dos/fall224/README.md) |
| `CLIPPER.LIB` | `DbInfo()`, `DbFieldInfo()`, `DbRecordInfo()` and `FCount()` | [Case 225](../../referenz/dos/fall225/README.md) |
| `CLIPPER.LIB` | `DbRelation()` and `DbRSelect()` | [Case 226](../../referenz/dos/fall226/README.md) |
| `CLIPPER.LIB` | `DbOrderInfo()` for NTX and CDX | [Case 227](../../referenz/dos/fall227/README.md) |
| `CLIPPER.LIB` | `RddList()` and `RddRegister()` | [Cases 228–233](../../referenz/dos/fall228/README.md) |
| `CLIPPER.LIB` | Extended `DbOrderInfo()` operations for NTX and CDX, results for NDX and MDX | [Case 234](../../referenz/dos/fall234/README.md) · [Case 235](../../referenz/dos/fall235/README.md) · [Case 236](../../referenz/dos/fall236/README.md) · [Case 237](../../referenz/dos/fall237/README.md) |
| `CLIPPER.LIB` | Order lists, key navigation, index builds, scoped relations and driver selection | [Case 238](../../referenz/dos/fall238/README.md) · [Case 239](../../referenz/dos/fall239/README.md) · [Case 240](../../referenz/dos/fall240/README.md) · [Case 241](../../referenz/dos/fall241/README.md) · [Case 242](../../referenz/dos/fall242/README.md) |
| `CLIPPER.LIB` | Field and memory variable blocks from `VBLOCK` | [Case 243](../../referenz/dos/fall243/README.md) · [Case 244](../../referenz/dos/fall244/README.md) |
| `CLIPPER.LIB` | Display buffering and palette functions from `GT` and `COLOR` | [Case 245](../../referenz/dos/fall245/README.md) |
| `CLIPPER.LIB` | Standard streams, screen and printer output, and `Alert()` | [Case 246](../../referenz/dos/fall246/README.md) · [Case 247](../../referenz/dos/fall247/README.md) · [Case 248](../../referenz/dos/fall248/README.md) |
| `CLIPPER.LIB` | Screen-only output, monitor state, and peeking at pending keys | [Case 249](../../referenz/dos/fall249/README.md) · [Case 250](../../referenz/dos/fall250/README.md) · [Case 251](../../referenz/dos/fall251/README.md) |
| `CLIPPER.LIB` | National messages and yes/no responses from `NATMSGS` | [Case 252](../../referenz/dos/fall252/README.md) |
| `CLIPPER.LIB` | File, NUL, and console device modes from `PHILES` | [Case 253](../../referenz/dos/fall253/README.md) · [Case 254](../../referenz/dos/fall254/README.md) |
| `CLIPPER.LIB` | GET state, update status, and READ format blocks | [Case 255](../../referenz/dos/fall255/README.md) · [Case 256](../../referenz/dos/fall256/README.md) |
| `CLIPPER.LIB` | Text GET construction and direct validation | [Case 257](../../referenz/dos/fall257/README.md) · [Case 258](../../referenz/dos/fall258/README.md) |
| `CLIPPER.LIB` | Text GET key handling and SET KEY blocks | [Case 259](../../referenz/dos/fall259/README.md) · [Case 260](../../referenz/dos/fall260/README.md) |
| `CLIPPER.LIB` | `GetReader()`, custom text readers, and the status row | [Case 261](../../referenz/dos/fall261/README.md) · [Case 262](../../referenz/dos/fall262/README.md) |
| `CLIPPER.LIB` | `ShowGetMsg()`, `EraseGetMsg()`, `@ … GET … MESSAGE`, `READ MSG AT` (GET status messages in text mode) | [Case 263](../../referenz/dos/fall263/README.md) · [Case 264](../../referenz/dos/fall264/README.md) |
| `CLIPPER.LIB` | `ReadStats()`, `__SetFormat()`, `__KillRead()` | [Case 265](../../referenz/dos/fall265/README.md) · [Case 266](../../referenz/dos/fall266/README.md) |
| `CLIPPER.LIB` | `GUIPreValidate()`, `GUIPostValidate()` | [Case 267](../../referenz/dos/fall267/README.md) · [Case 268](../../referenz/dos/fall268/README.md) |
| `CLIPPER.LIB` | `GUIApplyKey()`, `TBApplyKey()` | [Case 269](../../referenz/dos/fall269/README.md) · [Case 270](../../referenz/dos/fall270/README.md) |
| `CLIPPER.LIB` | `GUIReader()`, `TBReader()`, `TBrowse:SetKey()` and `TBrowse:ApplyKey()` | [Case 271](../../referenz/dos/fall271/README.md) · [Case 272](../../referenz/dos/fall272/README.md) |
| `CLIPPER.LIB` | Mouse position, visibility, and clicks in the GetList | [Case 273](../../referenz/dos/fall273/README.md) · [Case 274](../../referenz/dos/fall274/README.md) |
| `CLIPPER.LIB` | Hit testing and mouse navigation in radio groups, push buttons, and TBrowse | [Case 275](../../referenz/dos/fall275/README.md) · [Case 276](../../referenz/dos/fall276/README.md) |
| `CLIPPER.LIB` | Mouse positioning, caption shortcuts, and validated focus transfers in text GETs | [Case 277](../../referenz/dos/fall277/README.md) · [Case 278](../../referenz/dos/fall278/README.md) |
| `CLIPPER.LIB` | Text-mode TopBarMenu, PopUpMenu, MenuItem, and READ MENU | [Case 279](../../referenz/dos/fall279/README.md) · [Case 280](../../referenz/dos/fall280/README.md) |
| `CLIPPER.LIB` | Menu shortcuts with a return ID and status messages | [Case 281](../../referenz/dos/fall281/README.md) |
| `CLIPPER.LIB` | Mouse state save and restore and configurable double-click threshold | [Case 282](../../referenz/dos/fall282/README.md) |
| `CLIPPER.LIB` | Standalone CheckBox and PushButton objects, including integration with GUIReader | [Case 283](../../referenz/dos/fall283/README.md) · [Case 284](../../referenz/dos/fall284/README.md) |
| `CLIPPER.LIB` | Standalone RadioButto and RadioGroup objects with numeric and character GET bindings | [Case 285](../../referenz/dos/fall285/README.md) · [Case 286](../../referenz/dos/fall286/README.md) |
| `CLIPPER.LIB` | Standalone ListBox and drop-down mode, ScrollBar and vertical list scrolling with the mouse | [Case 287](../../referenz/dos/fall287/README.md) · [Case 288](../../referenz/dos/fall288/README.md) · [Case 289](../../referenz/dos/fall289/README.md) · [Case 290](../../referenz/dos/fall290/README.md) |
| `CLIPPER.LIB` | ListBox GET with drop-down mode, scroll bar, callbacks and mouse input during READ | [Case 291](../../referenz/dos/fall291/README.md) · [Case 292](../../referenz/dos/fall292/README.md) |
| `CLIPPER.LIB` | `SEND` and `GUISEND` on CheckBox, PushButton, RadioGroup and TBrowse GETs | [Case 293](../../referenz/dos/fall293/README.md) · [Case 294](../../referenz/dos/fall294/README.md) |
| `CLIPPER.LIB` | Text GET with `SEND`, bitmap and pixel clauses on GUI GETs in text mode | [Case 295](../../referenz/dos/fall295/README.md) · [Case 296](../../referenz/dos/fall296/README.md) |
| `CLIPPER.LIB` and `LLIBG.LIB` | `SET VIDEOMODE`, `GMODE()` and `GGETPIXEL()` when switching between text and VGA | [Case 297](../../referenz/dos/fall297/README.md) · [Case 298](../../referenz/dos/fall298/README.md) |
| `CLIPPER.LIB` and `LLIBG.LIB` | VGA screen snapshots and graphical bitmap controls | [Case 299](../../referenz/dos/fall299/README.md) · [Case 300](../../referenz/dos/fall300/README.md) |
| `CLIPPER.LIB` and `LLIBG.LIB` | VGA dithering for 8-bit and 24-bit BMPs, RLE4 and RLE8 in Plypper | [Case 301](../../referenz/dos/fall301/README.md) · [Case 302](../../referenz/dos/fall302/README.md) |
| `LLIBG.LIB` | Bitmap arrays, VGA clipping, pixels, lines, and rectangles | [Case 303](../../referenz/dos/fall303/README.md) · [Case 304](../../referenz/dos/fall304/README.md) · [Case 305](../../referenz/dos/fall305/README.md) · [Case 306](../../referenz/dos/fall306/README.md) |
| `LLIBG.LIB` | 3-D frames and polygons | [Case 307](../../referenz/dos/fall307/README.md) · [Case 308](../../referenz/dos/fall308/README.md) |
| `LLIBG.LIB` | Ellipses, pie sectors, and transparent VGA text | [Case 309](../../referenz/dos/fall309/README.md) · [Case 310](../../referenz/dos/fall310/README.md) |
| `LLIBG.LIB` | Palette, exclusion regions, and VGA fonts | [Case 311](../../referenz/dos/fall311/README.md) · [Case 312](../../referenz/dos/fall312/README.md) · [Case 313](../../referenz/dos/fall313/README.md) |
| `CLIPPER.LIB` | Activation stack with `ProcName()`, `ProcLine()`, and `ProcFile()` | [Case 314](../../referenz/dos/fall314/README.md) · [Case 315](../../referenz/dos/fall315/README.md) |
| `CLIPPER.LIB` | `Inkey()` wait modes and event masks, and `SET TYPEAHEAD` | [Case 316](../../referenz/dos/fall316/README.md) · [Case 317](../../referenz/dos/fall317/README.md) |
| `CLIPPER.LIB` | Debugger control with `AltD()`, `Alt+D`, and `Set(_SET_DEBUG)` | [Case 318](../../referenz/dos/fall318/README.md) · [Case 319](../../referenz/dos/fall319/README.md) |
| `CLIPPER.LIB` | `EXP()`, `LOG()`, and `SQRT()` with rounding, argument errors, and replacement values from the error block | [Case 320](../../referenz/dos/fall320/README.md) |
| `CLIPPER.LIB` / `EXTEND.LIB` | `ISALPHA()`, `ISDIGIT()`, `STUFF()`, and `MLCOUNT()` | [Case 321](../../referenz/dos/fall321/README.md) |

`DBRLOCKLIST()` returns individually locked records in the order they were locked. `DBRUNLOCK(n)` releases a single record. `LUPDATE()` reads the DBF header date using 1900 as the base year, as CA-Clipper 5.3 does. `ADIR()` returns the number of matches and fills only existing slots in the supplied arrays. `MAKEDIR()` returns positive DOS error codes.

```sh
python3 referenz/programm.py fall219 fall220 fall221 fall222 fall223 fall224 fall225 fall226 fall227 fall228 fall229 fall230 fall231 fall232 fall233 fall234 fall235 fall236 fall237 fall238 fall239 fall240 fall241 fall242 fall243 fall244 fall245 fall246 fall247 fall248 fall249 fall250 fall251 fall252 fall253 fall254 fall255 fall256 fall257 fall258 fall259 fall260 fall261 fall262 fall263 fall264 fall265 fall266 fall267 fall268 fall269 fall270 fall271 fall272 fall273 fall274 fall275 fall276 fall277 fall278 fall279 fall280 fall281 fall282 fall283 fall284 fall285 fall286 fall287 fall288 fall289 fall290 fall291 fall292 fall293 fall294 fall295 fall296 fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313 fall314 fall315 fall316 fall317 fall318 fall319 fall320 fall321
python3 referenz/programm.py --dos fall219 fall220 fall221 fall222 fall223 fall224 fall225 fall226 fall227 fall228 fall229 fall230 fall231 fall232 fall233 fall234 fall235 fall236 fall237 fall238 fall239 fall240 fall241 fall242 fall243 fall244 fall245 fall246 fall247 fall248 fall249 fall250 fall251 fall252 fall253 fall254 fall255 fall256 fall257 fall258 fall259 fall260 fall261 fall262 fall263 fall264 fall265 fall266 fall267 fall268 fall269 fall270 fall271 fall272 fall273 fall274 fall275 fall276 fall277 fall278 fall279 fall280 fall281 fall282 fall283 fall284 fall285 fall286 fall287 fall288 fall289 fall290 fall291 fall292 fall293 fall294 fall295 fall296 fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313 fall314 fall315 fall316 fall317 fall318 fall319 fall320 fall321
```

`RddList([nType])` returns the visible drivers in registration order. `RDDSYS.CH` defines `RDT_FULL`, `RDT_TRANSFER` and `RDT_HIDDEN`. The standard startup registers `DBF` and `DBFNTX`. `REQUEST` and text transfer statements can add drivers at startup. [Startup order and filters](../../referenz/dos/fall228/README.md) · [Text transfer](../../referenz/dos/fall231/README.md)

`RddRegister(cName [, nType])` registers an available driver and returns `NIL`. Plypper supplies the built-in driver implementations. Under DOS the relevant driver must be linked. Duplicate or unavailable drivers and names longer than eight characters terminate the program. [Explicit registration](../../referenz/dos/fall229/README.md) · [Fatal errors](../../referenz/dos/fall230/README.md)

`DbOrderInfo()` uses the constants in `ORD.CH`. Support for the extended operations depends on the driver. CDX distinguishes filtered and raw key counts and positions. Both honor the scope. NTX index handles support reads and seeks in Plypper. [CA-Clipper 5.3 reference](https://harbour.github.io/ng/c53g01c/ng2a6f6.html)

All 75 public PRG symbols in the nine examined RDD and order modules of the local `CLIPPER.LIB` map to Plypper functions. The native C driver tables and internal `__DB…` helpers belong to the native runtime ABI. [CA-Clipper function reference](https://harbour.github.io/ng/c53g01c/ng797cd.html)

### Building indexes

The `INDEX` comparison covers record selection, controlling order, and custom CDX tags against the original NTX and CDX drivers. `SET OPTIMIZE` stores the setting. Case 326 verifies keys with and without `NOOPTIMIZE`. Plypper applies filters record by record. [Case 326](../../referenz/dos/fall326/README.md)

### Reports and labels

For the tested layouts, `REPORT FORM` file output supports page headers, fixed page length, double spacing, two levels of grouping, and `PLAIN SUMMARY`. `LABEL FORM` preserves blank rows and column gaps. `SAMPLE` prints a test row and can repeat it on request. [Case 327 byte comparison](../../referenz/dos/fall327/README.md)

### LLIBG.LIB verification

Cases 297–313 compare text and VGA modes, pixels, palettes, clipping, and graphical GETs with the DOS original. The reference run uses Light Lib 4.22. An older build reports a different library version in `GMODE()` in case 297. The entire suite can be run locally against the recorded reference. Add `--dos` to run a fresh DOS comparison.

DOS reads the RLE4 and RLE8 command bytes in the samples as pixel data. Plypper decodes those bytes and compares its pixels with the uncompressed files from the same DOS run. The built-in fonts differ by nine pixels in the tested glyph. Both cases record separate expected outputs. [RLE4 and RLE8](../../referenz/dos/fall302/README.md) · [Glyph comparison](../../referenz/dos/fall310/README.md)

```sh
python3 referenz/programm.py fall297 fall298 fall299 fall300 fall301 fall302 fall303 fall304 fall305 fall306 fall307 fall308 fall309 fall310 fall311 fall312 fall313
```
