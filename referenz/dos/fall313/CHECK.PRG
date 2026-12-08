#include "LLIBG.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a, b
Emit(h,"missing",GFNTLOAD("MISSING.FND"))
Emit(h,"text get",GFNTSET())
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
Emit(h,"initial",GFNTSET())
Emit(h,"clip old",GFNTSET(NIL,2,10))
Emit(h,"clip new",GFNTSET())
Emit(h,"rom old",GFNTSET(LLG_FNT_ROM))
Emit(h,"rom new",GFNTSET())
a := GFNTLOAD("CHECK.FND")
b := GFNTLOAD("CHECK.FNT")
FontInfo(h,"fnd",a)
FontInfo(h,"fnt",b)
IF ValType(a) == "A"
   Emit(h,"fnd activate",GFNTSET(a))
   Emit(h,"fnd clip old",GFNTSET(NIL,2,10))
   @ 0,0 SAY "AAA"
   Emit(h,"fnd terminal",Pixels(0,0,25,17))
   GSETCLIP(0,0,639,479)
   CLS
   Emit(h,"fnd graphics width",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,a))
   Emit(h,"fnd graphics",Pixels(0,0,27,18))
   SET VIDEOMODE TO 3
   Emit(h,"fnd clip in text mode",GFNTSET())
   SET VIDEOMODE TO 18
   Emit(h,"fnd clip on return",GFNTSET())
   CLS
   Emit(h,"fnd still available",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,a))
   Emit(h,"fnd rows on return",Pixels(0,0,27,18))
   Emit(h,"fnd erase",GFNTERASE(a))
   Emit(h,"fnd after erase",GFNTSET())
ENDIF
IF ValType(b) == "A"
   CLS
   Emit(h,"fnt activate",GFNTSET(b))
   Emit(h,"fnt width",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,b))
   Emit(h,"fnt graphics",Pixels(0,0,27,18))
   Emit(h,"fnt measure",GWRITEAT(1,1,"ABA",4,LLG_MODE_NIL,b))
   CLS
   Emit(h,"bold width",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,b,LLG_FNT_DISPLAY_BOLD))
   Emit(h,"bold",Pixels(0,0,23,10))
   CLS
   Emit(h,"italic width",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,b,LLG_FNT_DISPLAY_ITALIC))
   Emit(h,"italic",Pixels(0,0,23,10))
   CLS
   Emit(h,"underline width",GWRITEAT(1,1,"ABA",4,LLG_MODE_SET,b,LLG_FNT_DISPLAY_UNDERLINE))
   Emit(h,"underline",Pixels(0,0,23,10))
   Emit(h,"fallback width",GWRITEAT(1,1,"CAB",4,LLG_MODE_NIL,b))
   Emit(h,"fnt erase",GFNTERASE(b))
ENDIF
b := GFNTLOAD("CHECK3.FNT")
FontInfo(h,"fnt3",b)
Emit(h,"fnt3 width",GWRITEAT(1,1,"ABA",4,LLG_MODE_NIL,b))
GFNTERASE(b)
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE FontInfo(h,c,a)
LOCAL i
Emit(h,c+" type",ValType(a))
IF ValType(a) == "A"
   Emit(h,c+" length",Len(a))
   FOR i:=1 TO Min(Len(a),10)
      Emit(h,c+" item "+LTrim(Str(i)),a[i])
   NEXT
ENDIF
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
