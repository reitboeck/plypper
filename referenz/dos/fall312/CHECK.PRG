#include "LLIBG.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), i, a
Emit(h,"initial",GSETEXCL())
Emit(h,"text mode insert",GSETEXCL(1,1,1,1))
Emit(h,"count in text",GSETEXCL())
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
Emit(h,"vga count",GSETEXCL())
Emit(h,"before",GSETCLIP())
Emit(h,"add1",GSETEXCL(2,3,5,7,LLM_COOR_GRAPH))
Emit(h,"add2",GSETEXCL(3,5,8,9,LLM_COOR_GRAPH))
Emit(h,"count",GSETEXCL())
Emit(h,"get 1",GSETEXCL(1))
Emit(h,"get 2",GSETEXCL(2))
Emit(h,"get 3",GSETEXCL(3))
Emit(h,"get 4",GSETEXCL(4))
GRECT(0,0,12,10,LLG_FILL,3,LLG_MODE_SET)
GPUTPIXEL(5,4,12,LLG_MODE_SET)
GLINE(0,0,12,10,6,LLG_MODE_SET)
Emit(h,"overlap",Pixels(0,0,14,12))
GPUTPIXEL(5,4,12,LLG_MODE_SET)
Emit(h,"pixel in exclusion",GGETPIXEL(5,4))
Emit(h,"get clip",GSETCLIP())
Emit(h,"count after query clip",GSETEXCL())
Emit(h,"kill all",GSETEXCL(LLG_EXCL_KILL_ALL))
Emit(h,"after kill",GSETEXCL())
CLS
Emit(h,"set clip",GSETCLIP(1,1,9,9))
Emit(h,"add after clip",GSETEXCL(4,4,6,6,LLM_COOR_GRAPH))
GRECT(0,0,11,11,LLG_FILL,4,LLG_MODE_SET)
Emit(h,"clip then exclusion",Pixels(0,0,13,13))
Emit(h,"new clip",GSETCLIP(0,0,639,479))
Emit(h,"count after set clip",GSETEXCL())
CLS
Emit(h,"add text cells",GSETEXCL(0,1,0,1))
Emit(h,"get text cells",GSETEXCL(1))
@ 0,0 SAY Replicate(Chr(219),3)
Emit(h,"text exclusion",Pixels(0,0,24,2))
GSETEXCL(LLG_EXCL_KILL_ALL)
CLS
GSETEXCL(2,3,5,7,LLM_COOR_GRAPH)
GWRITEAT(0,0,Replicate(Chr(219),2),5,LLG_MODE_SET)
Emit(h,"graphics text exclusion",Pixels(0,0,17,17))
Emit(h,"reversed",GSETEXCL(9,11,5,7,LLM_COOR_GRAPH))
Emit(h,"reversed get",GSETEXCL(2))
Emit(h,"clear by zero",GSETEXCL(0))
Emit(h,"count after zero",GSETEXCL())
Emit(h,"query after zero",GSETEXCL(1))
GSETEXCL(0,0,1,1,LLM_COOR_GRAPH)
Emit(h,"clear by negative",GSETEXCL(-2))
Emit(h,"count after negative",GSETEXCL())
CLS
GRECT(0,0,10,10,LLG_FILL,3,LLG_MODE_SET)
GSETEXCL(0,0,5,5,LLM_COOR_GRAPH)
CLS
Emit(h,"clear with exclusion",Pixels(0,0,12,12))
GSETEXCL(0)
CLS
GRECT(0,0,23,15,LLG_FILL,5,LLG_MODE_SET)
a := SaveScreen(0,0,0,2)
CLS
GSETEXCL(2,3,5,7,LLM_COOR_GRAPH)
RestScreen(0,0,0,2,a)
Emit(h,"restore exclusion",Pixels(0,0,24,8))
GSETEXCL(0)
CLS
GSETEXCL(2,3,5,7,LLM_COOR_GRAPH)
@ 0,0 SAY Replicate(Chr(219),3)
Emit(h,"terminal partial",Pixels(0,0,24,8))
GSETEXCL(0)
CLS
GSETEXCL(2,3,5,7,LLM_COOR_GRAPH)
GBMPDISP(GBMPLOAD("OFF.BMP"),0,0)
Emit(h,"bitmap exclusion",Pixels(0,0,10,10))
SET VIDEOMODE TO 3
Emit(h,"after text switch",GSETEXCL())
SET VIDEOMODE TO 18
Emit(h,"after vga switch",GSETEXCL())
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Pixels(x,y,w,ht)
LOCAL dx, dy, c := ""
FOR dy := 0 TO ht-1
   IF dy > 0
      c += "/"
   ENDIF
   FOR dx := 0 TO w-1
      c += SubStr("0123456789ABCDEF",GGetPixel(x+dx,y+dy)+1,1)
   NEXT
NEXT
RETURN c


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
