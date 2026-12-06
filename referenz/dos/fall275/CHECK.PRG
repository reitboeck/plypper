#include "GETEXIT.CH"
#define K_LBUTTONDOWN 1002
#define K_LDBLCLK 1006
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, nChoice := 1, lPush := .F., nCalls := 0
LOCAL aButtons := {RadioButto(4,5,"&One","A"),RadioButto(5,5,"&Two","B")}
LOCAL gRadio,gPush,oRadio,oPush, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
ReadKill(.F.)
@ 3,2,7,17 GET nChoice RADIOGROUP aButtons CAPTION "&Choose"
@ 9,5 GET lPush PUSHBUTTON CAPTION "&Run" STATE {|| Activate(h,@nCalls,GetList[2])}
gRadio := GetList[1]
gPush := GetList[2]
oRadio := gRadio:Control
oPush := gPush:Control
Probe(h,"radio hit map",{|| {oRadio:HitTest(3,2),oRadio:HitTest(3,4),oRadio:HitTest(4,2),oRadio:HitTest(4,5),oRadio:HitTest(4,8),oRadio:HitTest(4,9),oRadio:HitTest(5,10),oRadio:HitTest(6,5),oRadio:HitTest(7,17),oRadio:HitTest(8,5)}})
Probe(h,"push hit map",{|| {oPush:HitTest(9,4),oPush:HitTest(9,5),oPush:HitTest(9,6),oPush:HitTest(9,8),oPush:HitTest(9,9),oPush:HitTest(9,10),oPush:HitTest(10,6)}})
ReadStats(14,1)
oRadio:SetFocus()
Probe(h,"radio click item two",{|| Click(gRadio,GetList,5,10)})
Probe(h,"radio blank",{|| Click(gRadio,GetList,6,5)})
Probe(h,"radio double click item one",{|| Click(gRadio,GetList,4,6,K_LDBLCLK)})
Probe(h,"outgoing push hit",{|| Click(gRadio,GetList,9,7)})
oRadio:KillFocus()
ReadStats(14,2)
Probe(h,"push click unfocused",{|| Click(gPush,GetList,9,7)})
oPush:SetFocus()
KEYBOARD Chr(13)+Chr(27)
Probe(h,"push click focused",{|| Click(gPush,GetList,9,7)})
KEYBOARD Chr(13)+Chr(27)
Probe(h,"push double click",{|| Click(gPush,GetList,9,7,K_LDBLCLK)})
oPush:KillFocus()
Probe(h,"after direct",{|| {nChoice,lPush,nCalls}})
SetKey(26,{|| NextPush(h,GetList)})
SET EVENTMASK TO 130
KEYBOARD Chr(26)+Chr(27)+Chr(27)+Chr(27)+Chr(27)
READ SAVE
SetKey(26,NIL)
Probe(h,"after read",{|| {gRadio:ExitState,gPush:ExitState,nChoice,lPush,nCalls}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Activate(h,nCalls,g)
nCalls++
Probe(h,"state block",{|| {nCalls,g:VarGet(),g:Control:Buffer,g:Control:HasFocus}})
RETURN NIL

STATIC FUNCTION NextPush(h,aGets)
Probe(h,"posted push hit",{|| Click(aGets[1],aGets,9,7)})
RETURN .T.

STATIC FUNCTION Click(g,aGets,nRow,nCol,nKey)
LOCAL o := g:Control
MSetPos(nRow,nCol)
ReadStats(12,0)
ReadStats(13,0)
g:ExitState := GE_NOEXIT
GUIApplyKe(g,o,aGets,IIf(nKey == NIL,K_LBUTTONDOWN,nKey),NIL,{.F.})
RETURN {g:ExitState,ReadStats(12),ReadStats(13),g:VarGet(),o:Buffer}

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
