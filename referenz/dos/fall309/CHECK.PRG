#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT")
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
GELLIPSE(12,10,7,5)
Emit(h,"initial",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FRAME,4,LLG_MODE_SET)
Emit(h,"frame",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_SET)
Emit(h,"fill",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_SET,6)
Emit(h,"fill outline",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,7,5,0,90,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"arc 0 90",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,45,135,LLG_FILL,4,LLG_MODE_SET,6)
Emit(h,"sector 45 135",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,270,45,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"wrap",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,-45,45,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"negative angle",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,45,45,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"equal angles",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_SET,6,3)
Emit(h,"3d whole",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,10,235,LLG_FILL,4,LLG_MODE_SET,6,3)
Emit(h,"3d sector",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_XOR,6)
Emit(h,"xor",Pixels(0,0,25,22)+";"+State())
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_XOR,6)
Emit(h,"xor repeated",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,5,0,0,360,LLG_FRAME,4,LLG_MODE_SET,6)
GELLIPSE(12,10,0,5,0,360,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"radii zero",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,-7,5,0,360,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"negative radius",Pixels(0,0,25,22))
CLS
GSETCLIP(9,8,15,12)
GELLIPSE(12,10,7,5,0,360,LLG_FILL,4,LLG_MODE_SET,6)
Emit(h,"clip",Pixels(0,0,25,22))
GSETCLIP(0,0,639,479)
CLS
GELLIPSE(12,9,6,8,175,20,LLG_FRAME,4,LLG_MODE_SET,6)
Emit(h,"wide wrap lower join",Pixels(0,0,25,22))
CLS
GELLIPSE(12,9,7,4,300,230,LLG_FILL,4,LLG_MODE_SET,6,2)
Emit(h,"wide wrap upper join",Pixels(0,0,25,22))
CLS
GELLIPSE(12,10,7,5,90,180,LLG_FRAME,4,LLG_MODE_SET,6,2)
Emit(h,"upper arc with depth",Pixels(0,0,25,22))
CLS
GLINE(0,1,1,1,8,LLG_MODE_OR)
GELLIPSE(12,10,4,4,0,360,NIL,5)
Emit(h,"nil style and omitted mode",Pixels(0,0,25,22)+";"+State())
CLS
GRECT(0,0,24,21,LLG_FILL,8,LLG_MODE_SET)
GELLIPSE(12,10,4,4,0,360,LLG_FRAME,{255,0,0},LLG_MODE_OR)
Emit(h,"rgb or",Pixels(0,0,25,22)+";"+State())
CLS
GELLIPSE(12,10,7,5,0,360,LLG_FILL,NIL,LLG_MODE_SET)
Emit(h,"nil color",Pixels(0,0,25,22)+";"+State())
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
