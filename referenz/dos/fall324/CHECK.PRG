PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), store, a, b, small, i, status, value
store := DBXCreate("SPACES.DBX",2)
Size(out,@store,"empty")
a := DBXRawAdd(store, Replicate("A",4096))
b := DBXRawAdd(store, Replicate("B",128))
Report(out,"initial keys",Num(Bin2L(a))+"/"+Num(Bin2L(b)))
Size(out,@store,"initial")
status := DBXDelete(store,a)
Report(out,"deleted",Num(status))
Size(out,@store,"deleted")
small := DBXRawAdd(store,Replicate("C",64))
Report(out,"new key",Num(Bin2L(small)))
Size(out,@store,"after reuse")
FOR i := 1 TO 3
   status := DBXReplace(store,b,Replicate("Y",128*i))
   Report(out,"replace",Num(status))
   Size(out,@store,"resize "+Num(i))
NEXT
DBXClose(store)
store := DBXOpen("SPACES.DBX",0)
value := DBXRawGet(store,small)
Report(out,"small",Left(value,1)+"/"+Num(Len(value)))
value := DBXGet(store,b)
Report(out,"replaced",Left(value,1)+"/"+Num(Len(value)))
DBXClose(store)
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Size(out,store,label)
LOCAL file, length
DBXClose(store)
file := FOpen("SPACES.DBX")
length := FSeek(file,0,2)
FClose(file)
Report(out,label,Num(length))
store := DBXOpen("SPACES.DBX",2)
DBXMode(store,0)
RETURN

STATIC FUNCTION Num(value)
RETURN LTrim(Str(value,12))

STATIC PROCEDURE Report(out,label,text)
FWrite(out,label+"|"+text+Chr(13)+Chr(10))
RETURN
