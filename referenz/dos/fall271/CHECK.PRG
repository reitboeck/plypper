#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL nList := 1, nRadio := 1, aButtons := {RadioButto(4,4,"One","A"),RadioButto(5,4,"Two","B")}
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., cText := "abc", lSkip := .F.
LOCAL gCheck, gSkip, gText, bReader, nValid := 0, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
SET ESCAPE ON
@ 3,2 GET lCheck CHECKBOX MESSAGE "toggle" WHEN Allowed(h,"checkbox WHEN",.T.) VALID Check(h,@nValid)
@ 4,2 GET lSkip CHECKBOX MESSAGE "skip" WHEN Allowed(h,"skip WHEN",.F.)
@ 5,2 GET cText MESSAGE "text"
gCheck := GetList[1]
gSkip := GetList[2]
gText := GetList[3]
bReader := gCheck:Reader
Probe(h,"default readers",{|| {ValType(bReader),ValType(gSkip:Reader),ValType(gText:Reader)}})
gCheck:Reader := {|g,l,m,s| Wrap(h,bReader,g,l,m,s)}
@ 10,0 SAY "XXXXXXXXXX+"
SetKey(26,{|| Seen(h)})
KEYBOARD Chr(26)+" "+Chr(13)+" "+Chr(13)+"x"+Chr(13)
READ SAVE MSG AT 10,0,9 MSG COLOR "W/R"
SetKey(26,NIL)
Probe(h,"after mixed read",{|| {lCheck,lSkip,cText,nValid,Len(GetList),Updated(),gCheck:ExitState,gSkip:ExitState,StatusCells()}})
gCheck:PostBlock := {|| .T.}
KEYBOARD " "+Chr(27)
Probe(h,"escape modal",{|| ReadModal({gCheck},1,NIL,10,0,9,"W/R")})
Probe(h,"escape state",{|| {lCheck,gCheck:ExitState,Updated(),StatusCells()}})
GetList := {}
@ 3,2,6,12 GET nList LISTBOX {"One","Two"}
@ 3,15,6,25 GET nRadio RADIOGROUP aButtons
SetKey(26,{|| Selection(h,nList,nRadio)})
KEYBOARD Chr(24)+Chr(26)+Chr(13)+Chr(24)+Chr(26)+Chr(13)
READ SAVE MSG AT 10,0,9
SetKey(26,NIL)
Probe(h,"after choices",{|| {nList,nRadio,Updated()}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Wrap(h,bReader,g,l,m,s)
Probe(h,"reader entry",{|| {g:Name,GetActive():Name,Len(l),ValType(m),s[1]}})
IF g:ExitState == GE_DOWN
   Eval(bReader,g,l,m,s)
ELSE
   GUIReader(g,l,m,s)
ENDIF
Probe(h,"reader exit",{|| {g:ExitState,g:Control:HasFocus,Updated()}})
RETURN

STATIC FUNCTION Allowed(h,cLabel,lAllow)
Probe(h,cLabel,{|| {GetActive():Name,ReadVar(),Updated()}})
RETURN lAllow

STATIC FUNCTION Check(h,nValid)
nValid++
Probe(h,"checkbox VALID",{|| {GetActive():VarGet(),GetActive():Control:HasFocus,Updated()}})
IF nValid == 1
   GetActive():VarPut(.F.)
ENDIF
RETURN nValid > 1

STATIC FUNCTION Selection(h,nList,nRadio)
Probe(h,"selection before exit",{|| {ReadVar(),nList,nRadio,GetActive():Control:Value,Updated()}})
RETURN .T.

STATIC FUNCTION Seen(h)
Probe(h,"visible status",{|| StatusCells()})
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
