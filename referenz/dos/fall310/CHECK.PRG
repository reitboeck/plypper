#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), n
n := GWRITEAT(3,2,"A",4,LLG_MODE_SET)
Emit(h,"text mode",LTrim(Str(n))+";"+State())
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
n := GWRITEAT(3,2,"I"+Chr(219)+" ",4,LLG_MODE_SET)
Emit(h,"set",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,29,20))
n := GWRITEAT(3,2,"ab",8,LLG_MODE_NIL)
Emit(h,"measure",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,29,20))
CLS
n := GWRITEAT(3,2,Chr(219))
Emit(h,"after measure",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,15,20))
CLS
n := GWRITEAT(3,2,Chr(219),9,NIL)
Emit(h,"nil mode",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,15,20))
CLS
GRECT(0,0,31,20,LLG_FILL,3,LLG_MODE_SET)
n := GWRITEAT(3,2,"I"+Chr(219),4,LLG_MODE_OR)
Emit(h,"or",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,22,20))
n := GWRITEAT(3,2,"I"+Chr(219),5,LLG_MODE_AND)
Emit(h,"and",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,22,20))
n := GWRITEAT(3,2,"I"+Chr(219),12,LLG_MODE_XOR)
Emit(h,"xor",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,22,20))
n := GWRITEAT(3,2,"I"+Chr(219))
Emit(h,"xor again",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,22,20))
CLS
GSETCLIP(7,2,22,17)
n := GWRITEAT(3,2,Replicate(Chr(219),3),5,LLG_MODE_SET)
Emit(h,"horizontal clip",LTrim(Str(n))+";"+Pixels(0,0,29,20))
GSETCLIP(0,0,639,479)
CLS
GSETCLIP(2,3,25,16)
n := GWRITEAT(3,2,Replicate(Chr(219),2),5,LLG_MODE_SET)
Emit(h,"vertical clip",LTrim(Str(n))+";"+Pixels(0,0,25,20))
GSETCLIP(0,0,639,479)
CLS
n := GWRITEAT(634,464,Replicate(Chr(219),2),5,LLG_MODE_SET)
Emit(h,"edge",LTrim(Str(n))+";"+Pixels(630,463,10,17))
CLS
n := GWRITEAT(3,2,Chr(219)+Chr(0)+Chr(219),5,LLG_MODE_SET)
Emit(h,"nul",LTrim(Str(n))+";"+Pixels(0,0,29,20))
CLS
n := GWRITEAT(3,2,Chr(219),NIL,LLG_MODE_SET)
Emit(h,"nil color",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,15,20))
CLS
n := GWRITEAT(3,2,Chr(219),{255,0,0},LLG_MODE_SET,LLG_FNT_ROM)
Emit(h,"rgb rom",LTrim(Str(n))+";"+State()+";"+Pixels(0,0,15,20))
n := GWRITEAT(3,2,"")
Emit(h,"empty",LTrim(Str(n))+";"+State())
CLS
n := GWRITEAT(3,2,"A",4,LLG_MODE_SET)
Emit(h,"font shape",LTrim(Str(n))+";"+Pixels(0,0,15,20))
n := GWRITEAT(3,2,4,7,LLG_MODE_OR)
Emit(h,"non-string",ValType(n)+";"+State())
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
