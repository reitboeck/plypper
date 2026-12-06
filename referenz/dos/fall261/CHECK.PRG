#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, o, cData := "abc", nChecks := 0, cEmpty := ""
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
SET ESCAPE ON
ReadInsert(.F.)
ReadKill(.F.)
@ 2,10 GET cData
o := GetList[1]
ReadVar("Manual")
o:PreBlock := {|g,m| PreRun(h,g,m,.T.)}
o:PostBlock := {|g,m| PostRun(h,g,m,++nChecks)}
SetCursor(2)
KEYBOARD "x"+Chr(13)+"y"+Chr(13)
Probe(h,"accepted reader",{|| GetReader(o)})
State(h,"after retry",o)
ReadUpdated(.F.)
KEYBOARD "q"+Chr(27)
Probe(h,"escape reader",{|| GetReader(o,GetList,NIL,NIL)})
State(h,"after escape",o)
o:PreBlock := {|g,m| PreRun(h,g,m,.F.)}
SetCursor(2)
KEYBOARD "r"
Probe(h,"rejected WHEN",{|| GetReader(o,GetList,NIL,{.F.})})
State(h,"after WHEN",o)
Probe(h,"unchanged queue",{|| {NextKey(),Inkey()}})
o:PreBlock := {|g,m| PreRun(h,g,m,.T.)}
ReadUpdated(.F.)
SetKey(26,{|p,l,v| CancelKey(h,o,p,l,v)})
KEYBOARD "z"+Chr(26)
Probe(h,"key cancels reader",{|| GetReader(o)})
State(h,"after key",o)
SetKey(26,NIL)
ReadKill(.F.)
Probe(h,"invalid get",{|| GetReader(NIL)})
o := GetNew(8,10,{|| cEmpty},"empty")
KEYBOARD "q"+Chr(13)
Probe(h,"empty bound getter",{|| {GetReader(o),o:TypeOut,o:ExitState,o:HasFocus,NextKey(),Row(),Col(),SetCursor()}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION PreRun(h,o,m,lWhen)
Probe(h,"pre",{|| {o:Name,ValType(m),o:HasFocus,ReadVar(),ValType(GetActive()),ReadUpdated()}})
RETURN lWhen

STATIC FUNCTION PostRun(h,o,m,nChecks)
Probe(h,"post",{|| {nChecks,o:VarGet(),o:HasFocus,ValType(m),ReadUpdated()}})
RETURN nChecks > 1

STATIC FUNCTION CancelKey(h,o,p,l,v)
Probe(h,"bound key",{|| {p,l,v,o:VarGet(),o:HasFocus,ReadUpdated()}})
ReadKill(.T.)
RETURN .T.

STATIC PROCEDURE State(h,cLabel,o)
Probe(h,cLabel,{|| {o:VarGet(),o:HasFocus,ValType(o:Buffer),o:ExitState,ReadUpdated(),ReadVar(),Row(),Col(),SetCursor()}})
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
