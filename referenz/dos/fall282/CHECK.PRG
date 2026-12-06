PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), nOriginal := MDblClk(), cState, cOther
LOCAL saved := ErrorBlock({|err| Break(err)})
Probe(h,"double click defaults",{|| {nOriginal,MDblClk(NIL),MDblClk("slow")}})
Probe(h,"double click change",{|| {MDblClk(275),MDblClk(),MDblClk(0),MDblClk(),MDblClk(148.75),MDblClk()}})
Probe(h,"double click range",{|| {MDblClk(-1),MDblClk(),MDblClk(100000),MDblClk(),MDblClk(65535),MDblClk(),MDblClk(32768),MDblClk(),MDblClk(148)}})
Probe(h,"double click thresholds",{|| {MDblClk(500),MDblClk(999),MDblClk(1000),MDblClk(1001),MDblClk(2000),MDblClk(5000),MDblClk(10000),MDblClk(148)}})
Probe(h,"double click upper limit",{|| {MDblClk(20000),MDblClk(30000),MDblClk(32766),MDblClk(32767),MDblClk(32768),MDblClk(148)}})
MSetBounds()
MSetBounds(2,7,18,53)
MSetPos(11,37)
MSetCursor(.T.)
cState := MSaveState()
Probe(h,"snapshot",{|| {ValType(cState),Len(cState)>0}})
MSetBounds(4,5,12,29)
MSetPos(9,13)
MDblClk(250)
MSetCursor(.F.)
cOther := MSaveState()
Probe(h,"second snapshot",{|| {ValType(cOther),Len(cOther)==Len(cState),cOther!=cState}})
Probe(h,"restore first",{|| {MRestState(cState),MRow(),MCol(),MSetCursor(),MDblClk()}})
MSetPos(0,0)
Probe(h,"restored upper bounds",{|| {MRow(),MCol()}})
MSetPos(24,79)
Probe(h,"restored lower bounds",{|| {MRow(),MCol()}})
Probe(h,"restore second",{|| {MRestState(cOther),MRow(),MCol(),MSetCursor()}})
MSetBounds(3,8)
MSetPos(24,79)
Probe(h,"omitted lower bounds",{|| {MRow(),MCol()}})
MSetPos(0,0)
Probe(h,"optional upper bounds",{|| {MRow(),MCol()}})
MSetBounds(NIL,NIL,17,43)
MSetPos(24,79)
Probe(h,"omitted upper bounds",{|| {MRow(),MCol()}})
MSetPos(0,0)
Probe(h,"optional lower bounds",{|| {MRow(),MCol()}})
MDblClk(nOriginal)
MSetCursor(.F.)
MSetBounds()
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Probe(h,cLabel,bTest)
LOCAL xValue, oError
BEGIN SEQUENCE
   xValue := Eval(bTest)
   Emit(h,cLabel,Describe(xValue))
RECOVER USING oError
   Emit(h,cLabel,"ERROR/"+oError:Subsystem+"/"+LTrim(Str(oError:SubCode))+"/"+oError:Operation+"/"+LTrim(Str(oError:GenCode)))
END SEQUENCE
RETURN

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel+"|"+cValue+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Describe(xValue)
LOCAL cType := ValType(xValue), cText := "", n
DO CASE
CASE cType == "C"
   cText := xValue
CASE cType == "N"
   cText := LTrim(Str(xValue))
CASE cType == "L"
   cText := IIf(xValue,"T","F")
CASE cType == "A"
   FOR n := 1 TO Len(xValue)
      cText += "{"+Describe(xValue[n])+"}"
   NEXT
ENDCASE
RETURN cType+"/"+cText
