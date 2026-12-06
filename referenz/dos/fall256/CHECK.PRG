PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cName := "ABC", nCount := 0, lResult
LOCAL b, saved := ErrorBlock({|err| Break(err)})
Probe(h,"initial format",{|| {ValType(ReadFormat()),ValType(ReadFormat(123)),ReadFormat(),ValType(ReadFormat(NIL)),ValType(ReadFormat())}})
SET FORMAT TO DrawFormat
Probe(h,"set command",{|| {ValType(ReadFormat()),Eval(ReadFormat())}})
CLOSE FORMAT
Probe(h,"close format",{|| ValType(ReadFormat())})
b := {|| nCount += 1 }
Probe(h,"install block",{|| {ValType(ReadFormat(b)),ValType(ReadFormat()),nCount}})
@ 2,5 GET cName WHEN InFormat(h,"when") VALID InFormat(h,"valid")
SET CONFIRM ON
KEYBOARD "z"+Chr(13)
READ SAVE
Probe(h,"after read",{|| {nCount,ValType(ReadFormat()),ReadUpdated(),Updated(),cName,Len(GetList)}})
KEYBOARD Chr(13)
lResult := ReadModal(GetList)
Probe(h,"after direct read",{|| {lResult,nCount,ValType(ReadFormat()),ReadUpdated(),cName,Len(GetList)}})
ReadUpdated(.T.)
lResult := ReadModal({})
Probe(h,"empty modal",{|| {lResult,nCount,ValType(ReadFormat()),ReadUpdated()}})
Probe(h,"remove block",{|| {ValType(ReadFormat(NIL)),ValType(ReadFormat()),nCount}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION InFormat(h,cLabel)
Probe(h,cLabel,{|| {ValType(ReadFormat()),ReadUpdated()}})
RETURN .T.

FUNCTION DrawFormat()
RETURN "command"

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
