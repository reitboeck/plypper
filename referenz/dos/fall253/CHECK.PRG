#include "FILEIO.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), f, n, cBuffer, cData, saved := ErrorBlock({|err| Break(err)})
cData := "A"+Chr(0)+Chr(13)+Chr(10)+Chr(26)+Chr(132)+"Z"
f := FCreate("PAYLOAD.BIN")
Probe(h,"disk modes",{|| {FSetDevMode(f),FSetDevMode(f,FD_TEXT),FSetDevMode(f),FSetDevMod(f,FD_BINARY),FError()}})
Probe(h,"disk write",{|| {FWrite(f,cData),FSeek(f,0,FS_SET)}})
cBuffer := Space(Len(cData))
n := FRead(f,@cBuffer,Len(cBuffer))
Probe(h,"disk read",{|| {n,cBuffer==cData,FError()}})
FClose(-1)
Probe(h,"preserves prior error",{|| {FError(),FSetDevMode(f,FD_BINARY),FError(),FSetDevMode(-1,FD_TEXT),FError()}})
Probe(h,"redirected standard output",{|| {FSetDevMode(1),FSetDevMode(1,FD_TEXT),FSetDevMode(1),FError()}})
Probe(h,"invalid handles",{|| {FSetDevMode(400,FD_TEXT),FSetDevMode(65535),FError()}})
n := FOpen("nul.bin",FO_READWRITE)
Probe(h,"null opened",{|| {n>=0,FError(),FSetDevMode(n),FSetDevMode(n,FD_RAW),FSetDevMode(n),FSetDevMode(n,FD_TEXT),FSetDevMode(n)}})
Probe(h,"null IO",{|| {FWrite(n,cData),FReadStr(n,7),FError()}})
FClose(-1)
Probe(h,"null ferror",{|| {FError(),FSetDevMode(n),FError(),FSetDevMode(n,FD_RAW),FError()}})
FClose(n)
n := FCreate("NUL")
Probe(h,"null create",{|| {n>=0,FError(),FSetDevMode(n),FWrite(n,cData),FError()}})
FClose(n)
FClose(f)
Probe(h,"closed",{|| {FSetDevMod(f,FD_TEXT),FError()}})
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
