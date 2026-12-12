# CA-Clipper 5.3 function reference

[Deutsch](clipper-funktionen.de.md)

The signatures show the calls available in Plypper's documented profiles. Database functions use the current work area unless qualified by an alias. Record numbers, array indexes, and character positions usually start at 1. Text coordinates start at 0. [Commands](clipper-befehle.md) · [Clipper Tools](clipper-tools.md)

## Arrays and code blocks

| Call | Result and effect |
| --- | --- |
| `ARRAY(nSize [, nSize, …])` | Creates an array initialized to `NIL`, with multiple dimensions if supplied. |
| `AADD(aArray, xValue)` | Appends and returns the value. |
| `ACLONE(aArray)` | Copies the array, including nested arrays. |
| `ACOPY(aSource, aDestination [, nStart [, nCount [, nDestinationStart]]])` | Copies elements in the specified range and returns the destination array. Nested arrays retain their references. |
| `ADEL(aArray [, nPosition])` | Removes the element, shifts later elements left, and puts `NIL` in the last slot. The array length stays the same. |
| `AINS(aArray [, nPosition])` | Inserts `NIL`, shifts the remaining elements right, and drops the last element. |
| `AFILL(aArray, xValue [, nStart [, nCount]])` | Fills elements and returns the array. |
| `ASIZE(aArray, nLength)` | Shrinks or grows the array. New elements are `NIL`. |
| `ASCAN(aArray, xValueOrBlock [, nStart [, nCount]])` | Returns the first matching position or 0. A supplied block returns `.T.` for a match. |
| `AEVAL(aArray, bAction [, nStart [, nCount]])` | Calls the block with each element and its position. Returns the array. |
| `ASORT(aArray [, nStart [, nCount [, bLess]]])` | Sorts the array in place. The comparison block returns whether its first argument should be ordered before the second. |
| `EVAL(bBlock [, Arguments])` | Evaluates a code block and returns its result. |

[Array reference cases](../../referenz/dos/fall16) · [Code blocks](../../referenz/dos/fall21)

## Strings and picture masks

| Call | Result and effect |
| --- | --- |
| `LEN(cTextOrArray)` | Returns the number of characters or the array length. |
| `ASC(cText)`, `CHR(nByte)` | Read the CP437 byte value of the first character or create the character for a byte. |
| `LEFT(cText, nCount)`, `RIGHT(cText, nCount)` | Return up to the specified number of characters from the left or right edge. |
| `SUBSTR(cText, nStart [, nCount])` | Returns a substring from the given position. With no count, it extends to the end. Negative positions count back from the end. |
| `AT(cSearch, cText)` | Returns the first match position or 0. |
| `STRTRAN(cText, cSearch [, cReplacement [, nFirstMatch [, nCount]]])` | Replaces occurrences, optionally starting at a specified match and limiting the number of replacements. |
| `ISALPHA(cText)`, `ISDIGIT(cText)` | Test whether the first character is an ASCII letter or digit, respectively. |
| `STUFF(cText, nStart, nLength, cReplacement)` | Replaces a substring. Start and length are interpreted as unsigned 16-bit integers. |
| `MLCOUNT(cMemo [, nWidth [, nTab [, lWordWrap]]])` | Counts memo lines. A trailing hard break adds no extra line. [DOS comparison](../../referenz/dos/fall321/README.md) |
| `ALLTRIM(cText)`, `LTRIM(cText)`, `RTRIM(cText)` | Trim spaces from both ends, the left end, or the right end, respectively. |
| `LOWER(cText)`, `UPPER(cText)` | Convert case within the supported character profile. |
| `REPLICATE(cText, nCount)`, `SPACE(nCount)` | Repeat a string or generate a string of spaces, respectively. |
| `TRANSFORM(xValue, cMask)` | Formats a value with a Clipper picture mask. The documented formats also work in `SAY` and `GET`. |
| `EMPTY(xValue)` | Checks for a type-specific empty value, such as empty text, zero, false, or an empty date. |
| `NATIONMSG([nMessage])` | Returns a message from the English CA-Clipper profile. [DOS comparison](../../referenz/dos/fall252/README.md) |
| `ISAFFIRM(cReply)`, `ISNEGATIVE(cReply)` | Check for an initial `Y` or `N`, respectively, ignoring case. [DOS comparison](../../referenz/dos/fall252/README.md) |

[String functions](../../referenz/dos/fall06) · [Numeric formats](../../referenz/dos/fall31)

## Numbers, dates, and time

| Call | Result and effect |
| --- | --- |
| `ABS(nValue)`, `INT(nValue)` | Return the absolute value or truncate the fractional part, respectively. |
| `EXP(nValue)`, `LOG(nValue)`, `SQRT(nValue)` | Base-e exponential, natural logarithm, and square root. Negative arguments to `SQRT()` return zero. For `LOG()` on nonpositive values, `STR()` displays asterisks. [DOS comparison and error codes](../../referenz/dos/fall320/README.md) |
| `MIN(xLeft, xRight)`, `MAX(xLeft, xRight)` | Return the lesser or greater of two comparable values. |
| `ROUND(nValue, nDecimals)` | Rounds to the specified number of decimal places. |
| `STR(nValue [, nWidth [, nDecimals]])`, `STRZERO(nValue [, nWidth [, nDecimals]])` | Format a number as a string padded with spaces or zeros, respectively. If it overflows the width, the result contains asterisks. |
| `VAL(cText)` | Parses a leading numeric value from a string. |
| `I2BIN(nValue)`, `L2BIN(nValue)` | Encode an integer as two or four little-endian bytes. |
| `BIN2I(cBytes)`, `BIN2L(cBytes)`, `BIN2W(cBytes)` | Decode a signed 16-bit, signed 32-bit, or unsigned 16-bit little-endian integer, respectively. |
| `DATE()`, `TIME()`, `SECONDS()` | Return the host date, the time as `hh:mm:ss`, and the number of seconds since midnight, respectively. |
| `CTOD(cDate)`, `DTOC(dDate)` | Convert between a string and a date using the current date format. |
| `DTOS(dDate)` | Returns a date as a sortable `YYYYMMDD` string. |
| `DAY(dDate)`, `MONTH(dDate)`, `YEAR(dDate)` | Return the day, month, or year as a number. |
| `DOW(dDate)`, `CDOW(dDate)`, `CMONTH(dDate)` | Return the weekday number starting with Sunday at 1, the weekday name, or the month name, respectively. |

## Files and environment

| Call | Result and effect |
| --- | --- |
| `FILE(cFile)` | Checks whether a file can be found on the supported search paths. |
| `DIRECTORY([cMask [, cAttribute]])` | Returns an array containing name, size, date, time, and attributes for each match. [Constants](../../plypper/include/DIRECTRY.CH) |
| `FCREATE(cFile [, nAttribute])`, `FOPEN(cFile [, nMode])` | Return a handle or `-1`. `FCREATE()` truncates an existing file. |
| `FREAD(nHandle, @cBuffer, nBytes)` | Reads into the reference argument and returns the number of bytes actually read. |
| `FREADSTR(nHandle, nBytes)` | Returns characters read from the file. |
| `FWRITE(nHandle, cBytes [, nCount])` | Writes bytes and returns the number actually written. |
| `FSEEK(nHandle, nOffset [, nBase])` | Seeks relative to the file start (0), current position (1), or file end (2). Returns the new position or `-1`. |
| `FSETDEVMODE([nHandle [, nMode]])` | Returns the previous device mode. The optional mode switches a console between raw and cooked input/output. [File and NUL](../../referenz/dos/fall253/README.md) · [Console](../../referenz/dos/fall254/README.md) |
| `FCLOSE(nHandle)`, `FERROR()` | Close with a logical result or report the most recent file error code, respectively. |
| `FERASE(cFile)`, `FRENAME(cOld, cNew)` | Delete or rename a file. Return 0 on success and `-1` on error. |
| `MEMOREAD(cFile)` | Reads a text file into a string. |
| `DIRCHANGE(cDirectory)`, `DIRMAKE(cDirectory)`, `DIRREMOVE(cDirectory)` | Change, create, or remove a directory. |
| `DISKCHANGE([cDrive])`, `DISKNAME()` | Change or report the drive in the host profile, respectively. |
| `CURDIR([cDrive])` | Returns the current directory without the drive letter or surrounding backslashes. |
| `DISKSPACE([nDrive])`, `ISDISK(cDrive)` | Report free space in bytes or check whether a drive letter is available. |
| `MAKEDIR(cDirectory)` | Creates a directory and returns 0 or the DOS error code. |
| `GETENV(cName)` | Reads a host environment variable or returns an empty string. |

[File modes](../../plypper/include/FILEIO.CH) · [File operations](../../referenz/dos/fall11) · [Directories and drives](clipper-tools.md#files-and-directories) · [EXTEND.LIB under DOS](../../referenz/dos/fall223/README.md)

## Databases, fields, and locks

| Call | Result and effect |
| --- | --- |
| `DBCREATE(cFile, aStructure [, cDriver])` | Creates a DBF from field descriptions such as `{"PREIS", "N", 8, 2}`. |
| `DBUSEAREA([lNew [, cDriver]], cFile [, cAlias [, lShared [, lReadonly]]])` | Opens a DBF and optionally binds an alias. |
| `DBSELECTAREA(xArea)`, `SELECT([cAlias])`, `ALIAS([nArea])` | Switch work areas, return a work area number, or read its alias, respectively. |
| `DBCLOSEAREA()`, `DBCLOSEALL()` | Close the current work area or all open work areas. |
| `DBAPPEND([lUnlock])`, `DBDELETE()`, `DBRECALL()` | Append an empty record, mark it as deleted, or remove the deletion mark, respectively. |
| `DBCOMMIT()`, `DBCOMMITALL()` | Flush pending changes in the current work area or all work areas. |
| `DBGOTOP()`, `DBGOBOTTOM()`, `DBGOTO(nRecord)`, `DBSKIP([nCount])` | Move to the first record, last record, a physical record number, or a position relative to the current record, respectively. |
| `BOF()`, `EOF()`, `FOUND()`, `DELETED()` | Report the beginning or end boundary, a search match, or a deletion mark as logical values. |
| `RECNO()`, `LASTREC()`, `RECCOUNT()` | Return the current record number or the physical record count. |
| `DBSTRUCT()` | Returns field descriptions containing each field's name, type, width, and number of decimal places. |
| `FCOUNT()`, `DBFIELDINFO(nType, nField)` | Return the field count or a field’s name, type, length or decimal places. |
| `DBINFO(nType)`, `DBRECORDINFO(nType [, nRecord])` | Query table and record information, including buffer state, locks and the position in the active index. [DBFNTX comparison](../../referenz/dos/fall225/README.md) |
| `DBRELATION(nRelation)`, `DBRSELECT(nRelation)` | Return a relation’s expression or target work area number. [DOS comparison](../../referenz/dos/fall226/README.md) |
| `FIELDNAME(nField)`, `FIELDPOS(cName)` | Return a field name or its one-based position, respectively. |
| `FIELDGET(nField)`, `FIELDPUT(nField, xValue)` | Read or write a field in the current record, respectively. |
| `FIELDBLOCK(cField)`, `FIELDWBLOCK(cField, nArea)`, `MEMVARBLOCK(cVariable)` | Return set-get blocks for DBF fields or memory variables. [DOS comparison](../../referenz/dos/fall243/README.md) |
| `DBSETFILTER(bCondition [, cText])`, `DBCLEARFILTER()`, `DBFILTER()` | Set or clear a filter, or return the stored text of its expression. |
| `DBSETRELATION(xDestination, bKey [, cText [, lAdditive]])`, `DBCLEARRELATION()` | Link navigation to a target work area or remove relations. |
| `DBEVAL(bAction [, bFor [, bWhile [, nNext [, nRecord [, lRest]]]]])` | Runs an action for records in the specified scope. |
| `RLOCK()`, `DBRLOCK([nRecord])`, `FLOCK()` | Try to lock the current record, a specified record, or the table, respectively. Check the logical result before writing in shared mode. |
| `DBUNLOCK()`, `DBUNLOCKALL()` | Release locks in the current work area or all work areas. |
| `RDDNAME()`, `RDDSETDEFAULT([cDriver])` | Return the work area's driver or read or set the default driver. |
| `RDDLIST([nType])` | Returns an array of visible registered drivers. [DOS comparison](../../referenz/dos/fall228/README.md) |
| `RDDREGISTER(cName [, nType])` | Registers an available driver and returns `NIL`. [DOS comparison](../../referenz/dos/fall229/README.md) |
| `DBSETDRIVER([cDriver])`, `DBFONLY()` | Read or set the default driver and link the DBF-only driver, respectively. [DOS comparison](../../referenz/dos/fall242/README.md) |
| `DBEDIT([nTop, nLeft, nBottom, nRight, aColumns, cCallback, …])` | Displays the DBF in a text browse. Columns can use expressions, masks, headers, and footers. [Parameters and return values in the test profile](../../referenz/dos/fall91/README.md) |

[DBF how-to](../howtos/clipper-dbf.md) · [DBF formats and locks](../formate.md#dbf-indexes-and-memos) · [DBEVAL scope](../../referenz/dos/fall111)

## Indexes

| Call | Result and effect |
| --- | --- |
| `DBCREATEINDEX(cFile, cExpression [, bKey [, lUnique]])` | Builds an NTX index with the specified key expression. |
| `DBSETINDEX(cFile)`, `DBCLEARINDEX()` | Open an index or close all open indexes. |
| `DBSETORDER(nIndex)`, `INDEXORD()` | Select or report the active index number. |
| `INDEXKEY([nIndex])`, `ORDNAME([nIndex])` | Return the stored key expression or the order name. |
| `DBREINDEX()` | Rebuilds the open indexes. |
| `DBSEEK(xKey [, lSoft [, lLast]])` | Looks up a key in the active index and reports whether it matched. With `lLast`, it looks for the last occurrence of an equal key. |
| `ORDSCOPE(nSide [, xBoundary])` | Reads or sets the key boundary. Use 0 for the top and 1 for the bottom. Pass `NIL` as the second argument to clear it. |
| `DBORDERINFO(nType [, cFile [, xOrder [, xNewSetting]]])` | Reads order information and changes supported settings such as CDX scopes and sort direction. [NTX and CDX comparison](../../referenz/dos/fall227/README.md) · [Extended CDX queries and settings](../../referenz/dos/fall235/README.md) |
| `ORDDESCEND([xTag [, cFile [, lDescending]]])` | Reads the sort direction and can change it on a selected CDX tag. [DOS comparison](../../referenz/dos/fall242/README.md) |
| `ORDDESTROY(cTag [, cFile])` | Removes a CDX tag. |
| `ORDBAGEXT()`, `ORDBAGNAME()`, `ORDFOR()`, `ORDISUNIQUE()`, `ORDSETFOCUS()` | Query the bag and order, or select the controlling order. [DOS comparison](../../referenz/dos/fall238/README.md) |
| `ORDLISTADD()`, `ORDLISTCLEAR()`, `ORDLISTREBUILD()` | Attach, detach or rebuild orders. [DOS comparison](../../referenz/dos/fall239/README.md) |
| `ORDCONDSET()`, `ORDCREATE()` | Specify conditions and a record scope, then create the order. [NTX comparison](../../referenz/dos/fall241/README.md) · [CDX comparison](../../referenz/dos/fall239/README.md) |
| `ORDKEYCOUNT()`, `ORDKEYNO()`, `ORDKEYVAL()`, `ORDKEYGOTO()`, `ORDSKIPUNIQUE()` | Query keys or navigate the order. [DOS comparison](../../referenz/dos/fall238/README.md) |
| `ORDKEYADD()`, `ORDKEYDEL()` | Insert and remove keys in custom CDX orders. [DOS comparison](../../referenz/dos/fall239/README.md) |
| `ORDSETRELATION(xArea, bKey [, cExpression])` | Relate two work areas and set the scope of the child tag. [DOS comparison](../../referenz/dos/fall240/README.md) |

[Indexes and search order](clipper-befehle.md#indexes-and-search-order)

## Display and input

| Call | Result and effect |
| --- | --- |
| `ROW()`, `COL()`, `MAXROW()`, `MAXCOL()` | Return the cursor position or the highest valid row and column numbers. |
| `QOUT([Values])`, `QQOUT([Values])` | Write values with or without a preceding line break, respectively. |
| `OUTSTD([Values])`, `OUTERR([Values])` | Write to standard output or standard error without adding a line break. [DOS comparison](../../referenz/dos/fall246/README.md) |
| `SETPOS(nRow, nColumn)`, `DEVPOS(nRow, nColumn)`, `SETPRC(nRow, nColumn)` | Position the cursor on the text display, current output device, or printer output, respectively. [DOS comparison for DEVPOS](../../referenz/dos/fall247/README.md) |
| `DEVOUT(xValue [, cColor])`, `DEVOUTPICT(xValue, cPicture [, cColor])` | Write a value at the cursor on the active device, with picture formatting for `DEVOUTPICT()`. [DOS comparison](../../referenz/dos/fall247/README.md) |
| `DISPOUT(xValue [, cColor])`, `DISPOUTAT(nRow, nColumn, xValue [, cColor])` | Write directly to the display at the current or specified cursor position. [DOS comparison](../../referenz/dos/fall249/README.md) |
| `ISCOLOR()`, `NOSNOW([lEnabled])` | Report the color mode or read and change the CGA snow suppression flag, respectively. [DOS comparison](../../referenz/dos/fall249/README.md) |
| `PROW()`, `PCOL()` | Return the current printer row and column. The column includes the margin. [DOS comparison](../../referenz/dos/fall247/README.md) |
| `ALERT(cMessage [, aChoices [, cColor]])` | Shows a text dialog and returns the one-based choice, 0 on Esc, or `NIL` for an empty or non-character message. [DOS comparison](../../referenz/dos/fall248/README.md) |
| `SETMODE(nRows, nColumns)` | Sets the text grid. |
| `GMODE([nMode])` | Returns the previous Light Lib driver information and can switch the active mode. [Case 298](../../referenz/dos/fall298/README.md) |
| `GGETPIXEL([nX, nY])` | Reads the color index of a pixel in the VGA raster. [Case 297](../../referenz/dos/fall297/README.md) |
| `GBMPLOAD([cFile])`, `GBMPDISP(aImage[, nX, nY])` | Load a bitmap array with dimensions and draw the image in the VGA raster. [Case 303](../../referenz/dos/fall303/README.md) |
| `GSETCLIP([nLeft, nTop, nRight, nBottom])`, `GPUTPIXEL(nX, nY[, nColor, nMode])` | Set the clipping bounds and draw with SET, AND, OR, or XOR. [Case 304](../../referenz/dos/fall304/README.md) |
| `GLINE(nX1, nY1, nX2, nY2[, nColor, nMode])` | Draws lines within the VGA clipping bounds. Sloped lines use direction-dependent pixel patterns. [Case 305](../../referenz/dos/fall305/README.md) |
| `GRECT(nX1, nY1, nX2, nY2[, lFill, nColor, nMode])` | Draws a frame or fills the rectangle with `LLG_FILL`. [Case 306](../../referenz/dos/fall306/README.md) |
| `GFRAME(nX1, nY1, nX2, nY2, xBackground, xLight, xDark, nTop, nRight, nBottom, nLeft[, nMode, lFill])` | Draws a 3-D frame with three colors and four edge widths. [Case 307](../../referenz/dos/fall307/README.md) |
| `GPOLYGON(aVertices[, lFill, xOutline, xFill, nMode])` | Draws closed outlines and fills polygons. The color and mode argument order follows the DOS implementation. [Case 308](../../referenz/dos/fall308/README.md) |
| `GELLIPSE(nX, nY, nRadiusX, nRadiusY[, nStart, nEnd, lFill, xColor, nMode, xOutline, nDepth])` | Draws ellipses and sectors with optional 3-D depth. [Case 309](../../referenz/dos/fall309/README.md) |
| `GWRITEAT(nX, nY, cText[, xColor, nMode, xFont, nStyle])` | Draws transparent VGA text with the active or explicitly loaded font and returns its width. [Case 310](../../referenz/dos/fall310/README.md) |
| `GSETPAL()`, `GSETPAL(nColor[, aRGB])`, `GSETPAL(aPalette)` | Reads or changes the palette and returns its previous values. [Case 311](../../referenz/dos/fall311/README.md) |
| `GSETEXCL([nRegion])`, `GSETEXCL(nTop, nLeft, nBottom, nRight[, lPixels])` | Manages exclusion regions in text cells or pixels. [Case 312](../../referenz/dos/fall312/README.md) |
| `GFNTLOAD(cFile)`, `GFNTSET([xFont, nTop, nBottom])`, `GFNTERASE(aFont)` | Loads FND or FNT fonts, selects an FND font for VGA text, and releases loaded fonts. [Case 313](../../referenz/dos/fall313/README.md) |
| `SETCOLOR([cColor])`, `SETCURSOR([nShape])` | Return the previous color or cursor shape and set the new value if supplied. |
| `COLORSELECT(nIndex)`, `ISDEFCOLOR()`, `SETBLINK([lBlink])` | Select a palette entry, check the startup palette, and switch between blinking and bright backgrounds. [DOS comparison](../../referenz/dos/fall245/README.md) |
| `DISPBEGIN()`, `DISPCOUNT()`, `DISPEND()` | Buffer display updates and track nested display contexts. [DOS comparison](../../referenz/dos/fall245/README.md) |
| `DISPBOX(nTop, nLeft, nBottom, nRight, xFrame [, cColor])` | Draws a frame. `xFrame` can be a built-in frame type or a sequence of frame characters. |
| `SCROLL(nTop, nLeft, nBottom, nRight [, nRows [, nColumns]])` | Scrolls content inside the rectangle or clears it when both offsets are 0. |
| `SAVESCREEN([nTop, nLeft, nBottom, nRight])`, `RESTSCREEN(nTop, nLeft, nBottom, nRight, xScreen)` | Save and restore characters with attributes in text mode and pixels with a Light Lib array in VGA mode. [Case 299](../../referenz/dos/fall299/README.md) |
| `INKEY([nSeconds] [, nMask])`, `LASTKEY()` | `INKEY()` polls immediately. Positive values set a timeout in seconds. Zero, negative values, and a single non-numeric argument wait for input. With two arguments and a non-numeric delay, the function polls immediately. `LASTKEY()` returns the last code read. [Case 316](../../referenz/dos/fall316/README.md) · [Case 317](../../referenz/dos/fall317/README.md) |
| `MPRESENT()`, `MLEFTDOWN()`, `MRIGHTDOWN()` | Reports the virtual mouse and the state of its buttons. [Case 273](../../referenz/dos/fall273/README.md) |
| `MROW()`, `MCOL()`, `MSETPOS(nRow, nCol)`, `MSETBOUNDS()`, `MSETBOUNDS(nTop, nLeft, nBottom, nRight)` | Reads or sets the mouse coordinates and resets or sets their bounds. [Case 273](../../referenz/dos/fall273/README.md) |
| `MSETCURSOR([lVisible])` | Reads or changes the mouse cursor visibility and returns its previous state. [Case 273](../../referenz/dos/fall273/README.md) |
| `MDBLCLK([nMilliseconds])` | Reads or sets the double-click threshold used by text-mode input. `0` disables recognition. [Case 282](../../referenz/dos/fall282/README.md) · [CA-Clipper 5.3 reference](https://harbour.github.io/doc/clc53.html) |
| `MSAVESTATE()`, `MRESTSTATE(cState)` | Save and restore pointer position, visibility, and bounds in an opaque string. Use the string with the runtime that produced it. [Case 282](../../referenz/dos/fall282/README.md) |
| `NEXTKEY()` | Reads the pending key code without consuming the key or changing `LASTKEY()`. [DOS comparison](../../referenz/dos/fall250/README.md) · [DOS input](../../referenz/dos/fall251/README.md) |
| `PROCNAME([nDepth])`, `PROCLINE([nDepth])`, `PROCFILE([nDepth])` | Reads the name or source line of an active invocation. Depth 0 selects the current invocation. `PROCFILE()` returns an empty string, as in DOS. [Case 314](../../referenz/dos/fall314/README.md) · [Case 315](../../referenz/dos/fall315/README.md) |
| `READVAR([cName])`, `GETACTIVE([oGet])` | Return the GET or MENU variable name or the active GET. An optional value changes the corresponding state. [DOS comparison](../../referenz/dos/fall255/README.md) |
| `READUPDATED([lChanged])`, `UPDATED()` | Return the READ change flag. `READUPDATED()` can also set it. [DOS comparison](../../referenz/dos/fall255/README.md) |
| `READFORMAT([bFormat])`, `READMODAL(aGetList [, nStart])` | Read or set the format block or edit a GetList and return the change flag. [DOS comparison](../../referenz/dos/fall256/README.md) |
| `READSTATS(nSlot [, xNewValue])` | Reads or sets a GET system slot and returns its previous value. [Case 265](../../referenz/dos/fall265/README.md) |
| `__SETFORMAT([bFormat])` | Sets the format block or clears it. Also exported as `__SETFORMA()`. [Case 266](../../referenz/dos/fall266/README.md) |
| `__KILLREAD()` | Requests that the current READ stop. [Case 266](../../referenz/dos/fall266/README.md) |
| `GETNEW([nRow [, nColumn [, bBinding [, cName [, cPicture [, cColors]]]]]])` | Creates a text GET. The binding block is evaluated on access. [DOS comparison](../../referenz/dos/fall257/README.md) |
| `GETPREVALIDATE(oGet [, aMessage])`, `GETPOSTVALIDATE(oGet [, aMessage])` | Run `WHEN` or `VALID` directly for a text GET and honor its exit state. [DOS comparison](../../referenz/dos/fall258/README.md) |
| `GETAPPLYKEY(oGet, nKey [, aGetList, oMenu, aMsg])` | Applies a key or click code to a text GET. With a GET list, it can transfer focus after checking `VALID` and `WHEN`. [Keyboard](../../referenz/dos/fall259/README.md) · [Mouse positioning](../../referenz/dos/fall277/README.md) · [Focus transfer](../../referenz/dos/fall278/README.md) |
| `TOPBAR(nRow, nLeft, nRight)`, `POPUP([nTop, nLeft, nBottom, nRight])`, `MENUITEM(cCaption, xData [, nShortcut, cMessage, nID])` | Create the text menu bar, pull-down menus, and menu items. Call `oBar:Display()` to draw the bar. [Case 279](../../referenz/dos/fall279/README.md) |
| `READ [SAVE] MENU oBar [MSG AT nRow, nLeft, nRight [MSG COLOR cColor]]` | Edits a GET list with a menu bar. `READMODAL()` takes the bar as its third argument and the optional message coordinates and color after it. Include left-button press and release in `SET EVENTMASK` for mouse selection. [Case 280](../../referenz/dos/fall280/README.md) |
| `MENUMODAL(oMenu, nSelection [, nMsgRow, nMsgLeft, nMsgRight, cMsgColor])` | Runs the menu independently of a READ and returns the chosen item ID, or `-1` on Escape. [Case 280](../../referenz/dos/fall280/README.md) · [CA-Clipper 5.3 reference](https://harbour.github.io/ng/c53g01c/ng719e4.html) |
| `ISSHORTCUT(oMenu, nKey [, @nID])`, `ISQUICK(oMenu, nKey [, @nID])` | Find and execute a menu shortcut. On a match, return `.T.` and optionally write the selected ID. [Case 281](../../referenz/dos/fall281/README.md) |
| `SHOWMSG(aMessage, lShow)` | Show or clear the current menu item's status text during `MenuModal()`. The array begins with the status flag, row, left, right, and color. [Case 281](../../referenz/dos/fall281/README.md) |
| `GETDOSETKEY(bKey, oGet)` | Executes a `SET KEY` block with the READ context. `.F.` lets normal key handling continue. [DOS comparison](../../referenz/dos/fall260/README.md) |
| `GETREADER(oGet [, aGetList [, oMenu [, aMessage]]])` | Edits a single text GET. Custom `Get:Reader` blocks can call it to perform standard editing. [DOS comparison](../../referenz/dos/fall261/README.md) · [Custom readers](../../referenz/dos/fall262/README.md) |
| `GUIPREVALIDATE(oGet, oControl [, aMessage])` | Runs the GUI GET's WHEN block and sets the GET exit state. Also exported as `GUIPREVALI()`. [Case 267](../../referenz/dos/fall267/README.md) · [Case 268](../../referenz/dos/fall268/README.md) |
| `GUIPOSTVALIDATE(oGet, oControl [, aMessage])` | Transfers the control value and runs the GUI GET's VALID block. Also exported as `GUIPOSTVAL()`. [Case 267](../../referenz/dos/fall267/README.md) · [Case 268](../../referenz/dos/fall268/README.md) |
| `GUIAPPLYKEY(oGet, oControl, aGetList, nKey [, oMenu [, aMessage]])` | Applies a keyboard event to a GUI GET. Also exported as `GUIAPPLYKE()`. [Case 269](../../referenz/dos/fall269/README.md) |
| `TBAPPLYKEY(oGet, oBrowse, aGetList, nKey [, oMenu [, aMessage]])` | Applies GET exit keys and caption shortcuts around a TBrowse. [Case 270](../../referenz/dos/fall270/README.md) |
| `TBMOUSE(oBrowse, nRow, nColumn)` | Processes a mouse click in a visible TBrowse cell and reports whether it handled the click. [Case 276](../../referenz/dos/fall276/README.md) |
| `GUIREADER(oGet [, aGetList [, oMenu [, aMessage]]])` | Runs the keyboard reader for a GUI GET with its validation blocks. [Case 271](../../referenz/dos/fall271/README.md) |
| `CHECKBOX(nRow, nColumn [, cCaption])` | Creates a text-mode check box with separate body and caption coordinates, a logical buffer, and focus and state callbacks. [Case 283](../../referenz/dos/fall283/README.md) · [CA-Clipper 5.3 reference](https://harbour.github.io/doc/clc53.html) |
| `PUSHBUTTON(nRow, nColumn [, cCaption])` | Creates a text-mode push button with one-line or three-line styling. `Select()` invokes the state callback while the focused button is pressed. [Case 284](../../referenz/dos/fall284/README.md) |
| `RADIOBUTTO(nRow, nColumn [, cCaption, xData])`, `RADIOBUTTON(...)` | Create an individual text-mode radio button with independent caption placement, data, and focus and state callbacks. [Case 285](../../referenz/dos/fall285/README.md) |
| `RADIOGROUP(nTop, nLeft, nBottom, nRight)` | Creates a group for radio buttons with item management, keyboard and mouse selection, and numeric or character binding through `GUIReader()`. [Case 286](../../referenz/dos/fall286/README.md) · [CA-Clipper 5.3 reference](https://harbour.github.io/doc/clc53.html) |
| `LISTBOX(nTop, nLeft, nBottom, nRight [, lDropDown])` | Creates a visible or drop-down text list with text and data lookup and optional GET binding. [Case 287](../../referenz/dos/fall287/README.md) · [Case 288](../../referenz/dos/fall288/README.md) |
| `SCROLLBAR(nStart, nEnd, nOffset [, bSBlock, nOrient])` | Creates a vertical or horizontal scroll bar. A vertical bar can be attached to a ListBox for line and page scrolling and thumb dragging. [Case 289](../../referenz/dos/fall289/README.md) · [Case 290](../../referenz/dos/fall290/README.md) · [CA-Clipper 5.3 reference](https://harbour.github.io/doc/clc53.html) |
| `TBREADER(oGet [, aGetList [, oMenu [, aMessage]]])` | Runs the keyboard reader for a TBrowse GET and delegates unhandled keys to the GET system. [Case 272](../../referenz/dos/fall272/README.md) |
| `SHOWGETMSG(oGet, aMessage)` | Shows the GET or control message centered in the text status row. [Case 263](../../referenz/dos/fall263/README.md) |
| `ERASEGETMSG(oGet, aMessage)` | Restores the status row saved by the active READ. Also exported as `ERASEGETMS()`. [Case 264](../../referenz/dos/fall264/README.md) |
| `SETKEY(nKey [, bAction])` | Reads or changes a key binding. Passing `NIL` as the second argument clears it. |
| `READINSERT([lEnabled])`, `READKILL([lEnabled])` | Read or modify insert mode and the read-abort flag. |
| `ACHOICE(nTop, nLeft, nBottom, nRight, aItems [, xSelection [, cFunction, …]])` | Returns the one-based selection in a text list. With no callback, Esc returns 0. [Callback profile](../../referenz/dos/fall88/README.md) |
| `MEMOEDIT(cText [, nTop, nLeft, nBottom, nRight, lEdit, …])` | Opens the text editor. Ctrl+W returns accepted text and Esc returns the original. [Parameters and callback](../../referenz/dos/fall92/README.md) |
| `TBROWSEDB(nTop, nLeft, nBottom, nRight)`, `TBCOLUMNNEW(cTitle, bValue)` | Create a DBF browse and a column definition with a block that supplies its value. |

[Text interface and supported grids](../textbildschirm.md)

## Program state and errors

| Call | Result and effect |
| --- | --- |
| `BREAK([xValue])` | Leaves the current sequence and passes the value to `RECOVER USING`. |
| `ERRORBLOCK([bNew])` | Returns the current error block and installs a new one if provided. |
| `ERRORNEW()` | Creates a Clipper error object. |
| `ERRORLEVEL([nStatus])` | Reads the current process exit status and sets it if an argument is supplied. |
| `IF(lCondition, xThen, xElse)`, `IIF(lCondition, xThen, xElse)` | Return the value of the selected branch. The compiler evaluates only that branch. |
| `MEMORY([nMode])` | Returns a runtime compatibility value for the memory profile. |
| `PCOUNT()` | Returns the number of arguments supplied to the current routine. |
| `SET(nOption [, xValue])` | Reads and changes supported runtime options. The header defines their constants. [SET.CH](../../plypper/include/SET.CH) |
| `ALTD([xAction])`, `SET(_SET_DEBUG [, nMode])` | Action 0 disables the debugger and action 1 enables it. `ALTD()` stops on the current source line when the debugger is active. The tested arguments `NIL`, a character string, and 2 also stop execution. `SET(_SET_DEBUG, 0/1)` changes the setting and returns its previous logical value. [Case 318](../../referenz/dos/fall318/README.md) · [Case 319](../../referenz/dos/fall319/README.md) |
| `SETCANCEL([lEnabled])` | Reads or changes whether the program can be interrupted from the keyboard. |
| `TYPE(cExpression)`, `VALTYPE(xValue)` | Return a type letter for an expression string or an evaluated value, respectively. `NIL` gives `U`. |
| `VERSION()` | Returns the runtime version identifier. |

[Error handling and replacement values](../../referenz/dos/fall49/README.md) · [Runtime registry](../../plypper/runtime.py)
