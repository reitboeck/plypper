PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cFirst := "abc", cSkip := "SKP"
LOCAL aChoice := {"XXX","YYY"}, cOuter := "OUT", oGet, nMenu := 1
LOCAL nRow := 2, nCol := 1, aGrid := {{"A","B"},{"C","D"}}
SET CONFIRM ON
Probe(h,"initial",{|| {ReadVar(),ActiveName(GetActive()),ReadUpdated(),Updated(),ValType(ReadFormat())}})
Probe(h,"manual var",{|| {ReadVar("MiXeD"),ReadVar(),ReadVar(NIL),ReadVar(),ReadVar(3),ReadVar()}})
Probe(h,"update arguments",{|| {ReadUpdated(.T.),ReadUpdate(),Updated(),ReadUpdated(7),ReadUpdated(),Updated(),ReadUpdated(NIL),ReadUpdated(),ReadUpdated(.F.),Updated()}})
@ 2,10 GET cFirst WHEN Stage(h,"when first",.T.) VALID Stage(h,"valid first",.T.)
@ 3,10 GET cSkip WHEN Stage(h,"when skip",.F.)
@ 4,10 GET aChoice[2] WHEN Stage(h,"when array",.T.) VALID Stage(h,"valid array",.T.)
oGet := GetList[1]
Probe(h,"manual active",{|| {ActiveName(GetActive(oGet)),ActiveName(GetActive()),ReadVar(),ActiveName(GetActive(9)),GetActive(),ActiveName(GetActive(NIL)),ActiveName(GetActive())}})
GetActive(oGet)
ReadVar("Outside")
SetKey(26,{|| Stage(h,"bound key",.T.)})
KEYBOARD Chr(26)+"z"+Chr(13)+Chr(13)
READ SAVE
SetKey(26,NIL)
Stage(h,"after saved read",.T.)
Emit(h,"values",cFirst+"|"+cSkip+"|"+aChoice[2]+"|"+LTrim(Str(Len(GetList))))
CLEAR GETS
GetActive(NIL)
ReadVar("BeforeNested")
@ 7,10 GET cOuter VALID Nested(h)
KEYBOARD "o"+Chr(13)
READ
Stage(h,"after nested read",.T.)
Emit(h,"outer value",cOuter)
CLEAR GETS
@ 2,10 GET cFirst WHEN Stage(h,"modal first",.T.)
@ 3,10 GET cSkip WHEN Stage(h,"modal second",.T.)
KEYBOARD Chr(13)
Probe(h,"explicit start",{|| {ReadModal(GetList,2),Len(GetList)}})
CLEAR GETS
@ 9,10 GET aGrid[nRow,nCol] WHEN Stage(h,"matrix when",.T.)
KEYBOARD Chr(13)
READ
ReadVar("BeforeMenu")
SetKey(26,{|| Stage(h,"menu key",.T.)})
@ 12,10 PROMPT "One"
@ 13,10 PROMPT "Two"
KEYBOARD Chr(26)+Chr(13)
MENU TO nMenu
Stage(h,"after menu",.T.)
Emit(h,"menu result",LTrim(Str(nMenu)))
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Nested(h)
LOCAL GetList := {}, cInner := "INNER"
Stage(h,"outer before nested",.T.)
@ 8,10 GET cInner WHEN Stage(h,"inner when",.T.) VALID Stage(h,"inner valid",.T.)
KEYBOARD Chr(13)
READ
Stage(h,"outer after nested",.T.)
RETURN .T.

STATIC FUNCTION Stage(h,cLabel,lResult)
LOCAL oGet := GetActive()
Probe(h,cLabel,{|| {ReadVar(),ActiveName(oGet),ReadUpdated(),Updated()}})
RETURN lResult

STATIC FUNCTION ActiveName(xGet)
IF ValType(xGet) == "O"
   RETURN xGet:Name
ENDIF
RETURN ValType(xGet)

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
