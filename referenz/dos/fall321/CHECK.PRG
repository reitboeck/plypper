PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), n, alpha := "", digits := ""
LOCAL memo := "a"+Chr(13)+Chr(10)+"b"+Chr(141)+Chr(10)+"c"+Chr(13)+"d"+Chr(141)+"e"
SET DECIMALS TO 2
ErrorBlock({|err| Break(err)})
FOR n := 0 TO 255
   alpha += IIf(IsAlpha(Chr(n)),"1","0")
   digits += IIf(IsDigit(Chr(n)),"1","0")
NEXT
WriteLine(out,"ISALPHA bytes",alpha)
WriteLine(out,"ISDIGIT bytes",digits)
Probe(out,"ISALPHA first",{||IsAlpha("z1")})
Probe(out,"ISALPHA empty",{||IsAlpha("")})
Probe(out,"ISALPHA invalid",{||IsAlpha(NIL)})
Probe(out,"ISDIGIT first",{||IsDigit("1z")})
Probe(out,"ISDIGIT empty",{||IsDigit("")})
Probe(out,"ISDIGIT invalid",{||IsDigit(1)})
Probe(out,"STUFF replace",{||Stuff("abcd",2,2,"XY")})
Probe(out,"STUFF insert",{||Stuff("abcd",2,0,"XY")})
Probe(out,"STUFF delete",{||Stuff("abcd",2,20,"")})
Probe(out,"STUFF append",{||Stuff("abcd",10,2,"X")})
Probe(out,"STUFF start zero",{||Stuff("abcd",0,2,"X")})
Probe(out,"STUFF start negative",{||Stuff("abcd",-1,2,"X")})
Probe(out,"STUFF count negative",{||Stuff("abcd",2,-1,"X")})
Probe(out,"STUFF fractions",{||Stuff("abcd",2.7,1.9,"X")})
Probe(out,"STUFF start wraps",{||Stuff("abcd",65537,2,"X")})
Probe(out,"STUFF count wraps",{||Stuff("abcd",2,65536,"X")})
Probe(out,"STUFF short source",{||Stuff("",4,1,"X")})
Probe(out,"STUFF invalid source",{||Stuff(7,2,1,"X")})
Probe(out,"STUFF invalid start",{||Stuff("abc","2",1,"X")})
Probe(out,"STUFF invalid count",{||Stuff("abc",2,NIL,"X")})
Probe(out,"STUFF invalid insertion",{||Stuff("abc",2,1,7)})
Probe(out,"MLCOUNT empty",{||MLCount("")})
Probe(out,"MLCOUNT mixed",{||MLCount(memo,20)})
Probe(out,"MLCOUNT exact width",{||MLCount("abc",3)})
Probe(out,"MLCOUNT width 1",{||MLCount("abc",1)})
Probe(out,"MLCOUNT width 0",{||MLCount("abc",0)})
Probe(out,"MLCOUNT width negative",{||MLCount("abc",-1)})
Probe(out,"MLCOUNT word wrap",{||MLCount("abc def gh",5)})
Probe(out,"MLCOUNT no wrap",{||MLCount("abc def gh",5,4,.F.)})
Probe(out,"MLCOUNT tab",{||MLCount("ab"+Chr(9)+"c",4,4)})
Probe(out,"MLCOUNT soft break",{||MLCount("a"+Chr(141)+Chr(10)+"b",20)})
Probe(out,"MLCOUNT hard break",{||MLCount("a"+Chr(13)+Chr(10)+"b",20)})
Probe(out,"MLCOUNT trailing break",{||MLCount("a"+Chr(13)+Chr(10),20)})
Probe(out,"MLCOUNT soft break no wrap",{||MLCount("a"+Chr(141)+Chr(10)+"b",20,4,.F.)})
Probe(out,"MLCOUNT consecutive breaks",{||MLCount(Chr(13)+Chr(10)+Chr(13)+Chr(10),20)})
Probe(out,"MLCOUNT wrap at trailing space",{||MLCount("abc   ",5)})
Probe(out,"MLCOUNT width 255",{||MLCount("abc",255)})
Probe(out,"MLCOUNT invalid",{||MLCount(42)})
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Probe(out,label,block)
LOCAL err, value, text
BEGIN SEQUENCE
   value := Eval(block)
   text := ValType(value)
   DO CASE
   CASE text == "C"
      text += "|" + value
   CASE text == "N"
      text += "|" + LTrim(Str(value))
   CASE text == "L"
      text += "|" + IIf(value,"T","F")
   ENDCASE
   WriteLine(out,label,text)
RECOVER USING err
   WriteLine(out,label,err:Subsystem + "/" + LTrim(Str(err:SubCode)) + "/" + err:Operation)
END SEQUENCE
RETURN

STATIC PROCEDURE WriteLine(out,label,text)
FWrite(out,label+"|"+text+Chr(13)+Chr(10))
RETURN
