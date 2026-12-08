#include "SET.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), nStart, nKey, nRead, n
KEYBOARD "A"
Emit(h,"buffered",Inkey(0.30),LastKey(),NextKey())

nStart := Seconds()
nKey := Inkey(0.30)
Emit(h,"positive empty",nKey,LastKey(),Elapsed(nStart) >= 0.10)

KEYBOARD "B"
Emit(h,"zero mask with timeout",Inkey(0.30,0),LastKey(),NextKey())

KEYBOARD "C"
Emit(h,"masked poll",Inkey(,0),LastKey(),NextKey())
Emit(h,"empty after masked poll",Inkey(),LastKey(),NextKey())

SET EVENTMASK TO 0
KEYBOARD "J"
Emit(h,"configured zero mask",Inkey(),LastKey(),NextKey())
KEYBOARD "K"
Emit(h,"configured zero override",Inkey(,128),LastKey(),NextKey())
SET EVENTMASK TO 128
KEYBOARD "L"
Emit(h,"mouse-only mask",Inkey(0.30,1),LastKey(),NextKey())
KEYBOARD "M"
Emit(h,"unknown mask",Inkey(,64),LastKey(),NextKey())
KEYBOARD "N"
SET EVENTMASK TO 1
Emit(h,"configured mouse mask",Inkey(),LastKey(),NextKey())
SET EVENTMASK TO 128
KEYBOARD "D"
Emit(h,"explicit nil",Inkey(NIL),LastKey(),NextKey())
KEYBOARD "E"
Emit(h,"nonnumeric timeout",Inkey("ignored"),LastKey(),NextKey())
KEYBOARD "F"
Emit(h,"nonnumeric mask",Inkey(,"ignored"),LastKey(),NextKey())
Emit(h,"omitted delay with mask",Inkey(,128),LastKey(),NextKey())
Emit(h,"nil delay with mask",Inkey(NIL,128),LastKey(),NextKey())
Emit(h,"character delay with mask",Inkey("ignored",128),LastKey(),NextKey())

SET TYPEAHEAD TO 50
KEYBOARD Replicate("G",48)+"12345"
nRead := 0
FOR n := 1 TO 55
   nKey := Inkey()
   IF nKey != 0
      nRead++
   ENDIF
NEXT
Emit(h,"keyboard beyond typeahead",nRead,LastKey(),NextKey())

KEYBOARD "H"
Emit(h,"negative buffer size",Set(_SET_TYPEAHEAD,-1),NextKey(),LastKey())
Emit(h,"unsigned buffer size",Set(_SET_TYPEAHEAD),Inkey(),LastKey())
KEYBOARD "I"
Emit(h,"same buffer size",Set(_SET_TYPEAHEAD,50),NextKey(),LastKey())
Emit(h,"above 4096",Set(_SET_TYPEAHEAD,4097),Set(_SET_TYPEAHEAD),NextKey())
Emit(h,"unsigned wrap",Set(_SET_TYPEAHEAD,65536),Set(_SET_TYPEAHEAD),NextKey())
Emit(h,"minimum nonzero",Set(_SET_TYPEAHEAD,1),Set(_SET_TYPEAHEAD),NextKey())
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Elapsed(start)
LOCAL elapsed := Seconds()-start
RETURN IIf(elapsed < 0,elapsed+86400,elapsed)

STATIC PROCEDURE Emit(out,label,first,second,third)
LOCAL suffix := IIf(ValType(third) == "L",IIf(third == .T.,"T","F"),LTrim(Str(third)))
FWrite(out,label+"|"+LTrim(Str(first))+"|"+LTrim(Str(second))+"|"+suffix+Chr(13)+Chr(10))
RETURN
