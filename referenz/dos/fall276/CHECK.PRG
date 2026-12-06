#include "GETEXIT.CH"
#define K_LBUTTONDOWN 1002
#define K_LDBLCLK 1006
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., uBrowse := NIL
LOCAL oBrowse,gBrowse,gCheck,oName,oCity, saved := ErrorBlock({|err| Break(err)})
FIELD NAME, CITY
SET SCOREBOARD OFF
ReadKill(.F.)
DbCreate("T",{{"NAME","C",4,0},{"CITY","C",4,0}})
USE T
APPEND BLANK
REPLACE NAME WITH "One", CITY WITH "York"
APPEND BLANK
REPLACE NAME WITH "Two", CITY WITH "Lyon"
APPEND BLANK
REPLACE NAME WITH "Tri", CITY WITH "Bonn"
GO TOP
oBrowse := TBrowseDB(4,4,12,22)
oName := TBColumnNew("Name",{|| NAME})
oCity := TBColumnNew("City",{|| CITY})
oName:Width := 6
oCity:Width := 6
oCity:Footing := "City"
oBrowse:AddColumn(oName)
oBrowse:AddColumn(oCity)
oBrowse:ColSep := "|"
oBrowse:HeadSep := "-"
oBrowse:FootSep := "="
@ 2,4 GET lCheck CHECKBOX CAPTION "&Check"
@ 4,4,12,22 GET uBrowse TBROWSE oBrowse
gCheck := GetList[1]
gBrowse := GetList[2]
oBrowse:ForceStable()
Probe(h,"default hit state",{|| {oBrowse:MRowPos,oBrowse:MColPos,ValType(oBrowse:SetKey(K_LBUTTONDOWN))}})
Probe(h,"heading first",{|| Hit(oBrowse,4,7)})
Probe(h,"heading second",{|| Hit(oBrowse,4,14)})
Probe(h,"heading sep",{|| Hit(oBrowse,5,7)})
Probe(h,"cell first",{|| Hit(oBrowse,6,7)})
Probe(h,"cell second",{|| Hit(oBrowse,7,14)})
Probe(h,"cell separator",{|| Hit(oBrowse,7,13)})
Probe(h,"inner margin",{|| Hit(oBrowse,7,4)})
Probe(h,"blank data row",{|| Hit(oBrowse,10,14)})
Probe(h,"footing separator",{|| Hit(oBrowse,11,14)})
Probe(h,"footing",{|| Hit(oBrowse,12,14)})
Probe(h,"outside",{|| Hit(oBrowse,13,14)})
Probe(h,"hit on GET",{|| gBrowse:HitTest(7,14)})
Probe(h,"mouse moves within browse",{|| Move(oBrowse,7,14)})
Probe(h,"mouse misses",{|| Move(oBrowse,13,14)})
MSetPos(8,7)
Probe(h,"apply left click",{|| Apply(oBrowse)})
ReadStats(14,2)
Probe(h,"TBApply click within",{|| ClickBrowse(gBrowse,oBrowse,GetList,7,14,K_LBUTTONDOWN)})
Probe(h,"TBApply click other GET",{|| ClickBrowse(gBrowse,oBrowse,GetList,2,5,K_LDBLCLK)})
oBrowse:GoTop():Home():ForceStable()
SetKey(26,{|| FocusBrowse(h,GetList)})
SetKey(25,{|| InspectBrowse(h,oBrowse)})
SET EVENTMASK TO 130
KEYBOARD Chr(26)+Chr(25)+Chr(24)+Chr(25)+Chr(13)
READ SAVE
SetKey(26,NIL)
SetKey(25,NIL)
Probe(h,"after mouse read",{|| {gCheck:ExitState,gBrowse:ExitState,RecNo(),oBrowse:RowPos,oBrowse:ColPos,ValType(uBrowse)}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Hit(o,nRow,nCol)
MSetPos(nRow,nCol)
RETURN {o:HitTest(nRow,nCol),o:MRowPos,o:MColPos}

STATIC FUNCTION Move(o,nRow,nCol)
LOCAL nStatus
MSetPos(nRow,nCol)
nStatus := TBMouse(o,nRow,nCol)
o:ForceStable()
RETURN {nStatus,RecNo(),o:RowPos,o:ColPos}

STATIC FUNCTION Apply(o)
LOCAL nStatus := o:ApplyKey(K_LBUTTONDOWN)
o:ForceStable()
RETURN {nStatus,RecNo(),o:RowPos,o:ColPos}

STATIC FUNCTION ClickBrowse(g,o,aGets,nRow,nCol,nKey)
MSetPos(nRow,nCol)
ReadStats(12,0)
ReadStats(13,0)
g:ExitState := GE_NOEXIT
TBApplyKey(g,o,aGets,nKey,NIL,{.F.})
RETURN {g:ExitState,ReadStats(12),ReadStats(13),RecNo(),o:RowPos,o:ColPos}

STATIC FUNCTION FocusBrowse(h,aGets)
LOCAL g := aGets[1]
MSetPos(7,14)
GUIApplyKe(g,g:Control,aGets,K_LBUTTONDOWN,NIL,{.F.})
Probe(h,"posted browse hit",{|| {g:ExitState,ReadStats(12),ReadStats(13)}})
RETURN .T.

STATIC FUNCTION InspectBrowse(h,o)
Probe(h,"focused browse cell",{|| {GetActive():Name,RecNo(),o:RowPos,o:ColPos}})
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
