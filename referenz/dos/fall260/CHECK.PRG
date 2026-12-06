#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, o, cData := "abc", cRead := "123"
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
@ 2,10 GET cData
o := GetList[1]
ReadKill(.F.)
ReadUpdated(.F.)
ReadVar("Manual")
o:SetFocus()
o:Overstrike("x")
Probe(h,"direct false",{|| GetDoSetKe({|p,l,v| KeyBlock(h,o,p,l,v,.F.,"ABQ")},o)})
State(h,"after direct",o)
ReadUpdated(.F.)
Probe(h,"direct nonlogical",{|| GetDoSetKey({|p,l,v| KeyBlock(h,o,p,l,v,NIL,"XYZ")},o)})
State(h,"after nonlogical",o)
SetKey(Asc("q"),{|p,l,v| KeyBlock(h,o,p,l,v,.F.,"ABC")})
GetApplyKey(o,Asc("q"))
State(h,"application falls through",o)
SetKey(Asc("q"),{|p,l,v| KeyBlock(h,o,p,l,v,.T.,"DEF")})
GetApplyKey(o,Asc("q"))
State(h,"application consumes",o)
SetKey(Asc("q"),NIL)
Probe(h,"direct kill",{|| GetDoSetKey({|| CutRead()},o)})
State(h,"after kill",o)
ReadKill(.F.)
o:KillFocus()
CLEAR GETS
@ 5,10 GET cRead WHEN InRead(h)
KEYBOARD Chr(13)
READ SAVE
KEYBOARD Chr(13)
ReadModal(GetList)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION KeyBlock(h,o,p,l,v,xReturn,cNew)
Probe(h,"block",{|| {p,l,v,o:VarGet(),o:Buffer,o:Changed,ReadUpdated()}})
o:VarPut(cNew)
ReadUpdated(.F.)
RETURN xReturn

STATIC FUNCTION CutRead()
ReadKill(.T.)
RETURN .T.

STATIC FUNCTION InRead(h)
LOCAL o := GetActive()
Probe(h,"inside READ",{|| GetDoSetKey({|p,l,v| KeyBlock(h,o,p,l,v,.T.,"456")},o)})
RETURN .T.

STATIC PROCEDURE State(h,cLabel,o)
   Probe(h,cLabel,{|| {o:Pos,o:VarGet(),o:Buffer,o:Changed,o:ExitState,ReadUpdated()}})
RETURN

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
