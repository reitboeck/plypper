PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cValue := "abc", lCheck := .F., oGet
LOCAL aMsg := {.T.,6,4,13,"W/R"}, saved := ErrorBlock({|err| Break(err)})
SET COLOR TO G/N,N/W
@ 2,10 GET cValue MESSAGE IIf(Len(GetList) == 1, "Hi", "early")
oGet := GetList[1]
Probe(h,"GET clause",{|| oGet:Message})
@ 6,4 SAY "abcdefghij!" COLOR "N/BG"
SetPos(2,7)
Probe(h,"disabled NIL",{|| ShowGetMsg(NIL,NIL)})
Probe(h,"disabled empty",{|| ShowGetMsg(NIL,{})})
Probe(h,"disabled flag",{|| ShowGetMsg(NIL,{.F.,6,4,13,"W/R"})})
Probe(h,"disabled erase",{|| EraseGetMsg(NIL,{.F.})})
Probe(h,"untouched",{|| {Row(),Col(),Cells(6,4,14)}})
Probe(h,"show",{|| ShowGetMsg(oGet,aMsg)})
Probe(h,"shown",{|| {Row(),Col(),Cells(6,4,14)}})
SetPos(3,8)
Probe(h,"erase outside READ",{|| EraseGetMsg(oGet,aMsg)})
Probe(h,"after erase outside READ",{|| {Row(),Col(),Cells(6,4,14)}})
oGet:Message := "   "
SetPos(4,9)
Probe(h,"show blank",{|| ShowGetMsg(oGet,aMsg)})
Probe(h,"after show blank",{|| {Row(),Col(),Cells(6,4,14)}})
oGet:Message := "123456789xyz"
aMsg[5] := NIL
Probe(h,"show clipped with current color",{|| ShowGetMsg(oGet,aMsg)})
Probe(h,"after show clipped",{|| {Row(),Col(),Cells(6,4,14)}})
oGet:Message := "x"
Probe(h,"show at right edge",{|| ShowGetMsg(oGet,{.T.,6,79,79,"W/R"})})
Probe(h,"after right edge",{|| {Row(),Col(),Cells(6,78,79)}})
Probe(h,"show missing receiver",{|| ShowGetMsg(NIL,aMsg)})
Probe(h,"erase missing receiver",{|| EraseGetMs(NIL,aMsg)})
@ 3,10 GET lCheck CHECKBOX MESSAGE "Control"
Probe(h,"control show",{|| ShowGetMsg(GetList[2],{.T.,6,4,13,"W/R"})})
Probe(h,"control message",{|| Cells(6,4,14)})
Probe(h,"invalid flag",{|| ShowGetMsg(oGet,{NIL,6,4,13,"W/R"})})
Probe(h,"short array",{|| ShowGetMsg(oGet,{.T.,6,4})})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
RETURN {cText,Asc(SubStr(cScreen,2,1)),Asc(SubStr(cScreen,Len(cScreen)-2,1)),Asc(Right(cScreen,1))}

STATIC PROCEDURE Probe(h,cLabel,bTest)
LOCAL xValue, oError
BEGIN SEQUENCE
   xValue := Eval(bTest)
   Emit(h,cLabel,Describe(xValue))
RECOVER USING oError
   Emit(h,cLabel,"ERROR/"+oError:Subsystem+"/"+LTrim(Str(oError:SubCode))+"/"+oError:Operation+"/"+LTrim(Str(oError:GenCode)))
END SEQUENCE
RETURN

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel+"|"+cValue+Chr(13)+Chr(10))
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
