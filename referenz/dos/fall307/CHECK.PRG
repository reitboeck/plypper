#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT")
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
Emit(h,"initial",State())
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_SET)
Emit(h,"default fill",Pixels(0,0,13,12)+";"+State())
CLS
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_SET,LLG_FRAME)
Emit(h,"frame",Pixels(0,0,13,12)+";"+State())
CLS
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_SET,NIL)
Emit(h,"nil style",Pixels(0,0,13,12)+";"+State())
CLS
GFRAME(2,2,10,9,3,7,5,0,3,0,1,LLG_MODE_SET,LLG_FRAME)
Emit(h,"vertical edges",Pixels(0,0,13,12))
CLS
GFRAME(2,2,10,9,3,7,5,2,0,2,0,LLG_MODE_SET,LLG_FRAME)
Emit(h,"horizontal edges",Pixels(0,0,13,12))
CLS
GFRAME(2,2,10,9,3,7,5,1,2,3,4,LLG_MODE_SET)
Emit(h,"mixed widths",Pixels(0,0,13,12))
CLS
GFRAME(10,9,2,2,3,7,5,2,3,2,1,LLG_MODE_SET)
Emit(h,"reversed",Pixels(0,0,13,12))
CLS
GFRAME(2,2,6,6,3,7,5,4,3,4,3,LLG_MODE_SET)
Emit(h,"overlap",Pixels(0,0,11,10))
CLS
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_XOR)
Emit(h,"xor",Pixels(0,0,13,12)+";"+State())
GFRAME(2,2,10,9,3,7,5,2,3,2,1)
Emit(h,"xor repeat",Pixels(0,0,13,12)+";"+State())
GSETCLIP(4,3,8,7)
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_SET)
Emit(h,"clip",Pixels(0,0,13,12))
GSETCLIP(0,0,639,479)
CLS
GFRAME(-2,-2,7,7,3,7,5,2,2,2,2,LLG_MODE_SET)
Emit(h,"negative",Pixels(0,0,10,10))
CLS
GFRAME(2,2,10,9,NIL,NIL,NIL,2,2,2,2,LLG_MODE_SET)
Emit(h,"nil colors",Pixels(0,0,13,12)+";"+State())
CLS
GFRAME(2,2,10,9,3,7,5)
Emit(h,"omitted widths",Pixels(0,0,13,12)+";"+State())
CLS
GRECT(0,0,12,11,LLG_FILL,9,LLG_MODE_SET)
GFRAME(2,2,10,9,3,7,5,2,3,2,1,LLG_MODE_AND,LLG_FRAME)
GFRAME(2,2,10,9,1,2,4,2,3,2,1,LLG_MODE_OR,LLG_FRAME)
Emit(h,"and or on background",Pixels(0,0,13,12)+";"+State())
CLS
GFRAME(2,2,10,9,{0,0,255},{255,255,255},{255,0,0},2,3,2,1,LLG_MODE_SET)
Emit(h,"rgb colors",Pixels(0,0,13,12)+";"+State())
SET VIDEOMODE TO 3
GFRAME(2,2,10,9,6,4,2,1,1,1,1,LLG_MODE_OR)
Emit(h,"text state",State())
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
