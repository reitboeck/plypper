#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cFirst := "abc", cSecond := "xyz", oFirst, oSecond
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
ReadExit(.F.)
Probe(h,"initial",{|| Stats()})
Probe(h,"invalid index",{|| ReadStats("1")})
Probe(h,"zero index",{|| ReadStats(0)})
Probe(h,"past end",{|| ReadStats(16)})
Probe(h,"explicit NIL value",{|| {ReadStats(12,1),ReadStats(12,NIL),ReadStats(12)}})
Probe(h,"fractional index",{|| ReadStats(1.9)})
Probe(h,"update accessor",{|| {ReadStats(1,.T.),Updated(),ReadUpdated(.F.),ReadStats(1)}})
Probe(h,"format accessor",{|| {ReadStats(2,{|| 5}),Eval(ReadFormat()),ValType(ReadFormat(NIL))}})
Probe(h,"kill accessor",{|| {ReadStats(3,.T.),ReadKill(),ReadKill(.F.),ReadStats(3)}})
ReadVar("Outside")
Probe(h,"read variable",{|| {ReadVar(),ReadStats(9),ReadStats(9,"raw"),ReadVar(),ReadStats(9)}})
@ 2,10 GET cFirst
@ 3,10 GET cSecond
oFirst := GetList[1]
oSecond := GetList[2]
GetActive(oSecond)
Probe(h,"active accessor",{|| {ReadStats(8):Name,ReadStats(8,oFirst):Name,GetActive():Name}})
oFirst:Reader := {|g,l,m,s| Reader(h,g,l,m,s)}
oSecond:Reader := oFirst:Reader
SetKey(26,{|p,l,v| Tap(h,p,l,v)})
KEYBOARD Chr(5)+Chr(26)+Chr(9)+Chr(13)
READ SAVE MSG AT 10,0,9
SetKey(26,NIL)
Probe(h,"after read",{|| {Stats(),GetActive():Name,ReadVar()}})
oFirst:Reader := {|g,l,m,s| JumpReader(h,g,oSecond)}
oSecond:Reader := {|g,l,m,s| JumpTarget(h,g)}
Probe(h,"read with shortcut",{|| ReadModal(GetList,1,NIL,10,0,9)})
Probe(h,"after nested read",{|| Stats()})
SetPos(2,7)
ReadStats(15,Replicate("z"+Chr(7),10))
Probe(h,"manual snapshot",{|| EraseGetMsg(oFirst,{.T.,10,0,9,"W/R"})})
Probe(h,"snapshot cells",{|| SubStr(SaveScreen(10,0,10,9),1,6)})
ReadStats(15,NIL)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE JumpReader(h,oGet,oOther)
Probe(h,"before nested read",{|| {ReadStats(7),ReadStats(14),Len(ReadStats(15)),ReadStats(9)}})
Probe(h,"nested read",{|| ReadModal({oOther},1)})
Probe(h,"after nested return",{|| {ReadStats(7),ReadStats(14),Len(ReadStats(15)),ReadStats(9),GetActive():Name}})
Probe(h,"set shortcut target",{|| ReadStats(12,2)})
oGet:ExitState := GE_SHORTCUT
RETURN

STATIC PROCEDURE JumpTarget(h,oGet)
Probe(h,"target reader",{|| {oGet:Name,ReadStats(14),ReadStats(12),ValType(ReadStats(15)),ReadStats(9)}})
IF ReadStats(14) == 1
   ReadStats(9,"inner")
ENDIF
oGet:ExitState := GE_ENTER
RETURN

STATIC PROCEDURE Reader(h,oGet,aGets,oMenu,aMsg)
Probe(h,"reader entry",{|| {oGet:Name,oGet:ExitState,Stats()}})
GetReader(oGet,aGets,oMenu,aMsg)
Probe(h,"reader exit",{|| {oGet:Name,oGet:ExitState,ReadStats(1)}})
RETURN

STATIC FUNCTION Tap(h,cProc,nLine,cVar)
Probe(h,"key callback",{|| {cProc,nLine,cVar,ReadStats(10),ReadStats(11)}})
RETURN .T.

STATIC FUNCTION Stats()
LOCAL aData := {}, n
FOR n := 1 TO 15
   IF n == 15 .AND. ValType(ReadStats(n)) == "C"
      AAdd(aData,Len(ReadStats(n)))
   ELSE
      AAdd(aData,ReadStats(n))
   ENDIF
NEXT
RETURN aData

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
