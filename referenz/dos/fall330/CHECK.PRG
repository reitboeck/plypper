#include "BLOB.CH"
REQUEST DBFMEMO, DBFNTX

PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), i
FIELD NOTE
ErrorBlock({|err| Fail(out,err)})
SET MFILEEXT TO ".FPT"
MemoSetSuper("DBFNTX")
DbCreate("MEMOS",{{"NOTE","M",10,0}},"DBFMEMO")
USE MEMOS EXCLUSIVE VIA "DBFMEMO"
FOR i := 1 TO 3
   APPEND BLANK
NEXT
GO 1
REPLACE NOTE WITH Replicate("A",500)
GO 2
REPLACE NOTE WITH Replicate("B",250)
TraceMemo(out,"text-initial")
GO 1
REPLACE NOTE WITH Replicate("C",200)
TraceMemo(out,"text-replace-short")
GO 2
REPLACE NOTE WITH ""
TraceMemo(out,"text-cleared")
GO 3
REPLACE NOTE WITH Replicate("D",220)
TraceMemo(out,"text-reuse")
GO 3
DELETE
PACK
TraceMemo(out,"text-pack")
GO TOP
Write(out,"text-reopen",Left(NOTE,1)+"/"+Num(Len(NOTE)))
CLOSE DATABASES

FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE TraceMemo(out,label)
LOCAL n := RecNo(), count := LastRec(), offset := Header(), step := RecSize()
LOCAL pointers := "", file, buffer, i
CLOSE DATABASES
file := FOpen("MEMOS.DBF")
FOR i := 1 TO count
   FSeek(file,offset+(i-1)*step+1,0)
   buffer := Space(10)
   FRead(file,@buffer,10)
   pointers += "/"+Num(Val(buffer))
NEXT
FClose(file)
Write(out,label,Num(FileSizeByName("MEMOS.FPT"))+pointers)
USE MEMOS EXCLUSIVE VIA "DBFMEMO"
GOTO n
RETURN

STATIC FUNCTION FileSizeByName(name)
LOCAL h := FOpen(name), size
size := FSeek(h,0,2)
FClose(h)
RETURN size

STATIC FUNCTION Num(n)
RETURN LTrim(Str(n,12))

STATIC PROCEDURE Write(out,label,value)
FWrite(out,label+"|"+value+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Fail(out,err)
Write(out,"ERROR",err:SubSystem+"/"+Num(err:SubCode)+"/"+err:Operation+"/"+err:Description)
FClose(out)
ErrorLevel(1)
QUIT
RETURN NIL
