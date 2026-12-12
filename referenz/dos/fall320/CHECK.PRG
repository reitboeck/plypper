PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT")
SET DECIMALS TO 2
ErrorBlock({|err| Break(err)})
Probe(out,"EXP -2",{||Exp(-2)})
Probe(out,"EXP 0",{||Exp(0)})
Probe(out,"EXP 1",{||Exp(1)})
Probe(out,"EXP fraction",{||Exp(0.5)})
Probe(out,"EXP -1000",{||Exp(-1000)})
Probe(out,"LOG -1",{||Log(-1)})
Probe(out,"LOG 0",{||Log(0)})
Probe(out,"LOG 1",{||Log(1)})
Probe(out,"LOG 10",{||Log(10)})
Probe(out,"LOG fraction",{||Log(0.25)})
Probe(out,"LOG invalid is negative",{||IIf(Log(0)<0,1,0)})
Probe(out,"SQRT -1",{||Sqrt(-1)})
Probe(out,"SQRT 0",{||Sqrt(0)})
Probe(out,"SQRT 2",{||Sqrt(2)})
Probe(out,"SQRT 9",{||Sqrt(9)})
Probe(out,"SQRT fraction",{||Sqrt(0.25)})
Probe(out,"EXP text",{||Exp("2")})
Probe(out,"LOG text",{||Log("2")})
Probe(out,"SQRT text",{||Sqrt("2")})
Probe(out,"LOG NIL",{||Log(NIL)})
Probe(out,"SQRT logical",{||Sqrt(.T.)})
ErrorBlock({|err| Substitute(out,err)})
Probe(out,"EXP substitute",{||Exp({})})
Probe(out,"LOG substitute",{||Log(.F.)})
Probe(out,"SQRT substitute",{||Sqrt(NIL)})
SET DECIMALS TO 4
Probe(out,"EXP 1 decimals 4",{||Exp(1)})
Probe(out,"LOG 10 decimals 4",{||Log(10)})
Probe(out,"SQRT 2 decimals 4",{||Sqrt(2)})
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Probe(out,label,block)
LOCAL err, value, text
BEGIN SEQUENCE
   value := Eval(block)
   text := ValType(value)
   IF text == "N"
      text += "|" + LTrim(Str(Len(Str(value)))) + "|" + LTrim(Str(value)) + "|" + LTrim(Str(value, 24, 8))
   ENDIF
   WriteLine(out,label,text)
RECOVER USING err
   WriteLine(out,label,ErrorInfo(err))
END SEQUENCE
RETURN

STATIC FUNCTION ErrorInfo(err)
RETURN err:Subsystem + "/" + LTrim(Str(err:SubCode)) + "/" + err:Operation + "/" + ;
       LTrim(Str(err:GenCode)) + "/" + IIf(err:CanSubstitute,"T","F")

STATIC FUNCTION Substitute(out,err)
WriteLine(out,"ERRORBLOCK",ErrorInfo(err))
RETURN 123.45

STATIC PROCEDURE WriteLine(out,label,text)
FWrite(out,label+"|"+text+Chr(13)+Chr(10))
RETURN
