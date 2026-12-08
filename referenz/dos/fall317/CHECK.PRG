PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), nKey
Emit(h,"negative wait",Inkey(-1),LastKey())
DO WHILE (nKey := NextKey()) == 0
ENDDO
Emit(h,"physical peek",nKey,LastKey())
Emit(h,"physical mouse mask",Inkey(0.30,1),LastKey())
Emit(h,"nil waits",Inkey(NIL),LastKey())
Emit(h,"character waits",Inkey("ignored"),LastKey())
Emit(h,"timed key",Inkey(3),LastKey())
Emit(h,"empty",Inkey(),LastKey())
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Emit(out,label,nKey,nLast)
FWrite(out,label+"|"+LTrim(Str(nKey))+"|"+LTrim(Str(nLast))+Chr(13)+Chr(10))
RETURN
