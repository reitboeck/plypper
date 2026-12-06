#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cFirst := "abc", cSecond := "xyz"
LOCAL oFirst, oSecond, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
Probe(h,"initial kill",{|| ReadKill()})
Probe(h,"kill service",{|| {__KillRead(),ReadKill(),ReadKill(.F.)}})
__SetFormat({|| Hit(h,"first format")})
Probe(h,"set-format block",{|| ValType(ReadFormat())})
__SetForma("invalid")
Probe(h,"set-format nonblock",{|| ValType(ReadFormat())})
__SetFormat({|| .T.})
__SetFormat()
Probe(h,"set-format omitted",{|| ValType(ReadFormat())})
@ 2,10 GET cFirst
@ 3,10 GET cSecond
oFirst := GetList[1]
oSecond := GetList[2]
oFirst:Reader := {|g,l,m,s| Reader(h,g,l,m,s)}
SetKey(26,{|| Stop(h)})
__SetFormat({|| Hit(h,"format")})
KEYBOARD "z"+Chr(26)+Chr(13)+Chr(13)
READ SAVE
SetKey(26,NIL)
Probe(h,"after killed read",{|| {cFirst,cSecond,Len(GetList),oFirst:ExitState,ReadKill(),ReadUpdated(),ValType(ReadFormat())}})
KEYBOARD Chr(13)+Chr(13)
READ SAVE
Probe(h,"after resumed read",{|| {Len(GetList),ReadKill(),ReadUpdated(),ValType(ReadFormat())}})
__SetFormat(NIL)
GetList := {}
@ 4,10 GET cSecond WHEN Ordinary(h,"ordinary WHEN") VALID Ordinary(h,"ordinary VALID")
KEYBOARD Chr(13)
READ
Probe(h,"after ordinary read",{|| {Len(GetList),ReadKill(),ReadUpdated()}})
SetPos(4,9)
Probe(h,"empty read",{|| ReadModal({})})
Probe(h,"empty read cursor",{|| {Row(),Col(),ReadUpdated()}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Reader(h,g,l,m,s)
Probe(h,"reader context",{|| {ReadKill(),ValType(ReadFormat())}})
GetReader(g,l,m,s)
Probe(h,"reader stopped",{|| {g:ExitState,ReadKill(),ReadUpdated()}})
RETURN

STATIC FUNCTION Stop(h)
Probe(h,"inside SET KEY",{|| {ReadKill(),__KillRead(),ReadKill()}})
RETURN .T.

STATIC FUNCTION Hit(h,cLabel)
Probe(h,cLabel,{|| {ReadKill(),ValType(ReadFormat())}})
RETURN NIL

STATIC FUNCTION Ordinary(h,cLabel)
Probe(h,cLabel,{|| {ReadStats(4),ReadStats(5),ReadStats(6),ReadStats(7),ReadStats(10),ReadStats(11),ReadStats(14)}})
RETURN .T.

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
