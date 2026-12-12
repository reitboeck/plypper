#include "BLOB.CH"
REQUEST DBFBLOB, DBFMEMO

PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), ptr, filler, root
ErrorBlock({|err| Fail(out,err)})
SET MFILEEXT TO ""
DbCreate("RAW",{},"DBFBLOB")
USE RAW EXCLUSIVE VIA "DBFBLOB"
ptr := BLOBDirectPut(0,Replicate("A",500))
filler := BLOBDirectPut(0,Replicate("B",250))
TraceBlob(out,"blob-initial",ptr,filler)
ptr := BLOBDirectPut(ptr,Replicate("C",200))
TraceBlob(out,"blob-shorter",ptr,filler)
ptr := BLOBDirectPut(ptr,Replicate("D",360))
TraceBlob(out,"blob-longer",ptr,filler)
ptr := BLOBDirectPut(ptr,"")
TraceBlob(out,"blob-cleared",ptr,filler)
ptr := BLOBDirectPut(0,Replicate("E",220))
TraceBlob(out,"blob-reused",ptr,filler)
root := BLOBRootPut({ptr,filler,Replicate("F",500)})
TraceBlob(out,"root-initial",ptr,filler)
root := BLOBRootPut({ptr,filler,Replicate("G",200)})
TraceBlob(out,"root-shorter",ptr,filler)
root := BLOBRootPut({ptr,filler,Replicate("H",320)})
TraceBlob(out,"root-longer",ptr,filler)
root := BLOBRootGet()
Write(out,"read-reopen-blob",Left(BLOBDirectGet(root[1]),1)+"/"+Num(Len(BLOBDirectGet(root[1])))+"/"+ ;
   Left(BLOBDirectGet(root[2]),1)+"/"+Num(Len(BLOBDirectGet(root[2]))))
Write(out,"read-reopen-root",Left(root[3],1)+"/"+Num(Len(root[3])))
CLOSE DATABASES
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE TraceBlob(out,label,ptr,filler)
LOCAL h, buf := Space(4), size
CLOSE DATABASES
h := FOpen("RAW.DBV")
size := FSeek(h,0,2)
FSeek(h,536,0)
FRead(h,@buf,4)
FClose(h)
Write(out,label,Num(size)+"/"+Num(ptr)+"/"+Num(filler)+"/"+Num(Bin2L(buf)))
USE RAW EXCLUSIVE VIA "DBFBLOB"
RETURN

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
