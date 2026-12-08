PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), b, old, r
WriteInfo(h,"main",{ProcName(),ProcLine(),ProcFile()})
WriteInfo(h,"invalid",{ProcName(-1),ProcLine(-1),ProcFile(-1)})
WriteInfo(h,"far",{ProcName(99),ProcLine(99),ProcFile(99)})
WriteInfo(h,"nil",{ProcName(NIL),ProcLine(NIL),ProcFile(NIL)})
WriteInfo(h,"string",{ProcName("2"),ProcLine("2"),ProcFile("2")})
SecondModule(h)
b := MakesBlock()
WriteInfo(h,"stored block",Eval(b))
WriteInfo(h,"inline block",Eval({|| {ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1),ProcName(2),ProcLine(2),ProcFile(2)}}))
AEval({1},{|| WriteInfo(h,"aeval block",{ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1),ProcName(2),ProcLine(2),ProcFile(2)})})
r := "ProcName()"
WriteInfo(h,"macro",{&(r)})
old := ErrorBlock({|e| Break({e:operation,ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1),ProcName(2),ProcLine(2),ProcFile(2)})})
BEGIN SEQUENCE
   Faulty(0)
RECOVER USING r
   WriteInfo(h,"error",r)
END SEQUENCE
ErrorBlock(old)
WriteInfo(h,"unwound",{ProcName(),ProcLine(),ProcFile(),ProcName(1)})
WriteInfo(h,"far negative",{ProcName(-2),ProcLine(-2),ProcName(-32768),ProcLine(-32768)})
WriteInfo(h,"depth wrap",{ProcName(65536),ProcLine(65536),ProcName(65535),ProcLine(65535)})
WriteInfo(h,"nested blocks",Eval({|| Eval({|| {ProcName(),ProcLine(),ProcName(1),ProcLine(1),ProcName(2),ProcLine(2)}})}))
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION MakesBlock()
RETURN {|| {ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1),ProcName(2),ProcLine(2),ProcFile(2)}}

STATIC PROCEDURE Faulty(n)
LOCAL result := 4/n
RETURN

PROCEDURE WriteInfo(h, cLabel, aValues)
LOCAL i, value, text := cLabel
FOR i := 1 TO Len(aValues)
   value := aValues[i]
   text += "|" + IIf(ValType(value) == "N", LTrim(Str(value)), value)
NEXT
FWrite(h, text+Chr(13)+Chr(10))
RETURN
