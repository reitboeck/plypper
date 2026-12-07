#include "SET.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), xOld, saved := ErrorBlock({|e| Break(e)}), err
SET SCOREBOARD OFF
CLS
@ 3,6 SAY "Before" COLOR "R/W"
@ 4,6 SAY Chr(219) COLOR "G/N"
@ 24,0 SAY "Edge" COLOR "G/N"
SetPos(4,9)
BEGIN SEQUENCE
   Emit(h,"initial",State())
   Emit(h,"text before",Hex(SaveScreen(3,6,3,11)))
   Emit(h,"text pixel",GGetPixel(48,48))
   xOld := Set(_SET_VIDEOMODE,18)
   Emit(h,"set vga",{xOld,State()})
   Emit(h,"vga after entry",Pixels())
   @ 3,6 SAY "Bing" COLOR "G/W"
   @ 4,6 SAY Chr(219) COLOR "G/N"
   @ 28,0 SAY "Extra"
   SetPos(28,12)
   Emit(h,"vga writes",{State(),Pixels()})
   SET VIDEOMODE TO 18
   Emit(h,"vga repeated",{State(),Pixels()})
   xOld := Set(_SET_VIDEOMODE,3)
   Emit(h,"set text",{xOld,State(),Hex(SaveScreen(3,6,3,11)),Hex(SaveScreen(24,0,24,3))})
   @ 3,6 SAY "Again!" COLOR "W/R"
   SetPos(7,12)
   SET VIDEOMODE TO 18
   Emit(h,"vga again",{State(),Pixels()})
   CLS
   Emit(h,"clear vga",{State(),Pixels()})
   SET VIDEOMODE TO 3
   Emit(h,"text again",{State(),Hex(SaveScreen(3,6,3,11))})
RECOVER USING err
   Emit(h,"error",{err:Subsystem,err:Operation,err:SubCode})
END SEQUENCE
SET VIDEOMODE TO 3
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION State()
RETURN {Set(_SET_VIDEOMODE),MaxRow(),MaxCol(),MaxRow(.T.),MaxCol(.T.),Row(),Col(),SetColor(),GMODE()}

STATIC FUNCTION Pixels()
RETURN {GGetPixel(48,48),GGetPixel(49,50),GGetPixel(50,53),GGetPixel(54,58),;
   GGetPixel(48,64),GGetPixel(0,384),GGetPixel(1,386),GGetPixel(0,448),GGetPixel(1,450),GGetPixel(639,479)}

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
