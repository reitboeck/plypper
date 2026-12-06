#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cOuter := "abc", cInner := "xyz"
LOCAL oOuter, oInner, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET COLOR TO G/N,N/W
@ 2,10 GET cOuter MESSAGE "Outer"
@ 3,10 GET cInner MESSAGE "Inner"
oOuter := GetList[1]
oInner := GetList[2]
oOuter:Reader := {|g,l,m,s| Outer(h,g,s,oInner)}
oInner:Reader := {|g,l,m,s| Inner(h,g,s)}
@ 10,3 SAY "0123456789+" COLOR "N/BG"
@ 11,3 SAY "abcdefghij+" COLOR "N/BG"
SetPos(1,7)
Probe(h,"outer READ",{|| ReadModal({oOuter},1,NIL,10,3,12,"W/R")})
Probe(h,"after outer READ",{|| Cells(10,3,13)})
oOuter:Message := "again"
Probe(h,"show after READ",{|| ShowGetMsg(oOuter,{.T.,10,3,12,"W/R"})})
Probe(h,"erase after READ",{|| EraseGetMsg(oOuter,{.T.,10,3,12,"W/R"})})
Probe(h,"after standalone erase",{|| Cells(10,3,13)})
GetList := {oOuter}
oOuter:Reader := {|g,l,m,s| CommandReader(h,g,l,m,s)}
KEYBOARD Chr(13)
READ SAVE MSG AT 12,3,12 MSG COLOR "W/R"
Probe(h,"after READ SAVE",{|| {Len(GetList),Cells(12,3,13)}})
KEYBOARD Chr(13)
READ MSG AT 12,3,12
Probe(h,"after READ",{|| {Len(GetList),Cells(12,3,13)}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Outer(h,oGet,aMsg,oInner)
Probe(h,"outer baseline",{|| {aMsg[1],aMsg[5],Row(),Col(),Cells(10,3,13)}})
Probe(h,"outer show",{|| ShowGetMsg(oGet,aMsg)})
Probe(h,"outer message",{|| {Row(),Col(),Cells(10,3,13)}})
Probe(h,"inner READ",{|| ReadModal({oInner},1,NIL,11,3,12)})
@ 10,3 SAY "OVERRIDE  " COLOR "W/B"
oGet:Message := ""
SetPos(4,1)
Probe(h,"outer erase alias",{|| EraseGetMs(oGet,aMsg)})
Probe(h,"outer restored",{|| {Row(),Col(),Cells(10,3,13),Cells(11,3,13)}})
oGet:ExitState := GE_ENTER
RETURN

STATIC PROCEDURE Inner(h,oGet,aMsg)
Probe(h,"inner baseline",{|| {aMsg[1],aMsg[5],Cells(11,3,13)}})
Probe(h,"inner show",{|| ShowGetMsg(oGet,aMsg)})
Probe(h,"inner message",{|| {Row(),Col(),Cells(11,3,13)}})
SetPos(5,2)
Probe(h,"inner erase",{|| EraseGetMsg(oGet,aMsg)})
Probe(h,"inner restored",{|| {Row(),Col(),Cells(11,3,13)}})
oGet:ExitState := GE_ENTER
RETURN

STATIC PROCEDURE CommandReader(h,oGet,aGets,oMenu,aMsg)
Probe(h,"command descriptor",{|| {Len(aGets),ValType(oMenu),aMsg[1],aMsg[2],aMsg[5]}})
GetReader(oGet,aGets,oMenu,aMsg)
Probe(h,"command reader exit",{|| {oGet:ExitState,Cells(12,3,13)}})
RETURN

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
RETURN {cText,Asc(SubStr(cScreen,2,1)),Asc(SubStr(cScreen,Len(cScreen)-2,1)),Asc(Right(cScreen,1))}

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
