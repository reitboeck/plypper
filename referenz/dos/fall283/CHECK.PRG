PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oCheck, oBare, saved := ErrorBlock({|err| Break(err)})
LOCAL GetList := {}, lCheck := .F., oGet
CLS
oCheck := CheckBox(4,8,"A&bc")
oBare := CheckBox(7,8)
Probe(h,"factories",{|| {ValType(CheckBox()),ValType(CheckBox(4)),ValType(CheckBox("4",8)),oCheck:ClassName(),oBare:ClassName()}})
Probe(h,"defaults",{|| {oCheck:Row,oCheck:Col,oCheck:Caption,oCheck:CapRow,oCheck:CapCol,oCheck:Buffer,oCheck:HasFocus,oCheck:TypeOut,oCheck:ColorSpec,Hex(oCheck:Style),oCheck:Message,ValType(oCheck:Cargo),ValType(oCheck:FBlock),ValType(oCheck:SBlock)}})
Probe(h,"before display",{|| Cells(4,8,15)})
Probe(h,"bare constructor",{|| {oBare:Caption,oBare:CapRow,oBare:CapCol,oBare:HitTest(7,8),oBare:HitTest(7,12)}})
oCheck:Display()
Probe(h,"display",{|| {Row(),Col(),Cells(4,8,15)}})
Probe(h,"hit map",{|| {oCheck:HitTest(4,7),oCheck:HitTest(4,8),oCheck:HitTest(4,10),oCheck:HitTest(4,11),oCheck:HitTest(4,12),oCheck:HitTest(4,14),oCheck:HitTest(4,15),oCheck:HitTest(5,8)}})
oCheck:FBlock := {|| Callback(h,"focus",oCheck)}
oCheck:SBlock := {|| Callback(h,"state",oCheck)}
Probe(h,"toggle without focus",{|| {oCheck:Select():Buffer,oCheck:HasFocus,Cells(4,8,15)}})
Probe(h,"unchanged selection",{|| {oCheck:Select(.T.):Buffer,oCheck:HasFocus}})
Probe(h,"first focus",{|| {oCheck:SetFocus():HasFocus,oCheck:Buffer,Cells(4,8,15)}})
Probe(h,"repeat focus",{|| oCheck:SetFocus():HasFocus})
Probe(h,"toggle with focus",{|| {oCheck:Select():Buffer,oCheck:HasFocus,Cells(4,8,15)}})
Probe(h,"explicit selection",{|| {oCheck:Select(.T.):Buffer,oCheck:HasFocus}})
Probe(h,"loss of focus",{|| {oCheck:KillFocus():HasFocus,oCheck:Buffer,Cells(4,8,15)}})
Probe(h,"repeat loss",{|| oCheck:KillFocus():HasFocus})
oCheck:Row := 6
oCheck:Col := 9
Probe(h,"caption position after moving body",{|| {oCheck:CapRow,oCheck:CapCol}})
oCheck:Caption := "&Moved"
oCheck:CapRow := 5
oCheck:CapCol := 3
oCheck:Style := "<X.>"
oCheck:ColorSpec := "R/W,W+/B,G/N,G+/N"
oCheck:Cargo := {1,2}
oCheck:Message := "Changed"
oCheck:Display()
Probe(h,"position and style",{|| {oCheck:Cargo,oCheck:Message,oCheck:Row,oCheck:Col,oCheck:CapRow,oCheck:CapCol,Cells(6,9,11),Cells(5,3,7),oCheck:HitTest(5,3),oCheck:HitTest(5,8),oCheck:HitTest(6,9),oCheck:HitTest(4,8)}})
oGet := GetNew(6,9,{|v| IIf(v == NIL,lCheck,lCheck := v)},"lCheck")
oGet:Control := oCheck
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
KEYBOARD " "+Chr(13)
READ SAVE
Probe(h,"read with standalone control",{|| {lCheck,oCheck:Buffer,oCheck:HasFocus,Updated(),Len(GetList)}})
SetColor("R/W,W+/B,G/N,G+/N,N+/W")
Probe(h,"system colors",{|| CheckBox(4,8):ColorSpec})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Callback(h,cKind,oCheck)
Emit(h,cKind,Describe({oCheck:HasFocus,oCheck:Buffer,Cells(oCheck:Row,oCheck:Col,oCheck:Col+2)}))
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
