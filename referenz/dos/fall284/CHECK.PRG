PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oPush, oBare, saved := ErrorBlock({|err| Break(err)})
LOCAL GetList := {}, lPressed := .F., oGet
CLS
oPush := PushButton(4,8,"&Go")
oBare := PushButton(7,8)
Probe(h,"factories",{|| {ValType(PushButton()),ValType(PushButton(4)),ValType(PushButton(4,"8")),oPush:ClassName(),oBare:ClassName()}})
Probe(h,"defaults",{|| {oPush:Row,oPush:Col,oPush:Caption,oPush:Buffer,oPush:HasFocus,oPush:TypeOut,oPush:ColorSpec,Hex(oPush:Style),oPush:Message,ValType(oPush:Cargo),ValType(oPush:FBlock),ValType(oPush:SBlock)}})
Probe(h,"before display",{|| Cells(4,8,13)})
Probe(h,"bare constructor",{|| {oBare:Caption,oBare:HitTest(7,8),oBare:HitTest(7,9),oBare:HitTest(7,10)}})
oPush:Display()
Probe(h,"display",{|| {Row(),Col(),Cells(4,8,13)}})
Probe(h,"hit map",{|| {oPush:HitTest(4,7),oPush:HitTest(4,8),oPush:HitTest(4,9),oPush:HitTest(4,11),oPush:HitTest(4,12),oPush:HitTest(5,8)}})
oPush:FBlock := {|| Callback(h,"focus",oPush)}
oPush:SBlock := {|| Callback(h,"state",oPush)}
Probe(h,"select without focus",{|| {oPush:Select():Buffer,oPush:HasFocus,Cells(4,8,13)}})
Probe(h,"first focus",{|| {oPush:SetFocus():HasFocus,oPush:Buffer,Cells(4,8,13)}})
Probe(h,"repeat focus",{|| oPush:SetFocus():HasFocus})
Probe(h,"first select",{|| {oPush:Select():Buffer,oPush:HasFocus,Cells(4,8,13)}})
Probe(h,"second select",{|| {oPush:Select():Buffer,oPush:HasFocus,Cells(4,8,13)}})
KEYBOARD Chr(13)+Chr(13)+"xy"
Probe(h,"key release selection",{|| {oPush:Select(13):Buffer,Inkey(),Inkey()}})
Probe(h,"loss of focus",{|| {oPush:KillFocus():HasFocus,oPush:Buffer,Cells(4,8,13)}})
Probe(h,"repeat loss",{|| oPush:KillFocus():HasFocus})
oGet := GetNew(4,8,{|v| IIf(v == NIL,lPressed,lPressed := v)},"lPressed")
oGet:Control := oPush
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
KEYBOARD Chr(13)+"  x"+Chr(27)
READ SAVE
Probe(h,"read with standalone control",{|| {lPressed,oPush:Buffer,oPush:HasFocus,Updated(),Len(GetList),oGet:ExitState}})
oPush:SetFocus()
MSetPos(4,9)
KEYBOARD "xy"
GUIApplyKey(oGet,oPush,GetList,1002,NIL,{.F.})
Probe(h,"mouse selection",{|| {oPush:Buffer,Inkey(),Inkey()}})
oPush:KillFocus()
oPush:Row := 9
oPush:Col := 12
oPush:Caption := "E&xit"
oPush:Style := "[{]}<>+-"
oPush:ColorSpec := "R/W,W+/B,G/N,G+/N"
oPush:Cargo := {3,4}
oPush:Message := "Go away"
oPush:Display()
Probe(h,"box style",{|| {oPush:Row,oPush:Col,oPush:Cargo,oPush:Message,Cells(8,12,17),Cells(9,12,17),Cells(10,12,17)}})
Probe(h,"box hit map",{|| {oPush:HitTest(8,12),oPush:HitTest(8,13),oPush:HitTest(8,17),oPush:HitTest(9,12),oPush:HitTest(9,13),oPush:HitTest(9,17),oPush:HitTest(10,12),oPush:HitTest(10,13),oPush:HitTest(10,17),oPush:HitTest(11,12)}})
Probe(h,"box bottom and right",{|| {Cells(11,12,17),oPush:HitTest(11,17),oPush:HitTest(11,18),oPush:HitTest(12,13)}})
SetColor("R/W,W+/B,G/N,G+/N,N+/W")
Probe(h,"system colors",{|| PushButton(4,8):ColorSpec})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Callback(h,cKind,oPush)
Emit(h,cKind,Describe({oPush:HasFocus,oPush:Buffer,Cells(oPush:Row,oPush:Col,oPush:Col+3)}))
RETURN .T.

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", cColors := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
   cColors += SubStr(cScreen,n+1,1)
NEXT
RETURN {Hex(cText),Hex(cColors)}

STATIC FUNCTION Hex(cValue)
LOCAL cDigits := "0123456789ABCDEF", cText := "", n, j
FOR n := 1 TO Len(cValue)
   j := Asc(SubStr(cValue,n,1))
   cText += SubStr(cDigits,Int(j/16)+1,1)+SubStr(cDigits,j%16+1,1)
NEXT
RETURN cText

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
