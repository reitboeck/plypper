#include "GETEXIT.CH"
#define K_UP 5
#define K_DOWN 24
#define K_PGDN 3
#define K_CTRL_HOME 29
#define K_CTRL_END 23
#define K_ENTER 13
#define K_TAB 9
#define K_SH_TAB 271
#define K_ESC 27
#define K_ALT_G 290
#define K_ALT_B 304
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, oBrowse, gBrowse, uBrowse := NIL, lGo := .F., lWhen := .T.
LOCAL saved := ErrorBlock({|err| Break(err)})
FIELD NAME
SET SCOREBOARD OFF
SET ESCAPE ON
ReadKill(.F.)
DbCreate("T",{{"NAME","C",4,0}})
USE T
APPEND BLANK
REPLACE NAME WITH "One"
APPEND BLANK
REPLACE NAME WITH "Two"
GO TOP
oBrowse := TBrowseDB(3,2,6,12)
oBrowse:AddColumn(TBColumnNew("Name",{|| NAME}))
@ 3,2,6,12 GET uBrowse TBROWSE oBrowse VALID Change(h,"browse VALID")
@ 8,2 GET lGo CHECKBOX CAPTION "&Go" WHEN Change(h,"target WHEN",lWhen) VALID Change(h,"target VALID")
gBrowse := GetList[1]
gBrowse:Caption := "&Browse"
ReadStats(14,1)
ReadStats(12,0)
Key(h,"up",gBrowse,oBrowse,GetList,K_UP)
Key(h,"down",gBrowse,oBrowse,GetList,K_DOWN)
Key(h,"page down",gBrowse,oBrowse,GetList,K_PGDN)
Key(h,"control home",gBrowse,oBrowse,GetList,K_CTRL_HOME)
Key(h,"tab",gBrowse,oBrowse,GetList,K_TAB)
Key(h,"backtab",gBrowse,oBrowse,GetList,K_SH_TAB)
Key(h,"enter",gBrowse,oBrowse,GetList,K_ENTER)
Key(h,"control end",gBrowse,oBrowse,GetList,K_CTRL_END)
Key(h,"escape",gBrowse,oBrowse,GetList,K_ESC)
SET ESCAPE OFF
Key(h,"escape disabled",gBrowse,oBrowse,GetList,K_ESC)
SET ESCAPE ON
SetKey(K_TAB,{|| Change(h,"bound tab")})
Key(h,"tab intercepted",gBrowse,oBrowse,GetList,K_TAB)
SetKey(K_TAB,NIL)
Key(h,"browse shortcut",gBrowse,oBrowse,GetList,K_ALT_G)
ReadStats(12,0)
lWhen := .F.
Key(h,"browse shortcut rejected",gBrowse,oBrowse,GetList,K_ALT_G)
ReadStats(14,2)
GetList[2]:ExitState := GE_NOEXIT
Probe(h,"wrap-around shortcut",{|| Wrap(GetList)})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Key(h,cLabel,g,o,aGets,nCode)
g:ExitState := GE_NOEXIT
Probe(h,cLabel,{|| Apply(g,o,aGets,nCode)})
RETURN

STATIC FUNCTION Apply(g,o,aGets,nCode)
TBApplyKey(g,o,aGets,nCode,NIL,{.F.})
RETURN {g:ExitState,RecNo(),ReadStats(12)}

STATIC FUNCTION Wrap(aGets)
LOCAL g := aGets[2]
GuiApplyKey(g,g:Control,aGets,K_ALT_B,NIL,{.F.})
RETURN {g:ExitState,ReadStats(12)}

STATIC FUNCTION Change(h,cLabel,lValue)
Probe(h,cLabel,{|| ReadUpdated()})
RETURN IIf(lValue == NIL,.T.,lValue)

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
