PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lPicture := .T., o
SET SCOREBOARD OFF
SET VIDEOMODE TO 18
SetCursor(0)
CLS
@ 0,0 GET lPicture CHECKBOX CAPTION "" BITMAPS {"PAL8.BMP",""}
o := ATail(GetList):Control
Capture(h,"PAL.BIN",0,1,8,17)
CLS
o:Bitmaps := {"RGB24.BMP",""}
o:Display()
Capture(h,"RGB.BIN",0,1,8,17)
CLS
o:Bitmaps := {"SHORT8.BMP",""}
o:Row := 11
o:Col := 13
o:Display()
Capture(h,"SHORT.BIN",11,14,11,14)
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Capture(h,cFile,nTop,nLeft,nBottom,nRight)
LOCAL a := SaveScreen(nTop,nLeft,nBottom,nRight), f := FCreate(cFile), i, c
LOCAL width, height, size := 0
FOR i := 1 TO a[4]
   c := a[6+i]
   width := Asc(SubStr(c,1,1))+256*Asc(SubStr(c,2,1))
   height := Asc(SubStr(c,3,1))+256*Asc(SubStr(c,4,1))
   size += FWrite(f,Left(c,6+width*height/2))
NEXT
FClose(f)
FWrite(h,cFile+"|"+LTrim(Str(size))+Chr(13)+Chr(10))
RETURN
