#include "FILEIO.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), saved := ErrorBlock({|err| Break(err)})
Probe(h,"default console",{|| {FSetDevMode(0),FSetDevMode(),FSetDevMode(0,NIL),FError()}})
Probe(h,"switch to raw",{|| {FSetDevMode(0,FD_RAW),FSetDevMode(0),FSetDevMode(65536),FSetDevMode("console")}})
Probe(h,"switch to cooked",{|| {FSetDevMode(0,FD_COOKED),FSetDevMod(0),FError()}})
Probe(h,"numeric modes",{|| {FSetDevMode(0,65537),FSetDevMode(0),FSetDevMode(0,2.9),FSetDevMode(0)}})
Probe(h,"explicit nonnumeric modes",{|| {FSetDevMode(0,FD_BINARY),FSetDevMode(0,.T.),FSetDevMode(0),FSetDevMode(0,FD_BINARY),FSetDevMode(0,NIL),FSetDevMode(0)}})
Probe(h,"unused mode numbers",{|| {FSetDevMode(0,FD_BINARY),FSetDevMode(0,0),FSetDevMode(0),FSetDevMode(0,FD_BINARY),FSetDevMode(0,3),FSetDevMode(0)}})
FClose(-1)
Probe(h,"console query preserves ferror",{|| {FError(),FSetDevMode(0),FError()}})
Probe(h,"console change clears ferror",{|| {FError(),FSetDevMode(0,FD_BINARY),FError(),FSetDevMode(0,FD_TEXT),FError()}})
FClose(-1)
Probe(h,"same mode clears ferror",{|| {FError(),FSetDevMode(0,FD_TEXT),FError()}})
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
