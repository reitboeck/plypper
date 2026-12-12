PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), first, second, left := "ABC", right := "DEF", GetList := {}
SET SCOREBOARD OFF
SET ESCAPE ON
SetClearB(46)
SetClearA(7)
CLS
@ 3,8 SAY "BASE"
first := WOpen(2,4,8,24,.T.)
@ 1,3 SAY "FIRST" COLOR "W/B"
SetClearA(31)
second := WOpen(3,8,9,29,.T.)
@ 1,1 SAY "SECOND" COLOR "GR+/R"
WriteLog(out,"opened",Num(first)+"/"+Num(second)+"/"+Num(WSelect()))
Sample(out,"upper selected",1,1,6)
WriteLog(out,"select lower",Num(WSelect(first)))
Sample(out,"lower visible",1,3,6)
@ 2,1 GET left PICTURE "@K XXX" COLOR "W/B,N/W" WHEN Focus(out,"lower")
KEYBOARD "X"+Chr(13)
READ
WriteLog(out,"accept",left+"/"+Num(LastKey()))
Sample(out,"lower after GET",2,1,3)
WriteLog(out,"select upper",Num(WSelect(second)))
Sample(out,"overlap",0,0,6)
@ 2,1 GET right PICTURE "@K XXX" COLOR "W/R,N/W" WHEN Focus(out,"upper")
KEYBOARD "Z"+Chr(27)
READ
WriteLog(out,"cancel",right+"/"+Num(LastKey()))
Sample(out,"upper after GET",2,1,3)
WriteLog(out,"close upper",Num(WClose())+"/"+Num(WSelect()))
Sample(out,"lower uncovered",1,3,6)
WriteLog(out,"close remaining",Num(WAClose())+"/"+Num(WSelect()))
Sample(out,"base uncovered",3,8,4)
FClose(out)
ErrorLevel(7)
RETURN

STATIC FUNCTION Focus(out,label)
WriteLog(out,label+" focus",Num(WSelect())+"/"+Num(Row())+"/"+Num(Col()))
RETURN .T.

STATIC PROCEDURE Sample(out,label,row,col,wide)
LOCAL values := "", i
FOR i := 0 TO wide-1
   values += "/"+Num(Asc(ScreenStr(row,col+i,1)))+":"+Num(ScreenAttr(row,col+i))
NEXT
WriteLog(out,label,SubStr(values,2))
RETURN

STATIC FUNCTION Num(n)
RETURN LTrim(Str(n,12))

STATIC PROCEDURE WriteLog(out,label,value)
FWrite(out,label+"|"+value+Chr(13)+Chr(10))
RETURN
