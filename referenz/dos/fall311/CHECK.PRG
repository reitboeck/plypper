#include "LLIBG.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a
Emit(h,"initial",GSETPAL())
Emit(h,"text query",GSETPAL(1))
Emit(h,"text set",GSETPAL(1,63,2,17))
Emit(h,"text changed",GSETPAL(1))
SET VIDEOMODE TO 18
SetCursor(0)
Emit(h,"vga",GSETPAL())
Emit(h,"numeric previous",GSETPAL(4,11,22,33))
Emit(h,"numeric read",GSETPAL(4))
Emit(h,"array previous",GSETPAL(4,{50,40,30}))
Emit(h,"array read",GSETPAL(4))
Emit(h,"range previous",GSETPAL(4,-1,64,127))
Emit(h,"range read",GSETPAL(4))
Emit(h,"bad index",GSETPAL(16))
Emit(h,"negative index",GSETPAL(-1))
Emit(h,"bad args",GSETPAL(4,3))
Emit(h,"sparse",GSETPAL({{1,4,5,6},{4,7,8,9}}))
Emit(h,"sparse 1",GSETPAL(1))
Emit(h,"sparse 4",GSETPAL(4))
a := GSETPAL()
GSETPAL(1,23,24,25)
Emit(h,"restore previous",GSETPAL(a))
Emit(h,"restored",GSETPAL(1))
GPUTPIXEL(5,5,4,LLG_MODE_SET)
GSETPAL(4,63,63,63)
Emit(h,"pixel index",GGETPIXEL(5,5))
GSETPAL(4,{0,0,252})
GPUTPIXEL(6,5,4,LLG_MODE_SET)
GFRAME(8,5,11,8,{255,0,0},{255,0,0},{255,0,0},2,2,2,2,LLG_MODE_SET)
Emit(h,"rgb after palette",{GGETPIXEL(6,5),GGETPIXEL(9,6)})
Emit(h,"invalid components",GSETPAL(4,{3,NIL,9}))
Emit(h,"after invalid components",GSETPAL(4))
SET VIDEOMODE TO 3
Emit(h,"return text",GSETPAL(1))
SET VIDEOMODE TO 18
Emit(h,"return vga",GSETPAL(1))
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN


STATIC PROCEDURE Emit(h,label,value)
FWrite(h,label+"|"+Describe(value)+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Describe(value)
LOCAL t := ValType(value), i, s := ""
DO CASE
CASE t == "A"
   FOR i := 1 TO Len(value)
      s += IIf(i==1,"",",")+Describe(value[i])
   NEXT
   RETURN "["+s+"]"
CASE t == "C"
   RETURN value
CASE t == "L"
   RETURN IIf(value,"T","F")
CASE t == "N"
   RETURN LTrim(Str(value,14))
ENDCASE
RETURN t
