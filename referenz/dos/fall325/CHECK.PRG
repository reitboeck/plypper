REQUEST DBFNDX

PROCEDURE Main()
LOCAL out := FCreate("RESULT.TXT")
RddSetDefault("DBFNDX")
IF !File("ITEMS.DBF")
   DbCreate("ITEMS",{{"CODE","C",8,0},{"QTY","N",8,0},{"NOTE","M",10,0}})
   USE ITEMS EXCLUSIVE
   APPEND BLANK
   REPLACE CODE WITH "ALFA", QTY WITH 10, NOTE WITH "Before the interrupted commit"
   APPEND BLANK
   REPLACE CODE WITH "BETA", QTY WITH 20, NOTE WITH "Second record"
   INDEX ON CODE TO BYCODE
   INDEX ON QTY TO BYQTY
   CLOSE DATABASES
ENDIF
USE ITEMS SHARED
SET INDEX TO BYCODE,BYQTY
SET ORDER TO 1
Report(out,"code",DbSeek("ALFA"))
SET ORDER TO 2
Report(out,"qty",DbSeek(10))
Report(out,"second qty",DbSeek(20))
CLOSE DATABASES
FClose(out)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Report(out,label,foundRow)
LOCAL result := IIf(foundRow,"T","F")+"|"+RTrim(CODE)+"|"+RTrim(NOTE)
FWrite(out,label+"|"+result+Chr(13)+Chr(10))
RETURN
