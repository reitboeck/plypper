PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), saved := ErrorBlock({|err| Break(err)})
SetPos(1,2)
Probe(h,"initial",{|| {MPresent(),MSetCursor(),MLeftDown(),MRightDown(),MaxRow(),MaxCol(),Position()}})
Probe(h,"show",{|| {MSetCursor(.T.),MSetCursor()}})
Probe(h,"hide",{|| {MSetCursor(.F.),MSetCursor()}})
Probe(h,"query with NIL or character",{|| {MSetCursor(NIL),MSetCursor("x")}})
Probe(h,"position",{|| {MSetPos(7,12),Position()}})
Probe(h,"fractional",{|| {MSetPos(2.9,13.8),Position()}})
Probe(h,"negative",{|| {MSetPos(-3,-8),Position()}})
Probe(h,"overflow",{|| {MSetPos(900,900),Position()}})
Probe(h,"row only",{|| {MSetPos(8),Position()}})
Probe(h,"column only",{|| {MSetPos(NIL,9),Position()}})
Probe(h,"non-numeric row",{|| {MSetPos("x",14),Position()}})
Probe(h,"restrict",{|| {MSetBounds(5,8,15,20),Position()}})
Probe(h,"clip top left",{|| {MSetPos(2,3),Position()}})
Probe(h,"clip bottom right",{|| {MSetPos(22,70),Position()}})
Probe(h,"position within bounds",{|| {MSetPos(11,14),Position()}})
Probe(h,"partial bounds",{|| {MSetBounds(NIL,10),MSetPos(0,0),Position()}})
Probe(h,"reset",{|| {MSetBounds(),MSetPos(0,0),Position()}})
Probe(h,"negative bounds",{|| {MSetBounds(-10,-20,4,7),MSetPos(20,50),Position()}})
Probe(h,"inverted bounds",{|| {MSetBounds(20,30,4,7),MSetPos(0,0),Position()}})
Probe(h,"inverted bounds with high position",{|| {MSetPos(23,40),Position()}})
Probe(h,"bounds restored",{|| {MSetBounds(),MSetPos(9,18),Position()}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION Position()
RETURN {MRow(),MCol(),Row(),Col()}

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
