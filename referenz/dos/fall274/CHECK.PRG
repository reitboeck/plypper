#include "GETEXIT.CH"
#define K_LBUTTONDOWN 1002
#define K_LDBLCLK 1006
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., nChoice := 1, cEdit := "abc"
LOCAL gCheck,gList,gEdit,oCheck,oList, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
ReadKill(.F.)
@ 2,10 GET lCheck CHECKBOX CAPTION "&Choose"
@ 6,4,10,16 GET nChoice LISTBOX {"Alpha","Beta","Gamma"}
@ 12,8 GET cEdit
gCheck := GetList[1]
gList := GetList[2]
gEdit := GetList[3]
oCheck := gCheck:Control
oList := gList:Control
Probe(h,"checkbox hit map",{|| {oCheck:HitTest(2,10),oCheck:HitTest(2,11),oCheck:HitTest(2,12),oCheck:HitTest(2,13),oCheck:HitTest(2,14),oCheck:HitTest(2,19),oCheck:HitTest(3,10)}})
Probe(h,"list hit map",{|| {oList:HitTest(6,4),oList:HitTest(7,5),oList:HitTest(8,5),oList:HitTest(9,5),oList:HitTest(7,4),oList:HitTest(8,16),oList:HitTest(10,5),oList:HitTest(8,17)}})
oCheck:SetFocus()
ReadStats(14,1)
Probe(h,"click current checkbox",{|| Click(gCheck,GetList,2,11)})
Probe(h,"click current caption",{|| Click(gCheck,GetList,2,15)})
Probe(h,"click outside",{|| Click(gCheck,GetList,20,20)})
Probe(h,"click list",{|| Click(gCheck,GetList,8,5)})
gList:PreBlock := {|| Reject(h)}
Probe(h,"click list rejected by WHEN",{|| Click(gCheck,GetList,8,5)})
gList:PreBlock := {|| .T.}
Probe(h,"click text field",{|| Click(gCheck,GetList,12,9)})
oCheck:KillFocus()
oList:SetFocus()
ReadStats(14,2)
Probe(h,"click second item",{|| Click(gList,GetList,8,5)})
Probe(h,"double click third item",{|| Click(gList,GetList,9,5,K_LDBLCLK)})
Probe(h,"click border",{|| Click(gList,GetList,6,4)})
oList:KillFocus()
oList:Select(1)
nChoice := 1
SetKey(26,{|| MouseKey(h,GetList)})
SET EVENTMASK TO 130
KEYBOARD Chr(26)+Chr(13)+Chr(13)
READ SAVE
SetKey(26,NIL)
Probe(h,"mouse read",{|| {lCheck,nChoice,gCheck:ExitState,gList:ExitState,Len(GetList),ReadUpdated()}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION MouseKey(h,aGets)
Probe(h,"posted mouse hit",{|| Click(aGets[1],aGets,9,5)})
RETURN .T.

STATIC FUNCTION Reject(h)
Probe(h,"candidate during WHEN",{|| {ReadStats(12),ReadStats(13)}})
RETURN .F.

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
