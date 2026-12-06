#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, nList := 1, cList := "A", nRadio := 1, cRadio := "A"
LOCAL aItems := {{"One","A"},{"Two","B"}}, aButtons := {RadioButto(4,4,"One","A"),RadioButto(5,4,"Two","B")}
LOCAL oBrowse, uBrowse := NIL, x, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
ReadKill(.F.)
@ 3,2,6,12 GET nList LISTBOX aItems
@ 3,14,6,24 GET cList LISTBOX aItems
@ 3,2,6,12 GET nRadio RADIOGROUP aButtons
@ 3,2,6,12 GET cRadio RADIOGROUP aButtons
FOR x := 1 TO Len(GetList)
   Choice(h,GetList[x])
NEXT
cList := "B "
ReadUpdated(.F.)
Probe(h,"exact buffer",{|| GuiPostVal(GetList[2],GetList[2]:Control,{.F.})})
Probe(h,"exact result",{|| {cList,Len(cList),ReadUpdated()}})
oBrowse := TBrowseNew(3,2,6,12)
oBrowse:AddColumn(TBColumnNew("Name",{|| "one"}))
@ 3,2,6,12 GET uBrowse TBROWSE oBrowse VALID BrowseValid(h)
GetList[5]:ExitState := GE_ENTER
ReadUpdated(.F.)
Probe(h,"browse identity",{|| {GetList[5]:Control == oBrowse,oBrowse:ClassName()}})
Probe(h,"browse valid",{|| GuiPostVal(GetList[5],oBrowse,{.F.})})
Probe(h,"browse unchanged",{|| {uBrowse,ReadUpdated(),GetList[5]:ExitState}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Choice(h,g)
LOCAL o := g:Control
g:ExitState := GE_ENTER
ReadUpdated(.F.)
Probe(h,"choice start",{|| {g:Name,o:ClassName(),g:VarGet(),o:Value,o:Buffer}})
o:Select(2)
Probe(h,"choice select",{|| {g:VarGet(),o:Value,o:Buffer}})
Probe(h,"choice valid",{|| GuiPostVal(g,o,{.F.})})
Probe(h,"choice end",{|| {g:VarGet(),o:Value,o:Buffer,ReadUpdated()}})
RETURN

STATIC FUNCTION BrowseValid(h)
Probe(h,"browse callback",{|| ReadUpdated()})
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
