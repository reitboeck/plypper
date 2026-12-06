#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cFirst := "abc", cSkip := "123", cLast := "end"
LOCAL oFirst, oSkip, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
SET ESCAPE ON
ReadInsert(.F.)
@ 2,10 GET cFirst WHEN Stage(h,"first WHEN",.T.) VALID Stage(h,"first VALID",.T.)
@ 3,10 GET cSkip WHEN Stage(h,"skip WHEN",.F.)
@ 4,10 GET cLast WHEN Stage(h,"last WHEN",.T.) VALID Stage(h,"last VALID",.T.)
oFirst := GetList[1]
oSkip := GetList[2]
oFirst:Reader := {|g,a,m,s| Delegate(h,g,a,m,s)}
oSkip:Reader := {|g,a,m,s| Delegate(h,g,a,m,s)}
ReadVar("Outside")
SetCursor(2)
KEYBOARD "x"+Chr(9)+"z"+Chr(13)
READ SAVE
Probe(h,"after read",{|| {cFirst,cSkip,cLast,Len(GetList),oFirst:ExitState,oSkip:ExitState,Updated(),ReadVar(),ValType(GetActive()),Row(),Col(),SetCursor()}})
SetCursor(1)
KEYBOARD Chr(27)
Probe(h,"modal from second",{|| ReadModal(GetList,2)})
Probe(h,"after modal",{|| {cLast,Len(GetList),oSkip:ExitState,Updated(),ReadVar(),ValType(GetActive()),SetCursor()}})
oFirst:Message := "tip"
@ 10,0 SAY "XXXXXXXXXX+"
SetKey(26,{|| MessageSeen(h)})
KEYBOARD Chr(26)+Chr(13)
Probe(h,"message modal",{|| ReadModal({oFirst},1,NIL,10,0,9,"W/R")})
SetKey(26,NIL)
Probe(h,"message after read",{|| MessageCells()})
KEYBOARD Chr(29)+Chr(9)+Chr(13)
Probe(h,"control home modal",{|| ReadModal(GetList,3)})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Delegate(h,g,a,m,s)
Probe(h,"reader entry",{|| {g:Name,ReadVar(),GetActive():Name,g:ExitState,Len(a),ValType(m),ValType(s),Len(s),s[1]}})
GetReader(g,a,m,s)
Probe(h,"reader exit",{|| {g:Name,g:ExitState,g:HasFocus,ReadUpdated()}})
RETURN

STATIC FUNCTION Stage(h,cLabel,lResult)
LOCAL o := GetActive()
Probe(h,cLabel,{|| {ReadVar(),o:Name,o:HasFocus,ReadUpdated()}})
RETURN lResult

STATIC FUNCTION MessageSeen(h)
Probe(h,"message visible",{|| MessageCells()})
RETURN .T.

STATIC FUNCTION MessageCells()
LOCAL cScreen := SaveScreen(10,0,10,10), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
RETURN {cText,Asc(SubStr(cScreen,2,1)),Asc(SubStr(cScreen,20,1)),Asc(SubStr(cScreen,22,1))}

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
