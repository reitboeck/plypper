PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oList := ListBox(4,10,8,23), oChar := ListBox(12,10,17,23)
LOCAL saved := ErrorBlock({|err| Break(err)})
CLS
Probe(h,"factory",{|| {ValType(ListBox()),ValType(ListBox(1,2,3)),ValType(ListBox(1,"2",3,4)),oList:ClassName()}})
Probe(h,"defaults",{|| {oList:Top,oList:Left,oList:Bottom,oList:Right,oList:Caption,oList:CapRow,oList:CapCol,oList:Buffer,oList:Value,oList:TopItem,oList:ItemCount,oList:DropDown,oList:IsOpen,oList:TypeOut,oList:HasFocus,oList:ColorSpec,Hex(oList:ColdBox),Hex(oList:HotBox),ValType(oList:VScroll),oList:Message}})
oList:AddItem("Alpha","A")
oList:AddItem("Beta","B")
oList:AddItem("beta plus","BB")
oList:AddItem("Gamma")
oList:AddItem("Delta",17)
Probe(h,"items",{|| {oList:ItemCount,oList:TypeOut,oList:GetItem(1),oList:GetItem(4),oList:GetText(5),oList:GetData(5),oList:GetItem(0),oList:GetItem(6)}})
Probe(h,"text search",{|| {oList:FindText("be",1,.F.,.F.),oList:FindText("be",1,.T.,.F.),oList:FindText("Beta",3,.F.,.T.),oList:FindText("a",2,.F.,.F.),oList:FindText("G",9,.F.,.F.)}})
Probe(h,"data search",{|| {oList:FindData("B"),oList:FindData("b",1,.F.,.T.),oList:FindData("Gamma"),oList:FindData("B",3,.T.,.F.)}})
Probe(h,"data mixed types",{|| oList:FindData(17)})
oList:Caption := "&Items"
oList:CapRow := 3
oList:CapCol := 8
oList:Display()
Probe(h,"display",{|| {Row(),Col(),Cells(3,7,13),Cells(4,10,15),Cells(5,10,19)}})
Probe(h,"hit map",{|| {oList:HitTest(3,8),oList:HitTest(3,12),oList:HitTest(3,13),oList:HitTest(4,10),oList:HitTest(5,10),oList:HitTest(5,11),oList:HitTest(7,11),oList:HitTest(8,23),oList:HitTest(9,11)}})
oList:FBlock := {|| Trace(h,"focus",oList)}
oList:SBlock := {|| Trace(h,"state",oList)}
Probe(h,"select numeric",{|| {oList:Select(2),oList:Value,oList:Buffer,oList:TopItem,Cells(6,10,19)}})
Probe(h,"next without focus",{|| {oList:NextItem():Value,oList:PrevItem():Value}})
oList:SetFocus()
Probe(h,"focused display",{|| {Cells(4,10,15),Cells(6,10,19)}})
Probe(h,"character match",{|| {oList:Select("BB"),oList:Value,oList:Buffer,oList:TopItem}})
Probe(h,"character miss",{|| {oList:Select("none"),oList:Value,oList:Buffer,oList:TopItem}})
Probe(h,"select last",{|| {oList:Select(5),oList:Value,oList:Buffer,oList:TopItem,oList:HitTest(5,11),oList:HitTest(7,11)}})
Probe(h,"next at last",{|| oList:NextItem():Value})
Probe(h,"previous",{|| {oList:PrevItem():Value,oList:Buffer,oList:TopItem}})
Probe(h,"next",{|| {oList:NextItem():Value,oList:Buffer,oList:TopItem}})
oList:PrevItem()
Probe(h,"top item setter",{|| {oList:TopItem := 1,oList:TopItem,oList:Value}})
Probe(h,"scroll up",{|| {oList:Scroll(-3074):Value,oList:TopItem}})
Probe(h,"scroll down",{|| {oList:Scroll(-3075):Value,oList:TopItem}})
oList:KillFocus()
oList:SetItem(2,{"New","X"})
oList:SetText(3,"Bold")
oList:SetData(3,"Y")
Probe(h,"set data result",{|| {oList:GetItem(3),oList:GetData(3)}})
oList:InsItem(2,"First","Z")
Probe(h,"item edits",{|| {oList:ItemCount,oList:GetItem(2),oList:GetItem(3),oList:GetItem(4),oList:Value,oList:Buffer,oList:TopItem}})
oList:DelItem(6)
oList:DelItem(5)
Probe(h,"delete items",{|| {oList:ItemCount,oList:Value,oList:Buffer,oList:TopItem,oList:GetItem(4)}})
oChar:AddItem("Alpha","A")
oChar:AddItem("Beta","B")
oChar:AddItem("Gamma")
Probe(h,"char initialization",{|| {oChar:Select("B"),oChar:Value,oChar:Buffer,oChar:TopItem}})
Probe(h,"move in char mode",{|| {oChar:Select(1),oChar:Value,oChar:Buffer,oChar:Select(3),oChar:Value,oChar:Buffer}})
Probe(h,"char mode miss",{|| {oChar:Select("none"),oChar:Value,oChar:Buffer}})
Probe(h,"zero selection",{|| {oChar:Select(0),oChar:Value,oChar:Buffer,oChar:TopItem}})
Probe(h,"invalid selection",{|| {oList:Select(99),oList:Value,oList:Buffer,oList:TopItem}})
Probe(h,"no selection argument",{|| {oList:Select(),oList:Value,oList:Buffer,oList:TopItem}})
oList:Caption := "All"
oList:Display()
Probe(h,"unmarked caption",{|| Cells(3,7,13)})
oList:Caption := "A&bc"
oList:Display()
Probe(h,"internal accelerator",{|| Cells(3,7,13)})
oList:DelItem(4)
Probe(h,"delete selected last item",{|| {oList:ItemCount,oList:Value,oList:Buffer,oList:TopItem}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Trace(h,cKind,oList)
Emit(h,cKind,Describe({oList:HasFocus,oList:Value,oList:Buffer,oList:TopItem}))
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
