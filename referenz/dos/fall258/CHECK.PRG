#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, o, cData := "abc", cMode := "Pass"
LOCAL aMsg := {"tag"}, cOther := "other", dValue := CToD("02/28/26"), saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
@ 2,10 GET cData
@ 3,10 GET cOther
@ 4,10 GET dValue
o := GetList[1]
ReadVar("before")
ReadKill(.F.)
Probe(h,"no WHEN",{|| {GetPreValidate(o),o:ExitState,ReadVar(),ValType(GetActive()),ReadUpdated()}})
o:PreBlock := {|g,m| PreRun(h,g,m,cMode)}
ReadUpdated(.F.)
Probe(h,"WHEN true",{|| {GetPreValidate(o,aMsg),o:ExitState,ReadUpdated()}})
cMode := "Fail"
Probe(h,"WHEN false",{|| {GetPreVali(o),o:ExitState,ReadUpdated()}})
ReadKill(.T.)
cMode := "Pass"
Probe(h,"WHEN kill",{|| {GetPreValidate(o),o:ExitState,ReadKill()}})
ReadKill(.F.)
o:PostBlock := {|g,m| PostRun(h,g,m,cData,cMode)}
o:SetFocus()
o:Overstrike("x")
o:ExitState := GE_ENTER
ReadUpdated(.F.)
Probe(h,"VALID accept",{|| {GetPostValidate(o,aMsg),cData,o:Buffer,o:Changed,o:ExitState,ReadUpdated(),Row(),Col()}})
o:Overstrike("y")
o:ExitState := GE_ENTER
ReadUpdated(.F.)
cMode := "Fail"
Probe(h,"VALID reject",{|| {GetPostVal(o),cData,o:Buffer,o:Changed,o:ExitState,ReadUpdated()}})
o:Overstrike("z")
o:ExitState := GE_ESCAPE
ReadUpdated(.F.)
Probe(h,"escape skips VALID",{|| {GetPostValidate(o),cData,o:Buffer,o:Changed,o:ExitState,ReadUpdated()}})
o:ExitState := GE_ENTER
ReadKill(.T.)
Probe(h,"VALID kill",{|| {GetPostValidate(o),cData,o:Buffer,o:Changed,o:ExitState,ReadUpdated(),ReadKill()}})
ReadKill(.F.)
o:PostBlock := {|| CancelGets()}
o:ExitState := GE_ENTER
Probe(h,"CLEAR GETS",{|| {GetPostValidate(o),o:ExitState,ReadKill()}})
ReadKill(.F.)
o:KillFocus()
o := GetList[2]
o:ExitState := GE_ENTER
Probe(h,"no VALID",{|| {GetPostValidate(o),cOther,o:ExitState,ReadUpdated()}})
o := GetList[3]
o:SetFocus()
o:Overstrike("3")
o:ExitState := GE_ENTER
ReadUpdated(.F.)
Probe(h,"invalid date",{|| {GetPostValidate(o),DToS(dValue),o:Buffer,o:Changed,o:ExitState,ReadUpdated()}})
SET SCOREBOARD ON
KEYBOARD "A"
Probe(h,"invalid date key",{|| {GetPostValidate(o),NextKey(),LastKey(),Inkey(),LastKey()}})
o:KillFocus()
Probe(h,"invalid pre",{|| GetPreValidate(NIL)})
Probe(h,"invalid post",{|| GetPostValidate(7)})
Probe(h,"missing pre",{|| GetPreValidate()})
o:PreBlock := {|| 9}
Probe(h,"invalid when result",{|| GetPreValidate(o)})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION PreRun(h,g,m,cMode)
Probe(h,"pre callback",{|| {g:Name,ValType(m),ReadUpdated(),ReadVar(),ValType(GetActive())}})
ReadUpdated(.T.)
RETURN cMode == "Pass"

STATIC FUNCTION PostRun(h,g,m,cData,cMode)
Probe(h,"post callback",{|| {g:Name,ValType(m),ReadUpdated(),g:Buffer,g:Changed,cData,Row(),Col()}})
ReadUpdated(.F.)
RETURN cMode == "Pass"

STATIC FUNCTION CancelGets()
   CLEAR GETS
RETURN .F.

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
