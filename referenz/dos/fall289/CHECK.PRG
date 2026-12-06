#include "BUTTON.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oV := ScrollBar(3,10,20), oH := ScrollBar(4,11,14,NIL,SCROLL_HORIZONTAL)
LOCAL oList := ListBox(12,5,17,26), oBar := ScrollBar(12,17,26), n, saved := ErrorBlock({|err| Break(err)})
LOCAL GetList := {}, oGet, nChoice := 8
CLS
Probe(h,"factory",{|| {ValType(ScrollBar()),ValType(ScrollBar(1,2)),oV:ClassName(),oH:ClassName()}})
Probe(h,"vertical defaults",{|| {oV:Start,oV:End,oV:Offset,oV:Orient,oV:BarLength,oV:Current,oV:Total,oV:ThumbPos,Hex(oV:Style),oV:ColorSpec,ValType(oV:SBlock),ValType(oV:Cargo)}})
Probe(h,"horizontal defaults",{|| {oH:Orient,oH:BarLength,oH:Current,oH:Total,oH:ThumbPos,Hex(oH:Style),oH:ColorSpec}})
oV:SBlock := {|| BarState(h,"bar callback",oV)}
oV:Display()
Probe(h,"vertical display",{|| {Row(),Col(),ColumnCells(3,10,20)}})
Probe(h,"initial hits",{|| {oV:HitTest(2,20),oV:HitTest(3,20),oV:HitTest(4,20),oV:HitTest(7,20),oV:HitTest(10,20),oV:HitTest(5,19)}})
oV:Total := 17
oV:Current := 9
Probe(h,"position before update",{|| {oV:Current,oV:Total,oV:ThumbPos,ColumnCells(3,10,20)}})
oV:Update()
Probe(h,"position after update",{|| {oV:Current,oV:Total,oV:ThumbPos,ColumnCells(3,10,20)}})
Probe(h,"middle hits",{|| {oV:HitTest(4,20),oV:HitTest(6,20),oV:HitTest(7,20),oV:HitTest(9,20)}})
oV:Current := 17
oV:Update()
Probe(h,"last current",{|| {oV:Current,oV:ThumbPos,ColumnCells(3,10,20)}})
oV:ThumbPos := 2
oV:Update()
Probe(h,"explicit thumb",{|| {oV:Current,oV:ThumbPos,ColumnCells(3,10,20)}})
oV:Current := 2
oV:Update()
Probe(h,"rounding early",{|| oV:ThumbPos})
oV:Current := 5
oV:Update()
Probe(h,"rounding later",{|| oV:ThumbPos})
oV:Total := 12
oV:Current := 2
oV:Update()
Probe(h,"rounding exact",{|| oV:ThumbPos})
oH:Style := "<:O>"
oH:ColorSpec := "R/W,W+/B"
oH:Total := 4
oH:Current := 3
oH:ThumbPos := 2
oH:Display()
Probe(h,"horizontal display",{|| {oH:ThumbPos,Cells(14,4,11),oH:HitTest(14,4),oH:HitTest(14,6),oH:HitTest(14,11),oH:HitTest(13,6)}})
oList:VScroll := oBar
FOR n := 1 TO 8
   oList:AddItem("Line "+LTrim(Str(n)))
NEXT
oList:Select(1)
oList:Display()
Probe(h,"attached defaults",{|| {oBar:Current,oBar:Total,oBar:BarLength,oBar:ThumbPos,oList:TopItem,oList:HitTest(12,26),ColumnCells(12,17,26)}})
oList:Select(8)
Probe(h,"attached select last",{|| {oBar:Current,oBar:Total,oBar:ThumbPos,oList:TopItem,oList:Value,oList:HitTest(13,26),ColumnCells(12,17,26)}})
oList:Scroll(HTSCROLLUNITDEC)
Probe(h,"scroll unit decrease",{|| {oBar:Current,oBar:ThumbPos,oList:TopItem,oList:Value}})
oList:Scroll(HTSCROLLBLOCKDEC)
Probe(h,"scroll block decrease",{|| {oBar:Current,oBar:ThumbPos,oList:TopItem,oList:Value}})
oList:Scroll(HTSCROLLUNITINC)
Probe(h,"scroll unit increase",{|| {oBar:Current,oBar:ThumbPos,oList:TopItem,oList:Value}})
oList:Scroll(HTSCROLLBLOCKINC)
Probe(h,"scroll block increase",{|| {oBar:Current,oBar:ThumbPos,oList:TopItem,oList:Value}})
Probe(h,"attached top assignment",{|| {oList:TopItem := 2,oList:TopItem,oBar:Current,oBar:ThumbPos,oList:Value}})
oGet := GetNew(12,5,{|v| IIf(v == NIL,nChoice,nChoice := v)},"nChoice")
oGet:Control := oList
AAdd(GetList,oGet)
oList:SetFocus()
MSetPos(12,26)
GUIApplyKey(oGet,oList,GetList,1002,NIL,{.F.})
Probe(h,"mouse scroll arrow",{|| {oBar:Current,oList:TopItem,oList:Value,nChoice}})
MSetPos(15,26)
GUIApplyKey(oGet,oList,GetList,1002,NIL,{.F.})
Probe(h,"mouse scroll page",{|| {oBar:Current,oList:TopItem,oList:Value,nChoice}})
oList:KillFocus()
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION BarState(h,cLabel,oBar)
Emit(h,cLabel,Describe({oBar:Current,oBar:Total,oBar:ThumbPos}))
RETURN .T.

STATIC FUNCTION ColumnCells(nTop,nBottom,nCol)
LOCAL cScreen := SaveScreen(nTop,nCol,nBottom,nCol), cText := "", cColors := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
   cColors += SubStr(cScreen,n+1,1)
NEXT
RETURN {Hex(cText),Hex(cColors)}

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
