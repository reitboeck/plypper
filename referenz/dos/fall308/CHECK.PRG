#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a := {{2,2},{10,4},{4,10}}, b := {{10,4},{2,2},{4,10}}
LOCAL c := {{2,2},{10,2},{6,5},{10,9},{2,9}}, d := {{2,2},{10,9},{10,2},{2,9}}
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
GPOLYGON(a,LLG_FRAME,4,6,LLG_MODE_SET)
Emit(h,"triangle frame",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON(a,LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"triangle fill",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON(b,LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"reversed fill",Pixels(0,0,13,13))
CLS
GPOLYGON(c,LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"concave",Pixels(0,0,13,13))
CLS
GPOLYGON(d,LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"crossing",Pixels(0,0,13,13))
CLS
GPOLYGON(a,LLG_FILL,4,6,LLG_MODE_XOR)
Emit(h,"xor",Pixels(0,0,13,13)+";"+State())
GPOLYGON(a,LLG_FILL,4,6)
Emit(h,"xor repeat",Pixels(0,0,13,13)+";"+State())
CLS
GSETCLIP(4,3,8,7)
GPOLYGON(a,LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"clip",Pixels(0,0,13,13))
GSETCLIP(0,0,639,479)
CLS
GPOLYGON({{-3,2},{4,-2},{7,8}},LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"physical clip",Pixels(0,0,13,13))
CLS
GPOLYGON(a)
Emit(h,"optional",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON(a,LLG_FILL,NIL,NIL,NIL)
Emit(h,"explicit nil",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON({{2,2}},LLG_FRAME,4,6,LLG_MODE_SET)
GPOLYGON({{2,4},{10,8}},LLG_FRAME,4,6,LLG_MODE_SET)
Emit(h,"short",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON(a,LLG_FILL,LLG_MODE_SET,4,6)
Emit(h,"manual argument order",Pixels(0,0,13,13)+";"+State())
GPOLYGON(a,LLG_FILL,-1,6,LLG_MODE_SET)
Emit(h,"fill only",Pixels(0,0,13,13))
CLS
GPOLYGON(a,NIL,4,6,LLG_MODE_SET)
Emit(h,"nil style",Pixels(0,0,13,13))
CLS
GPOLYGON({{2,2},{6,2},{10,2},{10,8},{2,8},{2,2}},LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"flat repeated vertices",Pixels(0,0,13,13))
CLS
GPOLYGON({{2,2},{10,8},{"bad",6}},LLG_FILL,4,6,LLG_MODE_SET)
Emit(h,"invalid coordinate",Pixels(0,0,13,13))
CLS
GPOLYGON(a,LLG_FILL,{255,0,0},{0,255,0},LLG_MODE_SET)
Emit(h,"rgb array",Pixels(0,0,13,13))
CLS
GLINE(0,0,0,2,7,LLG_MODE_XOR)
GPOLYGON(a,LLG_FILL,4,6)
Emit(h,"reuse global mode",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON(a,LLG_FILL,4,6,NIL)
Emit(h,"nil mode",Pixels(0,0,13,13)+";"+State())
CLS
GPOLYGON({{9, 2}, {11, 8}, {9, 5}, {-3, 9}, {1, 16}, {8, 2}, {16, 0}},LLG_FILL,-1,6,LLG_MODE_SET)
Emit(h,"single precision slope",Pixels(0,0,21,18))
CLS
GPOLYGON({{0, 3}, {3, 2}, {2, 2}, {13, 13}, {6, -1}, {-3, 10}, {-3, 2}, {14, -1}},LLG_FILL,-1,6,LLG_MODE_SET)
Emit(h,"crossing edge pairs",Pixels(0,0,21,18))
CLS
GPOLYGON({{0, 7}, {11, 0}, {-2, 11}, {4, 4}, {-3, 2}, {-3, 9}, {-1, 11}},LLG_FILL,-1,6,LLG_MODE_SET)
Emit(h,"left pixel boundary",Pixels(0,0,21,18))
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION State()
LOCAL a := GMode()
RETURN LTrim(Str(a[LLG_MODE_LST_COLOR]))+","+LTrim(Str(a[LLG_MODE_LST_MODE]))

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

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel+"|"+cValue+Chr(13)+Chr(10))
RETURN
