#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a, clip
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/G")
CLS
Emit(h,"default clip",Values(GSetClip()))
Emit(h,"initial mode",Values(TailMode()))
GPutPixel(1,1,4)
Emit(h,"initial draw",Pixels(0,1,3,1))
GPutPixel(3,3,14,LLG_MODE_SET)
GPutPixel(3,3,6,LLG_MODE_XOR)
GPutPixel(4,4,4)
Emit(h,"xor",Pixels(3,3,2,2))
Emit(h,"xor mode",Values(TailMode()))
GPutPixel(3,3,3,LLG_MODE_AND)
GPutPixel(3,3,5,LLG_MODE_OR)
GPutPixel(4,3,44,LLG_MODE_SET)
GPutPixel(5,3,-1,LLG_MODE_SET)
GPutPixel(6,3,-2,LLG_MODE_SET)
GPutPixel(7,3,NIL,LLG_MODE_SET)
GPutPixel(-6,-4,4,LLG_MODE_SET)
Emit(h,"and or and color conversion",Pixels(3,3,5,2))
a := GBmpLoad("RAW4.BMP")
clip := GSetClip(33,31,37,35)
Emit(h,"clip before drawing",Values(clip))
GBmpDisp(a,30,29)
Emit(h,"bitmap clipping",Pixels(29,28,12,9))
GPutPixel(32,32,8,LLG_MODE_SET)
GPutPixel(33,32,8,LLG_MODE_SET)
GPutPixel(37,34,9,LLG_MODE_SET)
GPutPixel(38,34,9,LLG_MODE_SET)
Emit(h,"pixel clipping",Pixels(31,32,9,3))
GSetClip(4,2,12,8)
@ 0,0 SAY Replicate(Chr(219),3) COLOR "R/N"
Emit(h,"whole glyphs in clip",Pixels(0,1,25,2))
SetColor("W/B")
CLS
Emit(h,"clear clip by pixel",Pixels(0,1,25,3))
Emit(h,"old clip",Values(GSetClip(20,21,2,3)))
Emit(h,"reversed clip",Values(GSetClip()))
Emit(h,"mixed arguments",Values(GSetClip(0,0,"bad",15)))
Emit(h,"reversed unchanged",Values(GSetClip()))
GSetClip(-5,-6,644,487)
Emit(h,"unclamped clip",Values(GSetClip()))
GPutPixel(9,9,2,LLG_MODE_XOR)
SET VIDEOMODE TO 18
Emit(h,"same mode",Values(GSetClip()))
SET VIDEOMODE TO 3
Emit(h,"text mode",Values(GSetClip()))
SET VIDEOMODE TO 18
Emit(h,"new vga mode",Values(GSetClip()))
Emit(h,"retained draw mode",Values(TailMode()))
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION TailMode()
LOCAL a := GMode()
RETURN {a[LLG_MODE_LST_COLOR],a[LLG_MODE_LST_MODE]}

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

STATIC FUNCTION Values(a)
LOCAL c := "", i
FOR i := 1 TO Len(a)
   IF i > 1
      c += ","
   ENDIF
   c += LTrim(Str(a[i]))
NEXT
RETURN c

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel+"|"+cValue+Chr(13)+Chr(10))
RETURN
