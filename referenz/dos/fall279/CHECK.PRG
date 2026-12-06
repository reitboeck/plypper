#include "BUTTON.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oBar := TopBar(2,3,30), oPopup := PopUp(5,8), oItem, oDisabled, oSeparator
LOCAL oLoose := PopUp(10,12,16,30), saved := ErrorBlock({|err| Break(err)})
CLS
oItem := MenuItem("&Open",{|| NIL},14,"Open file",42)
oDisabled := MenuItem("&Gone",{|| NIL},7)
oDisabled:Enabled := .F.
oSeparator := MenuItem(MENU_SEPARATOR)
Probe(h,"factories",{|| {ValType(TopBar()),ValType(MenuItem("x")),oBar:ClassName(),oPopup:ClassName(),oItem:ClassName()}})
Probe(h,"item defaults",{|| {oItem:Caption,oItem:Message,oItem:ID,oItem:Shortcut,oItem:Enabled,oItem:Checked,oItem:IsPopUp(),Hex(oItem:Style),ValType(oItem:Cargo),ValType(oSeparator:Data),oSeparator:Enabled}})
Probe(h,"bar defaults",{|| {oBar:Row,oBar:Left,oBar:Right,oBar:Current,oBar:ItemCount,oBar:ColorSpec,ValType(oBar:Cargo),oBar:GetFirst(),oBar:GetLast()}})
Probe(h,"popup defaults",{|| {oPopup:Top,oPopup:Left,oPopup:Bottom,oPopup:Right,oPopup:Current,oPopup:ItemCount,oPopup:ColorSpec,Hex(oPopup:Border),ValType(oPopup:Cargo),oPopup:IsOpen()}})
oPopup:AddItem(oDisabled)
oPopup:AddItem(oSeparator)
oPopup:AddItem(oItem)
oPopup:AddItem(MenuItem("&Quit",{|| NIL}))
oItem:Checked := .T.
oBar:AddItem(MenuItem("&File",oPopup))
oBar:AddItem(oDisabled)
oBar:AddItem(MenuItem("E&xit",{|| NIL}))
Probe(h,"bar lookup",{|| {oBar:ItemCount,oBar:GetFirst(),oBar:GetLast(),oBar:GetNext(),oBar:GetPrev(),oBar:GetAccel(289),oBar:GetAccel(290),oBar:GetAccel(301),oBar:GetItem(1):IsPopUp(),ValType(oBar:GetItem(0)),oBar:GetShortCt(14)}})
Probe(h,"popup lookup",{|| {oPopup:GetFirst(),oPopup:GetLast(),oPopup:GetNext(),oPopup:GetPrev(),oPopup:GetAccel(111),oPopup:GetAccel(71),oPopup:GetShortCt(14),oPopup:GetShortCt(7)}})
oBar:Display()
Probe(h,"bar cells",{|| Cells(2,3,16)})
Probe(h,"bar hit map",{|| {oBar:HitTest(2,2),oBar:HitTest(2,3),oBar:HitTest(2,4),oBar:HitTest(2,7),oBar:HitTest(2,8),oBar:HitTest(2,9),oBar:HitTest(2,13),oBar:HitTest(2,18),oBar:HitTest(1,4)}})
oBar:Select(1)
oBar:Display()
Probe(h,"bar selected cells",{|| Cells(2,3,16)})
oBar:Select(2)
Probe(h,"disabled bar select",{|| {oBar:Current,oBar:GetNext(),oBar:GetPrev()}})
oBar:Select(3)
Probe(h,"bar wrap",{|| {oBar:Current,oBar:GetNext(),oBar:GetPrev()}})
oBar:Select(0)
Probe(h,"bar clear",{|| oBar:Current})
oPopup:Select(3)
oPopup:Open()
Probe(h,"popup open",{|| {oPopup:IsOpen(),oPopup:Top,oPopup:Left,oPopup:Bottom,oPopup:Right,oPopup:Width,oPopup:Current}})
Probe(h,"popup edges",{|| {oPopup:HitTest(3,3),oPopup:HitTest(3,4),oPopup:HitTest(4,3),oPopup:HitTest(4,4),oPopup:HitTest(5,4),oPopup:HitTest(6,4),oPopup:HitTest(7,9),oPopup:HitTest(8,10),oPopup:HitTest(9,9)}})
Probe(h,"popup border",{|| Cells(3,3,10)})
Probe(h,"popup disabled",{|| Cells(4,3,10)})
Probe(h,"popup separator",{|| Cells(5,3,10)})
Probe(h,"popup selected cells",{|| Cells(6,3,10)})
Probe(h,"popup plain cells",{|| Cells(7,3,10)})
oPopup:Close()
Probe(h,"popup restored",{|| {oPopup:IsOpen(),oPopup:Current,oPopup:HitTest(6,4),Cells(6,3,10)}})
oBar:InsItem(2,MenuItem("&New",{|| NIL}))
oBar:SetItem(3,MenuItem("&Yes",{|| NIL}))
oBar:DelItem(1)
Probe(h,"bar changed",{|| {oBar:ItemCount,oBar:GetItem(1):Caption,oBar:GetItem(2):Caption,oBar:GetItem(3):Caption}})
oLoose:AddItem(MenuItem("&A",{|| NIL}))
oLoose:AddItem(MenuItem("&B",{|| NIL}))
oLoose:AddItem(MenuItem(MENU_SEPARATOR))
oLoose:AddItem(MenuItem("&C",{|| NIL}))
Probe(h,"explicit bounds before open",{|| {oLoose:Top,oLoose:Left,oLoose:Bottom,oLoose:Right,oLoose:Width}})
oLoose:Open()
Probe(h,"explicit bounds open",{|| {oLoose:Top,oLoose:Left,oLoose:Bottom,oLoose:Right,oLoose:Width,oLoose:HitTest(13,13),oLoose:HitTest(14,13),oLoose:HitTest(15,13)}})
oLoose:Close()
oLoose:AddItem(MenuItem("&"+Chr(132)+"pfel",{|| NIL}))
Probe(h,"oem accelerator",{|| oLoose:GetAccel(132)})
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
