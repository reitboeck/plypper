PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), a, b, d, i, cText
LOCAL colors := {"N","B","G","BG","R","RB","GR","W","N+","B+","G+","BG+","R+","RB+","GR+","W+"}
SET VIDEOMODE TO 18
SetCursor(0)
SetColor("W/N")
CLS
FOR i := 1 TO Len(colors)
   @ 2,i-1 SAY Chr(219) COLOR colors[i]+"/N"
NEXT
@ 3,5 SAY " " COLOR "W/G"
@ 4,4 SAY Chr(219) COLOR "B/N"
@ 4,5 SAY " " COLOR "W/W"
@ 5,4 SAY Chr(221) COLOR "G+/N"
@ 29,79 SAY Chr(219) COLOR "W+/N"
SetPos(11,12)
a := SaveScreen(2,4,4,5)
Emit(h,"partial",Layout(a))
Emit(h,"reversed",Layout(SaveScreen(4,5,2,4)))
Dump("PART.BIN",a)
b := SaveScreen(4,5,4,5)
Emit(h,"single",Layout(b))
Dump("SINGLE.BIN",b)
SAVE SCREEN TO d
Emit(h,"full",Layout(d))
Emit(h,"default",Layout(SaveScreen()))
Emit(h,"clamped",Layout(SaveScreen(-1,-1,99,99)))
Dump("FULL.BIN",d)
SAVE SCREEN
@ 2,4 CLEAR TO 4,5
SetPos(17,18)
RestScreen(7,8,9,9,a)
Emit(h,"moved",{Row(),Col(),PixelAt(7,8),PixelAt(8,8),PixelAt(9,8),PixelAt(2,4)})
RestScreen(10,8,10,8,a)
Emit(h,"cropped",{PixelAt(10,8),PixelAt(11,8)})
SetPos(15,9)
RESTORE SCREEN FROM d
Emit(h,"from variable",{Row(),Col(),PixelAt(2,4),PixelAt(7,8),GGetPixel(639,479)})
CLS
SetPos(18,19)
RESTORE SCREEN
Emit(h,"from buffer",{Row(),Col(),PixelAt(4,4),GGetPixel(639,479)})
SET VIDEOMODE TO 3
@ 1,1 SAY "ABC" COLOR "R/N"
cText := SaveScreen(1,1,1,3)
Emit(h,"text",{ValType(cText),Len(cText),SubStr(cText,1,1),SubStr(cText,5,1)})
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION PixelAt(nRow,nCol)
RETURN GGetPixel(nCol*8+1,nRow*16+1)

STATIC FUNCTION Layout(a)
LOCAL b := {Len(a),a[1],a[2],a[3],a[4],a[5],a[6]}, i
FOR i := 7 TO Len(a)
   AAdd(b,ValType(a[i]))
   IF ValType(a[i]) == "C"
      AAdd(b,Len(a[i]))
      AAdd(b,WordAt(a[i],1))
      AAdd(b,WordAt(a[i],3))
      AAdd(b,WordAt(a[i],5))
   ENDIF
NEXT
RETURN b

STATIC FUNCTION WordAt(c,n)
RETURN Asc(SubStr(c,n,1))+256*Asc(SubStr(c,n+1,1))

STATIC PROCEDURE Dump(cFile,a)
LOCAL f := FCreate(cFile), i, c, used
FOR i := 1 TO a[4]
   c := a[i+6]
   used := 6 + WordAt(c,1)*WordAt(c,3)/2
   FWrite(f,Left(c,used))
NEXT
FClose(f)
RETURN

STATIC PROCEDURE Emit(h,cLabel,a)
LOCAL i
FWrite(h,cLabel)
FOR i := 1 TO Len(a)
   FWrite(h,"|"+IIf(ValType(a[i])=="N",LTrim(Str(a[i])),a[i]))
NEXT
FWrite(h,Chr(13)+Chr(10))
RETURN
