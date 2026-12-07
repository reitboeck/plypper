#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a := {{2,2,8,5},{8,5,2,2},{2,2,5,8},{5,8,2,2},;
    {8,2,2,5},{2,5,8,2},{8,2,5,8},{5,8,8,2},{2,2,8,8},{8,8,2,2},{2,8,8,2},;
    {1,1,6,3},{1,1,6,4},{1,1,5,3},{5,3,1,1},{5,1,1,3},{2,2,8,2},{8,2,2,2},;
    {2,2,2,8},{2,8,2,2},{2,2,2,2},{-3,1,6,5},{5,-3,8,6},{-3,-2,-1,-1}}
LOCAL i, p, clip := {0,0,639,479}
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
Emit(h,"initial",State())
GLINE(1,1,6,1)
Emit(h,"line initial",Pixels(0,0,9,3)+";"+State())
GLINE(1,2,6,2,4,LLG_MODE_SET)
Emit(h,"line explicit",Pixels(0,1,9,3)+";"+State())
GLINE(1,3,6,3)
GLINE(1,4,6,4,NIL,NIL)
Emit(h,"line omitted nil",Pixels(0,3,9,2)+";"+State())
GLINE(1,5,6,5,-1,LLG_MODE_XOR)
GLINE(1,6,6,6)
Emit(h,"line negative color",Pixels(0,5,9,2)+";"+State())

FOR i := 1 TO Len(a)
   p := a[i]
   CLS
   GLINE(p[1],p[2],p[3],p[4],4,LLG_MODE_SET)
   Emit(h,"line "+LTrim(Str(i)),Pixels(0,0,12,10))
NEXT
CLS
GLINE(1,1,16,10,4,LLG_MODE_SET)
Emit(h,"full",Pixels(0,0,18,12))
CLS
GSETCLIP(4,2,12,7)
GLINE(1,1,16,10,4,LLG_MODE_SET)
Emit(h,"clip forward",Pixels(0,0,18,12))
GSETCLIP(clip[1],clip[2],clip[3],clip[4])
CLS
GSETCLIP(4,2,12,7)
GLINE(16,10,1,1,4,LLG_MODE_SET)
Emit(h,"clip reverse",Pixels(0,0,18,12))
GSETCLIP(clip[1],clip[2],clip[3],clip[4])

CLS
GLINE(1,1,8,4,4,LLG_MODE_XOR)
Emit(h,"xor slope",Pixels(0,0,10,7))
GLINE(1,1,8,4)
Emit(h,"xor slope repeated",Pixels(0,0,10,7))
GLINE(8,4,1,1)
Emit(h,"xor reverse",Pixels(0,0,10,7))
GLINE(7,6,2,6)
Emit(h,"xor horizontal",Pixels(0,5,10,3))
GSETCLIP(4,2,12,7)
GLINE(16,10,1,1,2,LLG_MODE_OR)
Emit(h,"clip or",Pixels(0,0,18,12)+";"+State())
GSETCLIP(clip[1],clip[2],clip[3],clip[4])
GLINE(636,476,643,481,5,LLG_MODE_SET)
Emit(h,"physical edge",Pixels(634,474,6,6))
GLINE(1,15,4,15,44,LLG_MODE_SET)
GLINE(1,16,4,16,-2,LLG_MODE_SET)
Emit(h,"color values",Pixels(0,15,6,2)+";"+State())
SET VIDEOMODE TO 3
Emit(h,"text state",State())
SET VIDEOMODE TO 18
Emit(h,"new vga state",State())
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
