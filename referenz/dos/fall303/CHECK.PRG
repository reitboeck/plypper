#include "LLIBG.CH"

PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a := GBmpLoad("on.bmp"), icon, b, fallback
Emit(h,"bmp in text mode",Size(a))
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/B")
CLS
Emit(h,"draw array",ValType(GBmpDisp(a,13,16)))
Emit(h,"array",Pixels(11,14,12,12))
Emit(h,"draw filename",ValType(GBmpDisp("OFF.BMP",25,16)))
Emit(h,"filename area",Pixels(25,16,8,2))
b := GBmpLoad(".\OFF.BMP")
Emit(h,"explicit path",Size(b))
GBmpDisp(b,30,30,14)
Emit(h,"numeric color argument",Pixels(30,30,8,8))
GBmpDisp(b,49.9,41.9)
Emit(h,"fractional coordinates",Pixels(48,40,11,10))
icon := GBmpLoad("ICON.ICO")
Emit(h,"icon size",Size(icon))
GBmpDisp(icon,80,40)
Emit(h,"icon transparency",Pixels(80,40,16,16))
fallback := GBmpLoad()
Emit(h,"without filename",Size(fallback))
GBmpDisp(fallback,100,40)
Emit(h,"default bitmap border",Pixels(100,40,16,2))
GBmpDisp(a,-4,-1)
Emit(h,"negative coordinates",Pixels(0,0,13,10))
GBmpDisp(a,637,477)
Emit(h,"screen edge",Pixels(635,474,5,6))
Emit(h,"bml entry",Size(GBmpLoad("lib.bmu")))
Emit(h,"missing bitmap",ValType(GBmpLoad("MISSING.BMP")))
SET VIDEOMODE TO 3
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Size(a)
IF ValType(a) == "A"
   RETURN "A/"+LTrim(Str(a[LLG_BMP_X]))+"/"+LTrim(Str(a[LLG_BMP_Y]))
ENDIF
RETURN ValType(a)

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
