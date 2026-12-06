PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), n, aValues
FOR n := 0 TO 16
   TextValue(h,"message " + LTrim(Str(n)), NationMsg(n))
NEXT
TextValue(h,"message omitted", NationMsg())
TextValue(h,"message NIL", NationMsg(NIL))
TextValue(h,"message string", NationMsg("7"))
TextValue(h,"message logical", NationMsg(.T.))
TextValue(h,"message empty array", NationMsg({}))
TextValue(h,"message block", NationMsg({||1}))
TextValue(h,"message date", NationMsg(CToD("12/01/26")))
TextValue(h,"message fractional", NationMsg(7.9))
TextValue(h,"message negative fraction", NationMsg(-0.2))
TextValue(h,"message word wrap", NationMsg(65543))
aValues := {"Y", "y", "Yes", " yes", "Y ", "Y/N", "You?", "N", "n", "No", " no", "N ", "Nobody", "J", "Ja", "", Chr(0)+"Y", "N"+Chr(0), Chr(154)+"yes", .T., .F., 1, {}, NIL, CToD("12/01/26")}
ProbeResponses(h,"default exact setting",aValues)
SET EXACT ON
ProbeResponses(h,"exact on",aValues)
SET DATE GERMAN
TextValue(h,"prompt with German date setting", NationMsg(12))
Emit(h,"omitted responses", IIf(IsAffirm(),"T","F") + IIf(IsNegative(),"T","F"))
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE ProbeResponses(h,cLabel,aValues)
LOCAL x,n,cResult := ""
FOR n := 1 TO Len(aValues)
   x := aValues[n]
   cResult += IIf(IsAffirm(x),"T","F") + IIf(IsNegative(x),"T","F") + " "
NEXT
Emit(h,cLabel,RTrim(cResult))
RETURN

STATIC PROCEDURE TextValue(h,cLabel,xValue)
LOCAL cType := ValType(xValue), cText := ""
IF cType == "C"
   cText := LTrim(Str(Len(xValue))) + "|" + xValue
ENDIF
Emit(h,cLabel,cType + "|" + cText)
RETURN

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel + "|" + cValue + Chr(13)+Chr(10))
RETURN
