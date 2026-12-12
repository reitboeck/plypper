PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT")
Flip_Init(6000)
InitData(2)
Store_Data(10,-2)
Store_Data(20,5)
Store_Data(40,11)
Set_Type(1,1)
Auto_Scale()
Measure(out,"x",0)
Measure(out,"y",1)
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Measure(out,label,column)
FWrite(out,label+"|min="+LTrim(Str(Ret_Min(column),12,2)) + ;
   "|max="+LTrim(Str(Ret_Max(column),12,2)) + ;
   "|sum="+LTrim(Str(Ret_Total(column),12,2))+Chr(13)+Chr(10))
RETURN
