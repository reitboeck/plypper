#include "GETEXIT.CH"
#define K_LBUTTONDOWN 1002
#define K_ALT_G 290
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cFirst := "abc", cOther := "123", lAllow := .F., cLast := "end"
LOCAL gFirst,gOther,gLast, nAttempts := 0, nValid := 0, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
SET EVENTMASK TO 130
@ 3,12 GET cFirst VALID BeforeLeave(h,@nValid)
@ 4,12 GET cOther CAPTION "&Goto" WHEN AllowTarget(h,lAllow)
@ 5,12 GET cLast
gFirst := GetList[1]
gOther := GetList[2]
gLast := GetList[3]
SetKey(26,{|| MouseKey(h,GetList,@nAttempts)})
SetKey(25,{|| AltKey(h,GetList)})
SetKey(28,{|| Current(h)})
KEYBOARD "z"+Chr(26)+Chr(26)+Chr(26)+Chr(28)+"x"+Chr(13)+Chr(13)+Chr(27)
READ SAVE
Probe(h,"after mouse read",{|| {cFirst,cOther,cLast,Updated(),gFirst:ExitState,gOther:ExitState,gLast:ExitState,Len(GetList)}})
lAllow := .T.
SET EVENTMASK TO 128
KEYBOARD Chr(25)+Chr(28)+Chr(13)+Chr(13)+Chr(27)
READ SAVE
Probe(h,"after alt read",{|| {gFirst:ExitState,gOther:ExitState,gLast:ExitState,Updated()}})
SetKey(26,NIL)
SetKey(25,NIL)
SetKey(28,NIL)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION BeforeLeave(h,nValid)
nValid++
Probe(h,"first VALID",{|| {nValid,GetActive():VarGet(),ReadStats(12),ReadStats(13),Updated(),nValid != 1}})
RETURN nValid != 1

STATIC FUNCTION AllowTarget(h,lAllow)
Probe(h,"other WHEN",{|| {GetActive():Name,ReadStats(12),ReadStats(13),lAllow}})
RETURN lAllow .OR. ReadStats(13) == -1025

STATIC FUNCTION MouseKey(h,aGets,nAttempts)
LOCAL g := GetActive()
nAttempts++
MSetPos(4,IIf(nAttempts < 3,14,7))
GetApplyKe(g,K_LBUTTONDOWN,aGets,NIL,{.F.})
Probe(h,"mouse dispatch",{|| {g:ExitState,ReadStats(12),ReadStats(13),g:VarGet()}})
RETURN .T.

STATIC FUNCTION AltKey(h,aGets)
LOCAL g := GetActive()
GetApplyKey(g,K_ALT_G,aGets,NIL,{.F.})
Probe(h,"alt dispatch",{|| {g:ExitState,ReadStats(12),ReadStats(13)}})
RETURN .T.

STATIC FUNCTION Current(h)
Probe(h,"active field",{|| {GetActive():Name,GetActive():Pos,ReadStats(14)}})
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
