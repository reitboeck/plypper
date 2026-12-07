#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), clip := {0,0,639,479}
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
GRECT(2,2,8,6)
Emit(h,"rect default",Pixels(0,0,11,9)+";"+State())
CLS
GRECT(2,2,8,6,NIL,6,LLG_MODE_SET)
Emit(h,"rect nil",Pixels(0,0,11,9)+";"+State())
CLS
GRECT(2,2,8,6,LLG_FILL,6,LLG_MODE_SET)
Emit(h,"rect filled",Pixels(0,0,11,9)+";"+State())
CLS
GRECT(2,2,8,6,LLG_FRAME,4,LLG_MODE_XOR)
Emit(h,"rect xor",Pixels(0,0,11,9)+";"+State())
GRECT(2,2,8,6,LLG_FRAME)
Emit(h,"rect xor twice",Pixels(0,0,11,9)+";"+State())
GRECT(8,6,2,2,LLG_FRAME,4,LLG_MODE_SET)
Emit(h,"rect reversed",Pixels(0,0,11,9))
CLS
GRECT(2,2,2,7,LLG_FRAME,4,LLG_MODE_XOR)
GRECT(4,2,8,2,LLG_FRAME,4,LLG_MODE_XOR)
GRECT(6,5,6,5,LLG_FRAME,4,LLG_MODE_XOR)
Emit(h,"rect degenerate",Pixels(0,0,11,9))
CLS
GSETCLIP(4,3,12,8)
GRECT(2,2,8,6,LLG_FRAME,4,LLG_MODE_SET)
Emit(h,"rect clip frame",Pixels(0,0,14,10))
GRECT(2,2,8,6,LLG_FILL,6,LLG_MODE_SET)
Emit(h,"rect clip fill",Pixels(0,0,14,10))
GSETCLIP(clip[1],clip[2],clip[3],clip[4])
CLS
GRECT(-3,-2,4,5,LLG_FRAME,4,LLG_MODE_SET)
Emit(h,"rect negative",Pixels(0,0,11,9))
CLS
GRECT(8,3,2,6,LLG_FILL,10,LLG_MODE_SET)
GRECT(3,4,7,5,LLG_FILL,13,LLG_MODE_AND)
GRECT(3,4,7,5,LLG_FILL,1,LLG_MODE_OR)
Emit(h,"rect and or",Pixels(0,1,11,8)+";"+State())
GRECT(2,2,8,6,LLG_FILL,2,LLG_MODE_XOR)
GRECT(2,2,8,6,LLG_FILL)
Emit(h,"rect fill xor restored",Pixels(0,1,11,8)+";"+State())
CLS
GRECT(2,2,8,6,LLG_FRAME,4,LLG_MODE_SET)
GRECT(12,2,12,6,LLG_FRAME,4,LLG_MODE_SET)
GRECT(15,4,15,4,LLG_FILL,10,LLG_MODE_XOR)
Emit(h,"rect degenerate set fill",Pixels(0,0,17,9)+";"+State())
GRECT(636,476,643,482,LLG_FRAME,5,LLG_MODE_SET)
Emit(h,"rect screen edge",Pixels(633,474,7,6))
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
