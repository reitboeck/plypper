PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), i
Flip_Init(6000)
GraphMode(4)
FScreen()
CLS_Screen()
Say_Text(16,25,"AB09")
Dump("FONT.BIN",12,12,53,28)
CLS_Screen()
Font_New(2)
Say_Text(16,25,"AB09")
Dump("FONT14.BIN",12,9,53,29)
CLS_Screen()
Font_New(3)
Say_Text(16,25,"AB09")
Dump("FONT16.BIN",12,7,53,29)
Font_New(1)

CLS_Screen()
FCircle(22,21,4,8)
FCircle(49,25,11,15)
Dump("CIRCLES.BIN",15,12,62,38)

CLS_Screen()
FOval(24,21,5,3,9)
FOval(50,27,11,7,15)
Dump("ELLIPSES.BIN",15,12,63,37)

CLS_Screen()
InitData(3)
Set_Type(1,1)
Set_Type(2,5)
Set_Color(1,3)
Set_Color(2,4)
Set_Area(12,12,90,90)
FOR i := 0 TO 16
   Store_Data(i,2+3*i+4*i*i+5*i*i*i,i)
NEXT
Auto_Scale()
Plot()
Dump("CHART.BIN",0,0,319,199)
TextMode()
FWrite(out,"Captured six indexed-color buffers"+Chr(13)+Chr(10))
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Dump(name,x1,y1,x2,y2)
LOCAL handle := FCreate(name), x, y, line
FOR y := y1 TO y2
   line := ""
   FOR x := x1 TO x2
      line += Chr(FPoint(x,y))
   NEXT
   FWrite(handle,line)
NEXT
FClose(handle)
RETURN
