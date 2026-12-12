#include "ORD.CH"
#include "SET.CH"

REQUEST DBFNTX, DBFCDX

PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT"), i, values := {30,10,50,20,40}
FIELD QTY
ErrorBlock({|err| Fail(out,err)})
DbCreate("T", {{"QTY","N",4,0}})
USE T EXCLUSIVE
FOR i := 1 TO Len(values)
   APPEND BLANK
   REPLACE QTY WITH values[i]
NEXT
INDEX ON QTY TO BASE
GOTO 4
INDEX ON QTY TO TNEXT NEXT 2
Show(out,"ntx-next")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TREST REST
Show(out,"ntx-rest")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TWHILE WHILE QTY <= 30
Show(out,"ntx-while")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TWREST WHILE QTY <= 30 REST
Show(out,"ntx-while-rest")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TREC RECORD 1
Show(out,"ntx-record")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TCUR USECURRENT
Show(out,"ntx-current")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO TALL ALL
Show(out,"ntx-all")
INDEX ON QTY TO TADD ADDITIVE
Write(out,"ntx-add",OrdName()+"/"+OrdName(1)+"/"+OrdName(2))
INDEX ON QTY TO NFILT FOR QTY >= 20
GOTO 4
INDEX ON QTY TO NCUR USECURRENT
Show(out,"ntx-current-filtered")
SET INDEX TO BASE
GOTO 4
INDEX ON QTY TO NZERO NEXT 0
Show(out,"ntx-next-zero")

CLOSE DATABASES
USE T EXCLUSIVE VIA "DBFCDX"
INDEX ON QTY TAG BASE
GOTO 4
INDEX ON QTY TAG CNEXT NEXT 2
Show(out,"cdx-next")
SET ORDER TO TAG BASE
GOTO 4
INDEX ON QTY TAG CREST REST
Show(out,"cdx-rest")
SET ORDER TO TAG BASE
GOTO 4
INDEX ON QTY TAG CWHILE WHILE QTY <= 30
Show(out,"cdx-while")
SET ORDER TO TAG BASE
GOTO 4
INDEX ON QTY TAG CREC RECORD 1
Show(out,"cdx-record")
SET ORDER TO TAG BASE
GOTO 4
INDEX ON QTY TAG CCUR USECURRENT
Show(out,"cdx-current")
SET ORDER TO TAG BASE
GOTO 4
INDEX ON QTY TAG CALL ALL
Show(out,"cdx-all")
INDEX ON QTY TAG CADD TO EXTRABAG ADDITIVE
Write(out,"cdx-add",OrdName(1)+"/"+OrdName())
INDEX ON QTY TAG CMAN CUSTOM
Show(out,"cdx-custom-empty")
Write(out,"cdx-custom",ShowValue(DbOrderInfo(DBOI_CUSTOM)))
GOTO 4
Write(out,"cdx-custom-add",ShowValue(OrdKeyAdd()))
Show(out,"cdx-custom-added")
INDEX ON QTY TAG CFILT FOR QTY >= 20
GOTO 4
INDEX ON QTY TAG CCFILT USECURRENT
Show(out,"cdx-current-filtered")
SET OPTIMIZE ON
INDEX ON QTY TAG COPT FOR QTY >= 30
Show(out,"optimized-index")
INDEX ON QTY TAG CNO FOR QTY >= 30 NOOPTIMIZE
Show(out,"nooptimize-index")
SET FILTER TO QTY >= 30
GO TOP
Write(out,"optimize-on",ShowValue(Set(_SET_OPTIMIZE))+"/"+ShowValue(DbOrderInfo(DBOI_OPTLEVEL)))
Show(out,"filter-on")
SET OPTIMIZE OFF
GO TOP
Write(out,"optimize-off",ShowValue(Set(_SET_OPTIMIZE))+"/"+ShowValue(DbOrderInfo(DBOI_OPTLEVEL)))
Show(out,"filter-off")
CLOSE DATABASES
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Show(out,label)
LOCAL keys:=""
FIELD QTY
GO TOP
DO WHILE !Eof()
   keys += Num(RecNo())+":"+Num(QTY)+" "
   SKIP
ENDDO
Write(out,label,RTrim(keys))
RETURN

STATIC PROCEDURE Write(out,label,value)
FWrite(out,label+"|"+value+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Num(n)
RETURN LTrim(Str(n,12))

STATIC FUNCTION ShowValue(value)
IF ValType(value) == "L"
   RETURN IIf(value,"T","F")
ENDIF
IF ValType(value) == "N"
   RETURN Num(value)
ENDIF
RETURN ValType(value)

STATIC FUNCTION Fail(out,err)
Write(out,"ERROR",err:SubSystem+"/"+Num(err:SubCode)+"/"+err:Operation)
FClose(out)
ErrorLevel(1)
QUIT
RETURN NIL
