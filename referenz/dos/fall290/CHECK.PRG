#include "BUTTON.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT")

SET EVENTMASK TO 135
CLS
Trial(h,"down past end",1,22,17,11,2,.T.)
Trial(h,"up past start",3,22,17,11,12,.T.)
Trial(h,"click only",5,22,17,11,2,.T.)
Trial(h,"off track and back",7,22,17,11,2,.T.)
Trial(h,"default total",9,22,NIL,11,2,.T.)
Trial(h,"items fit",11,3,100,11,2,.T.)
Trial(h,"longer track",13,22,17,13,2,.F.)
Trial(h,"fractional target",15,22,12,11,2,.F.)
Trial(h,"open drop-down",17,22,NIL,12,2,.T.,.T.)
Trial(h,"bar taller than list",19,22,NIL,11,2,.T.,.F.,13)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Trial(h,cLabel,nPhase,nCount,nTotal,nBottom,nChoice,lGui,lDrop,nEnd)
LOCAL nBarEnd := IIf(nEnd == NIL,nBottom,nEnd)
LOCAL oList := ListBox(4,5,nBottom,20,lDrop), oBar := ScrollBar(IIf(lDrop == .T.,5,4),nBarEnd,20)
LOCAL GetList := {}, oGet, n, nCallbacks := 0

oList:VScroll := oBar
FOR n := 1 TO nCount
   oList:AddItem("Line "+Str(n,2))
NEXT
IF nTotal != NIL
   oBar:Total := nTotal
ENDIF
oList:Select(nChoice)
oGet := GetNew(4,5,{|v| IIf(v == NIL,nChoice,nChoice := v)},"nChoice")
oGet:Control := oList
AAdd(GetList,oGet)
oList:SetFocus()
IF lDrop == .T.
   oList:Open()
ENDIF
oBar:SBlock := {|| nCallbacks++}
oList:SBlock := {|| nCallbacks++}

Phase(nPhase)
Await(nPhase)
BarState(h,cLabel,oList,oBar,nChoice,nCallbacks)
Phase(nPhase+1)
IF lGui
   GUIApplyKey(oGet,oList,GetList,1002,NIL,{.F.})
ELSE
   oList:Scroll(HTSCROLLTHUMBDRAG)
ENDIF
BarState(h,"returned",oList,oBar,nChoice,nCallbacks)
Await(nPhase+1)
BarState(h,"settled",oList,oBar,nChoice,nCallbacks)
RETURN

STATIC PROCEDURE BarState(h,cLabel,oList,oBar,nChoice,nCallbacks)
LOCAL cScreen := SaveScreen(IIf(oList:DropDown,6,5),6,IIf(oList:DropDown,6,5),12), cText := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
NEXT
FWrite(h,cLabel+"|"+Num(oList:TopItem)+"|"+Num(oList:Value)+"|"+Num(oList:Buffer)+"|"+;
   Num(oBar:Current)+"|"+Num(oBar:ThumbPos)+"|"+IIf(MLeftDown(),"down","up")+"|"+;
   Num(MRow())+"|"+Num(nChoice)+"|"+Num(nCallbacks)+"|"+IIf(oList:IsOpen,"open","closed")+"|"+cText+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Num(n)
RETURN LTrim(Str(n))

STATIC PROCEDURE Phase(nPhase)
LOCAL h := FOpen("MOUSE.GO",2)
FWrite(h,Str(nPhase,2))
FClose(h)
RETURN

STATIC PROCEDURE Await(nPhase)
LOCAL n, h, cPhase
FOR n := 1 TO 100
   Inkey(.04)
   h := FOpen("MOUSE.OK")
   cPhase := Space(2)
   FRead(h,@cPhase,2)
   FClose(h)
   IF cPhase == Str(nPhase,2)
      RETURN
   ENDIF
NEXT
QUIT
