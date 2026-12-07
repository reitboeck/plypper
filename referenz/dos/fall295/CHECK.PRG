PROCEDURE Main()
LOCAL GetList := {}, h := FCreate("RESULT.TXT"), cName := "Alfa", cCode := "abc", cMove := "XY", cTint := "OLD"
LOCAL oGet, saved := ErrorBlock({|err| Break(err)}), oError
SET SCOREBOARD OFF
SET CONFIRM ON
CLS
BEGIN SEQUENCE
   @ 2,12 GET cName CAPTION "&Name" MESSAGE "Input" SEND VarPut("Beta")
   oGet := ATail(GetList)
   Emit(h,"initial value",{oGet:Row,oGet:Col,oGet:Caption,oGet:Message,cName,oGet:ColorSpec,Cells(2,7,15)})
   @ 4,6 SAY "Code" GET cCode SEND Picture := "@!"
   oGet := ATail(GetList)
   Emit(h,"say and get",{oGet:Row,oGet:Col,oGet:Picture,Cells(4,6,14)})
   @ 6,12 GET cMove SEND Col := 18
   oGet := ATail(GetList)
   Emit(h,"moved",{oGet:Row,oGet:Col,Cells(6,12,19)})
   @ 8,12 GET cTint COLOR "G/N,W+/B" SEND VarPut("NEW")
   oGet := ATail(GetList)
   Emit(h,"color and send",{cTint,oGet:ColorSpec,Cells(8,12,14)})
   KEYBOARD Chr(9)+"z"+Chr(9)+Chr(9)+Chr(13)
   READ SAVE
   Emit(h,"read",{cName,cCode,cMove,cTint,Updated(),Len(GetList),Cells(4,11,13)})
   GetList := {}
   SET DELIMITERS TO "[]"
   SET DELIMITERS ON
   @ 10,8 GET cTint SEND VarPut("TAG")
   oGet := ATail(GetList)
   Emit(h,"delimited",{oGet:Col,cTint,Cells(10,8,12)})
   SET DELIMITERS OFF
   @ 13,12 GET cTint SEND VarPut("WATERFALL")
   oGet := ATail(GetList)
   Emit(h,"longer variable",{cTint,oGet:ColorSpec,Cells(13,12,23)})
   @ 15,12 GET cTint CAPTION "&New" SEND ColorDisp("R/N,N/W,G/N,W+/B")
   oGet := ATail(GetList)
   Emit(h,"colordisp",{oGet:ColorSpec,Cells(15,8,23)})
RECOVER USING oError
   Emit(h,"unexpected",{oError:Subsystem,oError:Operation,oError:SubCode})
END SEQUENCE
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cRaw := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", cDigits := "0123456789ABCDEF", n, b
FOR n := 1 TO Len(cRaw)
   b := Asc(SubStr(cRaw,n,1))
   cText += SubStr(cDigits,Int(b/16)+1,1)+SubStr(cDigits,b%16+1,1)
NEXT
RETURN cText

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
