PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, oList := ListBox(4,10,9,22,.T.), oGet
LOCAL nChoice := 1, cChoice := "B", saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
CLS
@ 6,10 SAY "under list"
SetPos(2,2)
oList:Caption := "&Pick"
oList:CapRow := 3
oList:CapCol := 10
oList:AddItem("Alpha","A")
oList:AddItem("Beta","B")
oList:AddItem("Gamma","C")
oList:AddItem("Delta","D")
Probe(h,"defaults",{|| {oList:DropDown,oList:IsOpen,oList:TopItem,oList:Value,oList:Buffer,Hex(oList:ColdBox),Hex(oList:HotBox)}})
oList:Select(2)
oList:Display()
Probe(h,"closed display",{|| {Row(),Col(),Cells(3,9,14),Cells(4,10,22),Cells(6,10,22)}})
Probe(h,"closed hits",{|| {oList:HitTest(3,10),oList:HitTest(4,9),oList:HitTest(4,10),oList:HitTest(4,21),oList:HitTest(4,22),oList:HitTest(6,11)}})
oList:Open()
Probe(h,"open display",{|| {oList:IsOpen,oList:Value,oList:TopItem,Cells(4,10,22),Cells(5,10,22),Cells(6,10,22),Cells(7,10,22)}})
Probe(h,"open hits",{|| {oList:HitTest(4,10),oList:HitTest(4,11),oList:HitTest(4,22),oList:HitTest(5,10),oList:HitTest(5,11),oList:HitTest(6,11),oList:HitTest(7,11),oList:HitTest(8,11),oList:HitTest(9,22)}})
oList:Select(3)
oList:Close()
Probe(h,"restored",{|| {oList:IsOpen,oList:Value,oList:Buffer,Cells(4,10,22),Cells(6,10,22)}})
oGet := GetNew(4,10,{|v| IIf(v == NIL,nChoice,nChoice := v)},"nChoice")
oGet:Control := oList
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
oList:SetFocus()
MSetPos(4,22)
GUIApplyKey(oGet,oList,GetList,1002,NIL,{.F.})
Probe(h,"mouse opens list",{|| {oList:IsOpen,oList:Value,oList:HitTest(7,11)}})
MSetPos(7,11)
GUIApplyKey(oGet,oList,GetList,1002,NIL,{.F.})
Probe(h,"mouse selects and closes",{|| {oList:IsOpen,oList:Value,oList:Buffer,Cells(6,10,22)}})
oList:KillFocus()
nChoice := 1
KEYBOARD " "+Chr(24)+Chr(13)
READ SAVE
Probe(h,"read numeric",{|| {nChoice,oList:Value,oList:Buffer,oList:IsOpen,oList:HasFocus,Updated(),oGet:ExitState,Cells(6,10,22)}})
GetList := {}
oList := ListBox(12,10,17,22,.T.)
oList:AddItem("Alpha","A")
oList:AddItem("Beta","B")
oList:AddItem("Gamma","C")
oGet := GetNew(12,10,{|v| IIf(v == NIL,cChoice,cChoice := v)},"cChoice")
oGet:Control := oList
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
KEYBOARD "g"+Chr(13)
READ SAVE
Probe(h,"read character",{|| {cChoice,oList:Value,oList:Buffer,oList:IsOpen,oList:HasFocus,Updated(),oGet:ExitState}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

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
