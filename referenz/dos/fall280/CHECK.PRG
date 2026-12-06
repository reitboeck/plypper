#include "BUTTON.CH"
#define K_ALT_F 289
#define K_LBUTTONDOWN 1002
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, oBar := TopBar(1,6,40), oFile := PopUp(), oMore := PopUp(), oDisabled
LOCAL oSolo := PopUp(5,35)
LOCAL cFirst := "abc", lCheck := .F., saved := ErrorBlock({|err| Break(err)}), nAction := 0
SET CONFIRM ON
SET SCOREBOARD OFF
CLS
oBar:AddItem(MenuItem("&File",oFile,,"File menu"))
oBar:AddItem(MenuItem("&Run",{|o| Action(h,o,@nAction)},,"Run now",40))
oDisabled := MenuItem("&Disabled",{|o| Action(h,o,@nAction)},7,,99)
oDisabled:Enabled := .F.
oFile:AddItem(oDisabled)
oFile:AddItem(MenuItem("&Open",{|o| Action(h,o,@nAction)},14,"Open file",20))
oFile:AddItem(MenuItem(MENU_SEPARATOR))
oFile:AddItem(MenuItem("&More",oMore,,"More options"))
oMore:AddItem(MenuItem("&Save",{|o| Action(h,o,@nAction)},19,"Save file",30))
oBar:Display()
@ 8,6 SAY "under popup"
SetPos(10,20)
SetKey(25,{|| Emit(h,"menu status",Describe(TextAt(14,2,20)))})
KEYBOARD Chr(24)+Chr(25)+Chr(13)
Probe(h,"modal open",{|| {MenuModal(oBar,1,14,2,20,"W/B"),nAction,oBar:Current,oFile:IsOpen(),oFile:Current,Row(),Col()}})
SetKey(25,NIL)
Probe(h,"screen restored",{|| {TextAt(8,6,16),TextAt(14,2,12)}})
KEYBOARD Chr(24)+"ms"
Probe(h,"modal nested",{|| {MenuModal(oBar,1),nAction,oBar:Current,oFile:IsOpen(),oMore:IsOpen()}})
KEYBOARD Chr(4)+Chr(13)
Probe(h,"modal next bar",{|| {MenuModal(oBar,1),nAction,oBar:Current}})
KEYBOARD Chr(24)+Chr(27)+Chr(27)
Probe(h,"modal escape",{|| {MenuModal(oBar,1),nAction,oBar:Current,oFile:IsOpen()}})
@ 12,12 GET cFirst MESSAGE "Edit field"
@ 13,12 GET lCheck CHECKBOX CAPTION "&Check"
SetKey(26,{|| Apply(h,GetList,oBar,K_ALT_F)})
SetKey(28,{|| Apply(h,GetList,oBar,K_LBUTTONDOWN)})
SET EVENTMASK TO 134
KEYBOARD "z"+Chr(14)+Chr(26)+Chr(24)+"o"+Chr(28)+Chr(24)+"ms"+"y"+Chr(13)+Chr(13)
READ SAVE MENU oBar MSG AT 16,2,30 MSG COLOR "W/B"
Probe(h,"after read",{|| {cFirst,lCheck,nAction,Updated(),Len(GetList),oBar:Current,oFile:IsOpen(),oMore:IsOpen(),TextAt(16,2,12)}})
SET EVENTMASK TO 128
KEYBOARD "q"+Chr(13)+Chr(14)+Chr(13)
Probe(h,"readmodal result",{|| {ReadModal(GetList,NIL,oBar),cFirst,lCheck,nAction,oFile:IsOpen()}})
oSolo:AddItem(MenuItem("&Solo",{|o| Action(h,o,@nAction)},,,50))
KEYBOARD Chr(13)
Probe(h,"modal solo item",{|| {MenuModal(oSolo,1),nAction,oSolo:IsOpen(),oSolo:Current}})
KEYBOARD Chr(27)
Probe(h,"modal solo escape",{|| {MenuModal(oSolo,1),oSolo:IsOpen(),oSolo:Current}})
SetKey(26,NIL)
SetKey(28,NIL)
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Action(h,oItem,nAction)
LOCAL oGet := GetActive(), cName := "", cBuffer := ""
nAction++
IF ValType(oGet) == "O"
   cName := oGet:Name
   cBuffer := oGet:Buffer
ENDIF
Emit(h,"action",Describe({oItem:ID,oItem:Caption,nAction,cName,cBuffer,TextAt(14,2,12),TextAt(16,2,12)}))
RETURN .T.

STATIC FUNCTION Apply(h,aGets,oBar,nKey)
LOCAL oGet := GetActive()
MSetPos(1,8)
GetApplyKe(oGet,nKey,aGets,oBar,{.T.,16,2,30,"W/B",NIL,NIL,NIL,NIL,NIL})
Emit(h,"resume",Describe({oGet:Name,oGet:Pos,oGet:ExitState,oBar:Current}))
RETURN .T.

STATIC FUNCTION TextAt(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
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
