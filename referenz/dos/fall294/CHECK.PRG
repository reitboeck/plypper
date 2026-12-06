PROCEDURE Main()
LOCAL oBrowse, oGet, uBrowse := "unchanged", GetList := {}, h := FCreate("RESULT.TXT"), oError
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
DbCreate("T",{{"NAME","C",4,0}})
USE T
APPEND BLANK
REPLACE NAME WITH "One"
APPEND BLANK
REPLACE NAME WITH "Two"
GO TOP
oBrowse := TBrowseDB(2,2,6,12)
oBrowse:AddColumn(TBColumnNew("Name",{|| NAME}))
CLEAR SCREEN
BEGIN SEQUENCE
   @ 5,8,10,20 GET uBrowse TBROWSE oBrowse MESSAGE "records" ;
      GUISEND Cargo := "browse" SEND Control:HeadSep := "-"
   oGet := ATail(GetList)
   FWrite(h,"setup|"+LTrim(Str(oBrowse:nTop))+","+LTrim(Str(oBrowse:nLeft))+","+;
      LTrim(Str(oBrowse:nBottom))+","+LTrim(Str(oBrowse:nRight))+"|"+oBrowse:Message+"|"+oBrowse:Cargo+"|"+;
      oBrowse:HeadSep+"|"+ValType(oGet:Reader)+Chr(13)+Chr(10))
   RowState(h,"before",7,8,20)
   KEYBOARD Chr(24)+Chr(13)
   READ SAVE
   RowState(h,"header",5,8,20)
   RowState(h,"separator",6,8,20)
   RowState(h,"first",7,8,20)
   RowState(h,"second",8,8,20)
   FWrite(h,"after|"+LTrim(Str(RecNo()))+"|"+uBrowse+"|"+oGet:Control:Cargo+Chr(13)+Chr(10))
RECOVER USING oError
   FWrite(h,"unexpected|"+oError:Subsystem+"|"+oError:Operation+"|"+LTrim(Str(oError:SubCode))+Chr(13)+Chr(10))
END SEQUENCE
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE RowState(h,cLabel,nRow,nLeft,nRight)
LOCAL cRaw := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", n
FOR n := 1 TO Len(cRaw) STEP 2
   cText += SubStr(cRaw,n,1)
NEXT
FWrite(h,cLabel+"|"+cText+Chr(13)+Chr(10))
RETURN
