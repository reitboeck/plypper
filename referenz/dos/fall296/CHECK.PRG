PROCEDURE Main()
LOCAL GetList := {}, h := FCreate("RESULT.TXT"), lCheck := .T., lPush := .F., nChoice := 2
LOCAL oCheck, oPush, oDrop, oList
LOCAL oBareCheck := CheckBox(19,8), oBarePush := PushButton(20,8), oBareList := ListBox(2,48,8,61)
SET SCOREBOARD OFF
CLS
Probe(h,"bare check",{|| oBareCheck:Bitmaps})
Probe(h,"bare push",{|| {oBarePush:Bitmap,oBarePush:SizeX,oBarePush:SizeY,oBarePush:CapXOff,;
    oBarePush:CapYOff,oBarePush:BmpXOff,oBarePush:BmpYOff}})
Probe(h,"bare list",{|| oBareList:Bitmap})

@ 3,8 GET lCheck CHECKBOX CAPTION "&Check" BITMAPS {"ON.BMP","OFF.BMP"}
oCheck := ATail(GetList):Control
Probe(h,"check options",{|| {oCheck:Bitmaps,oCheck:Buffer,oCheck:HitTest(3,8),Cells(3,8,15)}})
@ 6,8 GET lPush PUSHBUTTON CAPTION "&Run" BMPOFF X Mark(h,"bmp X",7) Y Mark(h,"bmp Y",9) ;
   SIZE X Mark(h,"size X",31) Y Mark(h,"size Y",17) BITMAP Mark(h,"bitmap","ICON.BMP") ;
   CAPOFF X Mark(h,"cap X",2) Y Mark(h,"cap Y",3)
oPush := ATail(GetList):Control
Probe(h,"push options",{|| {oPush:Bitmap,oPush:SizeX,oPush:SizeY,oPush:CapXOff,oPush:CapYOff,;
    oPush:BmpXOff,oPush:BmpYOff,oPush:HitTest(6,10),oPush:HitTest(7,10),Cells(6,8,15)}})
@ 9,8,14,24 GET nChoice LISTBOX {"Alpha","Beta","Gamma"} DROPDOWN BITMAP "DOWN.BMP"
oDrop := ATail(GetList):Control
Probe(h,"dropdown options",{|| {oDrop:Bitmap,oDrop:DropDown,oDrop:Value,Cells(9,8,24)}})
@ 16,8,21,24 GET nChoice LISTBOX {"Alpha","Beta","Gamma"} BITMAP "DOWN.BMP"
oList := ATail(GetList):Control
Probe(h,"plain list option",{|| {oList:Bitmap,oList:DropDown,Cells(17,8,15)}})
Probe(h,"checkbox replacement",{|| {oCheck:Bitmaps := {"O.BMP"},oCheck:Bitmaps}})
Probe(h,"button replacement",{|| {oPush:Bitmap := NIL,oPush:Bitmap,oPush:CapXOff := -5,oPush:CapXOff}})
Probe(h,"dropdown replacement",{|| {oDrop:Bitmap := "OTHER.BMP",oDrop:Bitmap,oList:Bitmap := "OTHER.BMP",oList:Bitmap}})
Probe(h,"mixed bitmaps",{|| {oCheck:Bitmaps := {NIL,123,"LOW.BMP","EXTRA.BMP"},oCheck:Bitmaps}})
Probe(h,"size changes",{|| {oPush:SizeX := -4,oPush:SizeY := 3.5,oPush:CapYOff := 2.75,oPush:BmpYOff := -5}})
Probe(h,"invalid checkbox bitmaps",{|| oCheck:Bitmaps := "wrong"})
Probe(h,"invalid push bitmap",{|| oPush:Bitmap := 19})
Probe(h,"invalid push size",{|| oPush:SizeX := "wrong"})
Probe(h,"invalid dropdown bitmap",{|| oDrop:Bitmap := 19})
Probe(h,"bitmap on plain list",{|| oList:Bitmap := 19})
Probe(h,"empty bitmap names",{|| {oPush:Bitmap := "",oDrop:Bitmap := "",oCheck:Bitmaps := {}}})
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Mark(h,cLabel,xValue)
Emit(h,cLabel,xValue)
RETURN xValue

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cRaw := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", cDigits := "0123456789ABCDEF", n, b
FOR n := 1 TO Len(cRaw)
   b := Asc(SubStr(cRaw,n,1))
   cText += SubStr(cDigits,Int(b/16)+1,1)+SubStr(cDigits,b%16+1,1)
NEXT
RETURN cText

STATIC PROCEDURE Probe(h,cLabel,bTest)
LOCAL oError, xValue, saved := ErrorBlock({|e| Break(e)})
BEGIN SEQUENCE
   xValue := Eval(bTest)
   Emit(h,cLabel,xValue)
RECOVER USING oError
   Emit(h,cLabel,{oError:Subsystem,oError:Operation,oError:SubCode})
END SEQUENCE
ErrorBlock(saved)
RETURN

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
