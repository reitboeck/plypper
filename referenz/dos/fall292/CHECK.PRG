PROCEDURE Main()
LOCAL GetList := {}, h := FCreate("RESULT.TXT"), nChoice := 2, aItems := Array(22), n
LOCAL oList, seen := .F., hPhase, bMove, bRelease
CLS
FOR n := 1 TO Len(aItems)
   aItems[n] := "Line "+Str(n,2)
NEXT
@ 6,9 SAY "under the list"
@ 4,8,12,25 GET nChoice LISTBOX aItems DROPDOWN SCROLLBAR
oList := ATail(GetList):Control
ListState(h,"before",oList,nChoice)
SET EVENTMASK TO 135
bMove := SetKey(1001,{|| seen := TrackMove(h,oList,nChoice,seen)})
bRelease := SetKey(1003,{|| Release(h,oList,nChoice)})
hPhase := FOpen("MOUSE.GO",2)
FWrite(hPhase," 1")
FClose(hPhase)
READ SAVE
SetKey(1001,bMove)
SetKey(1003,bRelease)
ListState(h,"after",oList,nChoice)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION TrackMove(h,oList,nChoice,seen)
IF !seen .AND. oList:IsOpen .AND. oList:TopItem > 1
   ListState(h,"dragged",oList,nChoice)
   RETURN .T.
ENDIF
RETURN seen

STATIC PROCEDURE Release(h,oList,nChoice)
IF oList:IsOpen
   ListState(h,"opened",oList,nChoice)
ELSE
   __KillRead()
ENDIF
RETURN

STATIC PROCEDURE ListState(h,cLabel,oList,nChoice)
LOCAL oBar := oList:VScroll, cText := "", cRaw, n
cRaw := SaveScreen(6,9,6,22)
FOR n := 1 TO Len(cRaw) STEP 2
   cText += SubStr(cRaw,n,1)
NEXT
FWrite(h,cLabel+"|"+Num(nChoice)+"|"+Num(oList:Value)+"|"+Num(oList:TopItem)+"|"+Num(oBar:Current)+"|"+;
   Num(oBar:ThumbPos)+"|"+IIf(oList:IsOpen,"open","closed")+"|"+cText+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Num(n)
RETURN LTrim(Str(n))
