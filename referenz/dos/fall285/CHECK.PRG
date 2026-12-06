PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oButton, oBare, saved := ErrorBlock({|err| Break(err)})
CLS
oButton := RadioButto(4,8,"A&bc","code")
oBare := RadioButto(7,8)
Probe(h,"factories",{|| {ValType(RadioButto()),ValType(RadioButto(4)),ValType(RadioButto("4",8)),ValType(oBare),oButton:ClassName()}})
Probe(h,"defaults",{|| {oButton:Row,oButton:Col,oButton:Caption,oButton:CapRow,oButton:CapCol,oButton:Data,oButton:Buffer,oButton:HasFocus,oButton:ColorSpec,Hex(oButton:Style),ValType(oButton:Cargo),ValType(oButton:FBlock),ValType(oButton:SBlock)}})
Probe(h,"typeout message",{|| oButton:TypeOut})
Probe(h,"status message",{|| oButton:Message})
Probe(h,"bare caption and col",{|| {oBare:Caption,oBare:CapCol}})
Probe(h,"bare data",{|| oBare:Data})
Probe(h,"omitted data",{|| RadioButto(7,8,"&Ab"):Data})
Probe(h,"numeric data",{|| RadioButto(7,8,"n",19):Data})
Probe(h,"before display",{|| Cells(4,8,15)})
oButton:Display()
Probe(h,"display",{|| {Row(),Col(),Cells(4,8,15)}})
Probe(h,"hit map",{|| {oButton:HitTest(4,7),oButton:HitTest(4,8),oButton:HitTest(4,10),oButton:HitTest(4,11),oButton:HitTest(4,12),oButton:HitTest(4,14),oButton:HitTest(4,15),oButton:HitTest(5,8)}})
Probe(h,"accelerator",{|| {oButton:IsAccel(Asc("b")),oButton:IsAccel(Asc("B")),oButton:IsAccel(304),oButton:IsAccel(Asc("a")),oButton:IsAccel(NIL)}})
oButton:FBlock := {|| Callback(h,"focus",oButton)}
oButton:SBlock := {|| Callback(h,"state",oButton)}
Probe(h,"select without focus",{|| {oButton:Select(.T.):Buffer,oButton:HasFocus,Cells(4,8,15)}})
Probe(h,"first focus",{|| {oButton:SetFocus():HasFocus,oButton:Buffer,Cells(4,8,15)}})
Probe(h,"repeat focus",{|| oButton:SetFocus():HasFocus})
Probe(h,"toggle with focus",{|| {oButton:Select():Buffer,oButton:HasFocus,Cells(4,8,15)}})
Probe(h,"explicit selection",{|| {oButton:Select(.T.):Buffer,oButton:HasFocus}})
Probe(h,"unchanged selection",{|| {oButton:Select(.T.):Buffer,oButton:HasFocus}})
Probe(h,"loss of focus",{|| {oButton:KillFocus():HasFocus,oButton:Buffer,Cells(4,8,15)}})
Probe(h,"repeat loss",{|| oButton:KillFocus():HasFocus})
oButton:Row := 6
oButton:Col := 9
Probe(h,"caption position after moving body",{|| {oButton:CapRow,oButton:CapCol}})
oButton:Caption := "&Moved"
oButton:CapRow := 5
oButton:CapCol := 3
oButton:Style := "<X.>"
oButton:ColorSpec := "R/W,W+/B,G/N,G+/N,W/G,R/N,BR+/N"
oButton:Cargo := {1,2}
Probe(h,"array cargo",{|| oButton:Cargo})
oButton:Cargo := "note"
oButton:Data := "m"
oButton:Display()
Probe(h,"position and style",{|| {oButton:Cargo,oButton:Data,oButton:Row,oButton:Col,oButton:CapRow,oButton:CapCol,Cells(6,9,11),Cells(5,3,7),oButton:HitTest(5,3),oButton:HitTest(5,8),oButton:HitTest(6,9),oButton:HitTest(4,8)}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Callback(h,cKind,oButton)
Emit(h,cKind,Describe({oButton:HasFocus,oButton:Buffer,Cells(oButton:Row,oButton:Col,oButton:Col+2)}))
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
