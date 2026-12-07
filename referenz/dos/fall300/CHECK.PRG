PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lCheck := .F., lPush := .F., nChoice := 1, o
SET SCOREBOARD OFF
SET VIDEOMODE TO 18
SetCursor(0)
CLS
@ 3,4 GET lCheck CHECKBOX CAPTION Chr(219) BITMAPS {"ON.BMP","OFF.BMP"}
o := ATail(GetList):Control
Emit(h,"check off",Pix(32,48,40,16))
o:Select(.T.)
Emit(h,"check on",Pix(32,48,40,16))
o:SetFocus()
Emit(h,"check focus",Pix(32,48,40,16))
o:Bitmaps := {"ON.BMP","MISSING.BMP"}
o:Select(.F.)
Emit(h,"missing check bitmap",Pix(32,48,40,16))

@ 6,4 GET lPush PUSHBUTTON CAPTION Chr(219) BITMAP "ON.BMP"
Emit(h,"default button",Pix(32,96,23,18))
@ 9,4 GET lPush PUSHBUTTON CAPTION Chr(219) COLOR "R/G,B/W,GR+/BG,N+/R" ;
   SIZE X 31 Y 25 BITMAP "ON.BMP" BMPOFF X 5 Y 6 CAPOFF X 19 Y 4
o := ATail(GetList):Control
Emit(h,"custom button",Pix(32,144,33,27))
o:SetFocus()
Emit(h,"button focused",Pix(32,144,33,27))
o:SBlock := {|| Emit(h,"button pressed",Pix(32,144,33,27))}
o:Select()
Emit(h,"button released",Pix(32,144,33,27))

@ 16,4,21,16 GET nChoice LISTBOX {" "} DROPDOWN BITMAP "lib.bmu"
o := ATail(GetList):Control
Emit(h,"dropdown library",Pix(127,256,14,16))
o:Open()
Emit(h,"dropdown open",Pix(130,256,11,16))
o:Close()
Emit(h,"dropdown closed",Pix(127,256,14,16))

@ 25,4,29,16 GET nChoice LISTBOX {" "} DROPDOWN BITMAP "MISSING.BMP"
Emit(h,"missing dropdown bitmap",Pix(130,400,11,16))
Emit(h,"still checked above",{Pix(40,48,8,8)[1]})
@ 27,45 GET lCheck CHECKBOX CAPTION Chr(219)
Emit(h,"default checkbox resource",Pix(360,432,40,16))
@ 29,45 GET lPush PUSHBUTTON CAPTION ""
Emit(h,"button without bitmap",Pix(360,464,14,16))
@ 22,40 SAY Space(3) COLOR "W/B"
@ 22,40 GET lCheck CHECKBOX CAPTION "" BITMAPS {"", "ICON.ICO"}
Emit(h,"icon transparency",Pix(328,352,16,16))
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Pix(x,y,nWidth,nHeight)
LOCAL a := {}, dx, dy, c
FOR dy := 0 TO nHeight-1
   c := ""
   FOR dx := 0 TO nWidth-1
      c += SubStr("0123456789ABCDEF",GGetPixel(x+dx,y+dy)+1,1)
   NEXT
   AAdd(a,c)
NEXT
RETURN a

STATIC PROCEDURE Emit(h,cLabel,a)
LOCAL i
FWrite(h,cLabel+Chr(13)+Chr(10))
FOR i := 1 TO Len(a)
   FWrite(h,a[i]+Chr(13)+Chr(10))
NEXT
RETURN
