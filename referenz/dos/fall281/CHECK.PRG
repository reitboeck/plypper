PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), oBar := TopBar(1,6,40), oFirst := PopUp(), oSecond := PopUp(), oNested := PopUp()
LOCAL oDisabled, nID := -9, nCount := 0, saved := ErrorBlock({|err| Break(err)})
LOCAL aMsg := {.T.,17,3,17,"W/B",NIL,NIL,NIL,NIL,NIL}
SET SCOREBOARD OFF
CLS
oFirst:AddItem(MenuItem("&Open",{|o| Action(h,o,@nCount)},14,"Open file",20))
oDisabled := MenuItem("&Off",{|o| Action(h,o,@nCount)},7,"Disabled",70)
oDisabled:Enabled := .F.
oFirst:AddItem(oDisabled)
oFirst:AddItem(MenuItem("&Other",{|o| Action(h,o,@nCount)},7,,71))
oFirst:AddItem(MenuItem("&More",oNested,,"More options"))
oNested:AddItem(MenuItem("&Save",{|o| Action(h,o,@nCount)},19,"Save file",30))
oNested:AddItem(MenuItem("&Zero",{|o| Action(h,o,@nCount)},26,"Zero ID",0))
oSecond:AddItem(MenuItem("S&econd",{|o| Action(h,o,@nCount)},14,"Second",40))
oBar:AddItem(MenuItem("&File",oFirst,,"File menu"))
oBar:AddItem(MenuItem("&Edit",oSecond,,"Edit menu"))
oBar:AddItem(MenuItem("&Direct",{|o| Action(h,o,@nCount)},15,"Direct",50))
oBar:Display()
Probe(h,"direct bar lookup",{|| oBar:GetShortCt(15)})
Probe(h,"direct bar shortcut",{|| {IsShortCut(oBar,15,@nID),nID,oBar:Current}})
Probe(h,"quick lookup missing",{|| {IsQuick(oFirst,18,@nID),nID,oFirst:Current}})
Probe(h,"quick lookup disabled duplicate",{|| {IsQuick(oFirst,7,@nID),nID,oFirst:Current}})
Probe(h,"quick lookup direct",{|| {IsQuick(oFirst,14,@nID),nID,oFirst:Current,nCount}})
Probe(h,"quick lookup nested",{|| {IsQuick(oFirst,19,@nID),nID,oFirst:Current,oNested:Current,nCount}})
Probe(h,"quick lookup zero",{|| {IsQuick(oFirst,26,@nID),nID,oNested:Current,nCount}})
Probe(h,"shortcut first",{|| {IsShortCut(oBar,14,@nID),nID,oBar:Current,oFirst:Current,nCount}})
oBar:Select(2)
Probe(h,"shortcut from current",{|| {IsShortCut(oBar,14,@nID),nID,oBar:Current,oSecond:Current,nCount}})
Probe(h,"shortcut wraps without reference",{|| {IsShortCut(oBar,19,nID),nID,oBar:Current,oNested:Current,nCount}})
Probe(h,"hide message outside menu",{|| {ShowMsg(aMsg,.F.),TextAt(17,3,17)}})
SetKey(25,{|| CheckMsg(h,aMsg)})
KEYBOARD Chr(24)+Chr(25)+Chr(27)+Chr(27)
Probe(h,"menu status session",{|| {MenuModal(oBar,1,17,3,17,"W/B"),TextAt(17,3,17),nCount}})
SetKey(25,NIL)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION CheckMsg(h,aMsg)
LOCAL cOld := aMsg[5], cColors
Probe(h,"message before",{|| {TextAt(17,3,17),CellColor(17,3)}})
Probe(h,"erase message",{|| {ShowMsg(aMsg,.F.),TextAt(17,3,17),CellColor(17,3)}})
aMsg[5] := "GR+/R"
Probe(h,"show custom message",{|| {ShowMsg(aMsg,.T.),TextAt(17,3,17),CellColor(17,3),aMsg[5]}})
aMsg[5] := NIL
cColors := SetColor("N+/W")
Probe(h,"show default message",{|| {ShowMsg(aMsg,.T.),TextAt(17,3,17),CellColor(17,3),aMsg[5]}})
Probe(h,"restore original status background",{|| {ShowMsg(aMsg,.F.),TextAt(17,3,17),CellColor(17,3)}})
SetColor(cColors)
aMsg[5] := cOld
RETURN .T.

STATIC FUNCTION Action(h,oItem,nCount)
nCount++
Emit(h,"action",Describe({oItem:ID,oItem:Caption,nCount}))
RETURN .T.

STATIC FUNCTION TextAt(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
RETURN cText

STATIC FUNCTION CellColor(nRow,nCol)
RETURN Asc(SubStr(SaveScreen(nRow,nCol,nRow,nCol),2,1))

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
