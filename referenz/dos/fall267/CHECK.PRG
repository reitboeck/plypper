#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., oGet, oBox, lWhen := .T., lValid := .F.
LOCAL lPush := .F., oPush, lAgain := .F.
LOCAL aMessage := {.F.}, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
ReadKill(.F.)
@ 2,4 GET lCheck CHECKBOX WHEN Pre(h,lWhen,GetActive()) VALID Post(h,lValid,GetActive())
oGet := GetList[1]
oBox := oGet:Control
GetActive(oGet)
Probe(h,"identity",{|| {oGet:Name,oGet:ClassName(),oBox:ClassName(),oGet:Row,oGet:Col,oGet:VarGet(),oGet:ExitState,oBox:Buffer}})
oGet:PreBlock := {|g,s| Pre(h,lWhen,g,s)}
oGet:PostBlock := {|g,s| Post(h,lValid,g,s)}
Probe(h,"pre true",{|| GUIPreValidate(oGet,oBox,aMessage)})
Probe(h,"after pre true",{|| {oGet:ExitState,ReadUpdated()}})
lWhen := .F.
Probe(h,"pre false alias",{|| GuiPreVali(oGet,oBox,aMessage)})
Probe(h,"after pre false",{|| {oGet:ExitState,ReadUpdated()}})
oGet:PreBlock := {|g,s| ReadKill(.T.),.T.}
Probe(h,"pre kill",{|| GuiPreVali(oGet,oBox,aMessage)})
Probe(h,"after pre kill",{|| {oGet:ExitState,ReadKill()}})
ReadKill(.F.)
oGet:ExitState := GE_ENTER
Probe(h,"select true",{|| {ValType(oBox:Select(.T.)),oBox:Buffer,lCheck}})
Probe(h,"post rejects",{|| GUIPostValidate(oGet,oBox,aMessage)})
Probe(h,"after post rejects",{|| {lCheck,oBox:Buffer,oGet:ExitState,ReadUpdated(),Row(),Col()}})
lValid := .T.
ReadUpdated(.F.)
oBox:Select(.T.)
Probe(h,"post accepts alias",{|| GuiPostVal(oGet,oBox,aMessage)})
Probe(h,"after post accepts",{|| {lCheck,oBox:Buffer,oGet:ExitState,ReadUpdated()}})
oBox:Select(.F.)
oGet:ExitState := GE_ESCAPE
Probe(h,"post escape",{|| GuiPostVal(oGet,oBox,aMessage)})
Probe(h,"after escape",{|| {lCheck,oBox:Buffer,ReadUpdated()}})
oGet:ExitState := GE_ENTER
oGet:PostBlock := {|g,s| ReadKill(.T.),.F.}
Probe(h,"post kill",{|| GuiPostVal(oGet,oBox,aMessage)})
Probe(h,"after post kill",{|| {lCheck,oGet:ExitState,ReadKill(),ReadUpdated()}})
ReadKill(.F.)
oGet:PreBlock := {|g,s| "invalid"}
Probe(h,"pre nonlogical",{|| GuiPreVali(oGet,oBox,aMessage)})
oGet:ExitState := GE_ENTER
oGet:PostBlock := {|g,s| "raw"}
Probe(h,"post nonlogical",{|| GuiPostVal(oGet,oBox,aMessage)})
Probe(h,"missing get",{|| GuiPreVali(NIL,oBox,aMessage)})
GetList := {}
@ 3,8 GET lCheck CHECKBOX WHEN Ordinary(h,"ordinary WHEN",GetActive()) ;
                        VALID Ordinary(h,"ordinary VALID",GetActive())
KEYBOARD " "+Chr(13)
READ SAVE
Probe(h,"after ordinary",{|| {lCheck,GetList[1]:Control:Buffer,Updated()}})
GetList := {}
@ 4,8 GET lCheck CHECKBOX VALID Retry(h,GetActive(),@lAgain)
lCheck := .F.
GetList[1]:Control:Select(.F.)
KEYBOARD " "+Chr(13)+" "+Chr(13)
READ SAVE
Probe(h,"after retry",{|| {lCheck,lAgain,GetList[1]:Control:Buffer,Updated()}})
@ 5,8 GET lPush PUSHBUTTON
oPush := GetList[2]
oPush:ExitState := GE_ENTER
Probe(h,"pushbutton",{|| {oPush:Control:ClassName(),oPush:Control:Buffer,GuiPostVal(oPush,oPush:Control,aMessage),lPush}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Retry(h,g,lAgain)
LOCAL lAccept := lAgain
Probe(h,"VALID retry",{|| {g:VarGet(),g:Control:Buffer,lAccept}})
IF !lAccept
   g:VarPut(.F.)
   lAgain := .T.
ENDIF
RETURN lAccept

STATIC FUNCTION Ordinary(h,cLabel,g)
Probe(h,cLabel,{|| {g:Name,g:Control:ClassName(),g:VarGet(),g:Control:Buffer,ReadUpdated()}})
RETURN .T.

STATIC FUNCTION Pre(h,lResult,g,s)
Probe(h,"WHEN",{|| {g:Name,ValType(s),ReadUpdated()}})
ReadUpdated(.T.)
RETURN lResult

STATIC FUNCTION Post(h,lResult,g,s)
Probe(h,"VALID",{|| {g:Name,g:VarGet(),ValType(s),ReadUpdated()}})
g:VarPut(.F.)
ReadUpdated(.F.)
RETURN lResult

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
