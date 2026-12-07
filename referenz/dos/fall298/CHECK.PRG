#include "SET.CH"
#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), saved := ErrorBlock({|e| Break(e)}), err, aMode
BEGIN SEQUENCE
   SetMode(50,80)
   SetColor("N+/W,W+/B")
   CLS
   @ 0,0 SAY Chr(219) COLOR "R/N"
   @ 1,1 SAY Chr(219) COLOR "G/N"
   SetPos(9,12)
   Emit(h,"initial 50",State())
   Emit(h,"text set same",{Set(40,3),State(),Hex(SaveScreen(0,0,1,1))})
   Emit(h,"bad set 7",{Set(40,7),State()})
   Emit(h,"bad set char",{Set(40,"bad"),State()})
   SET VIDEOMODE TO LLG_VIDEO_VGA_640_480_16
   Emit(h,"entry now",{State(),GGetPixel(0,0),GGetPixel(9,18)})
   aMode := GMODE()
   Emit(h,"geometry selectors",{aMode[LLG_MODE_GRAPH_COL],aMode[LLG_MODE_GRAPH_ROW],;
      aMode[LLG_MODE_FONT_COL],aMode[LLG_MODE_FONT_ROW],aMode[LLG_MODE_IN_USE]})
   @ 0,0 SAY Chr(219) COLOR "R/N"
   @ 1,1 SAY Chr(219) COLOR "G/N"
   Emit(h,"values",{GGetPixel(),GGetPixel(-1,0),GGetPixel(640,479),GGetPixel(1,2),GGetPixel(9,18),GGetPixel(18,9)})
   SET VIDEOMODE TO LLG_VIDEO_TXT
   Emit(h,"returned",{State(),Hex(SaveScreen(0,0,1,1))})
   Emit(h,"gmode unsupported",{GMODE(7),State()})
   Emit(h,"gmode vga",{GMODE(18),State()})
   Emit(h,"set text after gmode",{Set(40,3),State()})
   GMODE(18)
   Emit(h,"gmode text",{GMODE(3),State()})
RECOVER USING err
   Emit(h,"error",{err:Subsystem,err:Operation,err:SubCode})
END SEQUENCE
SET VIDEOMODE TO LLG_VIDEO_TXT
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION State()
RETURN {Set(_SET_VIDEOMODE),MaxRow(),MaxCol(),MaxRow(.T.),MaxCol(.T.),Row(),Col(),SetColor(),GMODE()}

STATIC FUNCTION Hex(cRaw)
LOCAL digits := "0123456789ABCDEF", text := "", pos, value
FOR pos := 1 TO Len(cRaw)
   value := Asc(SubStr(cRaw,pos,1))
   text += SubStr(digits,Int(value/16)+1,1)+SubStr(digits,value%16+1,1)
NEXT
RETURN text

STATIC PROCEDURE Emit(h,cLabel,xValue)
FWrite(h,cLabel+"|"+Describe(xValue)+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Describe(xValue)
LOCAL cType := ValType(xValue), cText := "", n
DO CASE
CASE cType == "C"
   cText := xValue
CASE cType == "N"
   cText := LTrim(Str(xValue))
CASE cType == "L"
   cText := IIf(xValue,"T","F")
CASE cType == "A"
   FOR n := 1 TO Len(xValue)
      cText += "{"+Describe(xValue[n])+"}"
   NEXT
ENDCASE
RETURN cType+"/"+cText
