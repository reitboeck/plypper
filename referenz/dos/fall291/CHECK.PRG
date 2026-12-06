#include "BUTTON.CH"

PROCEDURE Main()
LOCAL GetList := {}, h := FCreate("RESULT.TXT"), nPlain := 2, nForced := 2, nLong := 9, nDrop := 7
LOCAL cCode := "B", aLong := Array(12), aFew := {"One","Two"}, n, nFocus := 0, nState := 0, nWhen := 0, nValid := 0
LOCAL oDrop, oForced

FOR n := 1 TO Len(aLong)
   aLong[n] := "Line "+Str(n,2)
NEXT
CLS
@ 3,12,8,24 GET nPlain LISTBOX aFew MESSAGE ""
ListState(h,"short",ATail(GetList))
@ 3,31,8,45 GET nForced LISTBOX aFew SCROLLBAR GUISEND Cargo := "forced" SEND PostBlock := {|| .T.}
oForced := ATail(GetList)
ListState(h,"forced",oForced)
@ 10,12,15,24 GET nLong LISTBOX aLong MESSAGE ""
ListState(h,"long without bar",ATail(GetList))
@ 10,31,16,45 GET nDrop LISTBOX aLong DROPDOWN CAPTION "&Choose" MESSAGE "Pick a line"
oDrop := ATail(GetList)
ListState(h,"drop",oDrop)
oDrop:Control:Open()
ListState(h,"opened",oDrop)
oDrop:Control:Close()
ListState(h,"closed",oDrop)
@ 3,31,8,45 GET nForced LISTBOX aLong SCROLLBAR
oForced := ATail(GetList):Control
TrackPages(h,"standard",oForced)
@ 10,31,16,45 GET nForced LISTBOX aLong DROPDOWN SCROLLBAR GUISEND Open()
oForced := ATail(GetList):Control
TrackPages(h,"dropdown",oForced)
oForced:Close()

GetList := {}
@ 17,16,24,30 GET cCode LISTBOX {{"Alpha","A"},{"Beta","B"},{"Gamma","C"},{"Delta","D"},{"Echo","E"}} SCROLLBAR DROPDOWN ;
   CAPTION "&Code" MESSAGE "Pick a code" COLOR "B/N,G/N,BG/N,R/N,RB/N,GR/N,W/N,N/W" FOCUS {|| nFocus++, Emit(h,"focus",nFocus)} STATE {|| nState++, Emit(h,"state",{nState,cCode,Hex(SaveScreen(17,16,17,16))})} ;
   WHEN {|| nWhen++, Emit(h,"when",nWhen), .T.} VALID (nValid++, Emit(h,"valid",nValid), .T.)
ListState(h,"char start",ATail(GetList))
KEYBOARD Chr(32)+Chr(24)+Chr(13)
READ SAVE
ListState(h,"char result",ATail(GetList))
Emit(h,"read",{cCode,nFocus,nState,nWhen,nValid,Updated()})
CheckColor(h)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE CheckColor(h)
LOCAL GetList := {}, n := 1, saved := ErrorBlock({|err| Break(err)}), oError
BEGIN SEQUENCE
   @ 2,12,8,24 GET n LISTBOX {"One","Two"} DROPDOWN COLOR "B/N,G/N,BG/N,R/N,RB/N,GR/N,W/N"
   Emit(h,"short dropdown color","accepted")
RECOVER USING oError
   Emit(h,"short dropdown color",{oError:Subsystem,oError:SubCode,oError:Operation,oError:GenCode})
END SEQUENCE
ErrorBlock(saved)
RETURN

STATIC PROCEDURE TrackPages(h,cLabel,oList)
LOCAL oBar
oBar := oList:VScroll
oList:Scroll(HTSCROLLUNITINC)
Emit(h,cLabel+" line",{oList:TopItem,oBar:Current,oBar:ThumbPos})
oList:Scroll(HTSCROLLBLOCKINC)
Emit(h,cLabel+" page down",{oList:TopItem,oBar:Current,oBar:ThumbPos})
oList:Scroll(HTSCROLLBLOCKDEC)
Emit(h,cLabel+" page up",{oList:TopItem,oBar:Current,oBar:ThumbPos})
RETURN

STATIC PROCEDURE ListState(h,cLabel,oGet)
LOCAL oList := oGet:Control, oBar, nRow, nCol, cHead, cFirst
oBar := oList:VScroll
nRow := oList:Top
nCol := oList:Left
cHead := SaveScreen(nRow,nCol,nRow,nCol+6)
cFirst := SaveScreen(nRow+1,nCol+1,nRow+1,nCol+7)
Emit(h,cLabel,{oGet:Row,oGet:Col,oGet:VarGet(),ValType(oGet:Reader),ValType(oGet:PostBlock),oList:ClassName(),;
   oList:Value,oList:Buffer,oList:TopItem,oList:DropDown,oList:IsOpen,oList:ItemCount,;
   oList:Caption,oList:CapRow,oList:CapCol,oList:Message,oList:ColorSpec,oList:Cargo,Hex(cHead),Hex(cFirst)})
IF oBar != NIL
   Emit(h,"bar",{oBar:Start,oBar:End,oBar:Offset,oBar:BarLength,oBar:Total,oBar:Current,oBar:ThumbPos,oBar:ColorSpec})
ENDIF
RETURN

STATIC FUNCTION Hex(cValue)
LOCAL cDigits := "0123456789ABCDEF", cText := "", n, j
FOR n := 1 TO Len(cValue)
   j := Asc(SubStr(cValue,n,1))
   cText += SubStr(cDigits,Int(j/16)+1,1)+SubStr(cDigits,j%16+1,1)
NEXT
RETURN cText

STATIC PROCEDURE Emit(h,cLabel,xValue)
FWrite(h,cLabel+"|"+Describe(xValue)+Chr(13)+Chr(10))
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
