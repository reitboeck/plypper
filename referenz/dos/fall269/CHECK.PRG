#include "GETEXIT.CH"
#define K_UP 5
#define K_DOWN 24
#define K_PGUP 18
#define K_CTRL_HOME 29
#define K_CTRL_END 23
#define K_SPACE 32
#define K_ENTER 13
#define K_TAB 9
#define K_SH_TAB 271
#define K_ESC 27
#define K_ALT_T 276
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., nChoice := 1, cChoice := "A", lPush := .F., nList := 3
LOCAL aButtons := {RadioButto(4,4,"&One","A"),RadioButto(5,4,"&Two","B")}
LOCAL oCheck, oRadio, oChar, oList, oPush
LOCAL aChoices := {"Apple","Apricot","Banana"}, lConsume := .T., saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET ESCAPE ON
ReadKill(.F.)
@ 2,2 GET lCheck CHECKBOX CAPTION "&Check" STATE {|| Action(h,"checkbox action",lCheck)}
@ 3,2,6,12 GET nChoice RADIOGROUP aButtons
@ 3,2,6,12 GET cChoice RADIOGROUP aButtons
@ 8,2,13,16 GET nList LISTBOX aChoices
@ 14,2 GET lPush PUSHBUTTON CAPTION "&Go" STATE {|| Action(h,"button action",lPush)}
oCheck := GetList[1]
oRadio := GetList[2]
oChar := GetList[3]
oList := GetList[4]
oPush := GetList[5]
ReadStats(14,1)
ReadStats(10,"Origin")
ReadStats(11,42)
ReadVar("LCheck")
Key(h,"checkbox space",oCheck,GetList,K_SPACE)
Key(h,"checkbox enter",oCheck,GetList,K_ENTER)
SetKey(K_SPACE,{|p,l,v| Bound(h,p,l,v,lConsume)})
Key(h,"binding consumes",oCheck,GetList,K_SPACE)
lConsume := .F.
Key(h,"binding passes",oCheck,GetList,K_SPACE)
SetKey(K_SPACE,NIL)
Key(h,"checkbox page up",oCheck,GetList,K_PGUP)
Key(h,"checkbox control home",oCheck,GetList,K_CTRL_HOME)
Key(h,"checkbox escape",oCheck,GetList,K_ESC)
SET ESCAPE OFF
Key(h,"checkbox escape disabled",oCheck,GetList,K_ESC)
SET ESCAPE ON
ReadStats(14,2)
Key(h,"radio up at first",oRadio,GetList,K_UP)
oRadio:Control:SetFocus()
Key(h,"radio down",oRadio,GetList,K_DOWN)
Key(h,"radio down at last",oRadio,GetList,K_DOWN)
oRadio:Control:Select(1)
Key(h,"radio ascii",oRadio,GetList,Asc("t"))
oRadio:Control:Select(1)
Key(h,"radio item shortcut",oRadio,GetList,K_ALT_T)
Key(h,"radio backtab",oRadio,GetList,K_SH_TAB)
oRadio:Control:KillFocus()
ReadStats(14,3)
oChar:Control:SetFocus()
Key(h,"character radio down",oChar,GetList,K_DOWN)
Key(h,"character radio tab",oChar,GetList,K_TAB)
oChar:Control:KillFocus()
ReadStats(14,4)
Key(h,"list down at last",oList,GetList,K_DOWN)
Key(h,"list a from end",oList,GetList,Asc("a"))
Key(h,"list a again",oList,GetList,Asc("a"))
Key(h,"list upper A",oList,GetList,Asc("A"))
oList:Control:SetFocus()
Key(h,"list down",oList,GetList,K_DOWN)
Key(h,"list up",oList,GetList,K_UP)
Key(h,"list up at first",oList,GetList,K_UP)
oList:Control:Select(3)
Key(h,"list down at end with focus",oList,GetList,K_DOWN)
oList:Control:KillFocus()
Key(h,"list control end",oList,GetList,K_CTRL_END)
ReadStats(14,5)
Key(h,"button space",oPush,GetList,K_SPACE)
oPush:Control:SetFocus()
Key(h,"focused button space",oPush,GetList,K_SPACE)
Key(h,"button enter",oPush,GetList,K_ENTER)
oPush:Control:KillFocus()
Key(h,"button tab",oPush,GetList,K_TAB)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Key(h,cLabel,g,aGets,nCode)
LOCAL o := g:Control
g:ExitState := GE_NOEXIT
Probe(h,cLabel,{|| Apply(g,o,aGets,nCode)})
RETURN

STATIC FUNCTION Apply(g,o,aGets,nCode)
GUIApplyKe(g,o,aGets,nCode,NIL,{.F.})
RETURN {g:ExitState,g:VarGet(),o:Buffer,ReadUpdated()}

STATIC FUNCTION Action(h,cLabel,xValue)
Probe(h,cLabel,{|| xValue})
RETURN NIL

STATIC FUNCTION Bound(h,cProc,nLine,cVar,lConsume)
Probe(h,"SET KEY",{|| {cProc,nLine,cVar,lConsume}})
RETURN lConsume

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
