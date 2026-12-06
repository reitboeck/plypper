#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, oBrowse, gBrowse, uBrowse := NIL, saved := ErrorBlock({|err| Break(err)})
FIELD NAME
SET SCOREBOARD OFF
DbCreate("T",{{"NAME","C",4,0}})
USE T
APPEND BLANK
REPLACE NAME WITH "One"
APPEND BLANK
REPLACE NAME WITH "Two"
GO TOP
oBrowse := TBrowseDB(3,2,6,12)
oBrowse:AddColumn(TBColumnNew("Name",{|| NAME}))
@ 3,2,6,12 GET uBrowse TBROWSE oBrowse MESSAGE "browse" WHEN Allowed(h) VALID Validate(h)
gBrowse := GetList[1]
Probe(h,"default browse",{|| {ValType(gBrowse:Reader),ValType(oBrowse:SetKey(24)),oBrowse:AutoLite}})
gBrowse:Reader := {|g,l,m,s| Wrap(h,g,l,m,s)}
oBrowse:AutoLite := .F.
Probe(h,"install browse keys",{|| {ValType(oBrowse:SetKey(Asc("s"),{|b,k| Key(h,"browse continue",b,k,0)})),ValType(oBrowse:SetKey(Asc("e"),{|b,k| Key(h,"browse exception",b,k,1)})),ValType(oBrowse:SetKey(Asc("q"),{|b,k| Key(h,"browse exit",b,k,-1)}))}})
SetKey(Asc("e"),{|| Global(h)})
SetKey(Asc("s"),{|| Global(h)})
@ 10,0 SAY "XXXXXXXXXX+"
KEYBOARD Chr(24)+"s"+"e"+Chr(13)
Probe(h,"browse read",{|| ReadModal(GetList,1,NIL,10,0,9,"W/R")})
Probe(h,"after browse read",{|| {RecNo(),ValType(uBrowse),oBrowse:AutoLite,gBrowse:ExitState,Updated(),StatusCells()}})
KEYBOARD "q"
Probe(h,"stop browse read",{|| ReadModal(GetList,1,NIL,10,0,9,"W/R")})
Probe(h,"after browse stop",{|| {RecNo(),oBrowse:AutoLite,gBrowse:ExitState,Updated()}})
SetKey(Asc("e"),NIL)
SetKey(Asc("s"),NIL)
Probe(h,"remove local key",{|| {ValType(oBrowse:SetKey(Asc("s"),NIL)),ValType(oBrowse:SetKey(Asc("s"))),oBrowse:ApplyKey(Asc("s"))}})
oBrowse:SetKey(0,{|b,k| k})
Probe(h,"default key handler",{|| oBrowse:ApplyKey(Asc("?"))})
oBrowse:SetKey(0,NIL)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Wrap(h,g,l,m,s)
Probe(h,"browse reader entry",{|| {g:Name,GetActive():Name,Len(l),s[1]}})
TBReader(g,l,m,s)
Probe(h,"browse reader exit",{|| {g:ExitState,g:Control:AutoLite,Updated()}})
RETURN

STATIC FUNCTION Allowed(h)
Probe(h,"browse WHEN",{|| {GetActive():Name,RecNo()}})
RETURN .T.

STATIC FUNCTION Validate(h)
Probe(h,"browse VALID",{|| {RecNo(),ValType(GetActive():VarGet()),ReadUpdated()}})
RETURN .T.

STATIC FUNCTION Key(h,cLabel,b,nKey,nResult)
Probe(h,cLabel,{|| {nKey,RecNo(),b:AutoLite,StatusCells()}})
RETURN nResult

STATIC FUNCTION Global(h)
Probe(h,"global SET KEY",{|| {RecNo(),ReadVar()}})
RETURN .T.

STATIC FUNCTION StatusCells()
LOCAL cScreen := SaveScreen(10,0,10,10), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
RETURN {cText,Asc(SubStr(cScreen,2,1)),Asc(SubStr(cScreen,22,1))}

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
