PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, lPicture := .T., o
SET SCOREBOARD OFF
SET VIDEOMODE TO 18
SetCursor(0)
CLS
@ 0,0 GET lPicture CHECKBOX CAPTION "" BITMAPS {"RAW4.BMP",""}
o := ATail(GetList):Control
Sample(h,"RAW4",o,"RAW4.BMP")
Sample(h,"RLE4",o,"RLE4.BMP")
Sample(h,"RAW8",o,"RAW8.BMP")
Sample(h,"RLE8",o,"RLE8.BMP")
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Sample(h,cLabel,o,cBitmap)
LOCAL y,x,cLine
CLS
o:Bitmaps := {cBitmap,""}
o:Display()
FWrite(h,cLabel+Chr(13)+Chr(10))
FOR y := 0 TO 5
   cLine := ""
   FOR x := 8 TO 16
      cLine += SubStr("0123456789ABCDEF",1+GGetPixel(x,y),1)
   NEXT
   FWrite(h,cLine+Chr(13)+Chr(10))
NEXT
RETURN
