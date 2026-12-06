#include "GETEXIT.CH"
#define K_LBUTTONDOWN 1002
#define K_LDBLCLK 1006
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, cPlain := "abcdef", cMask := "12-34", cScroll := "abcdefgh"
LOCAL aMsg := {.F.}, gPlain,gMask,gScroll, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
ReadKill(.F.)
CLS
@ 2,10 GET cPlain CAPTION CaptionText(h,GetList)
@ 4,10 GET cMask PICTURE "99-99"
@ 6,10 GET cScroll PICTURE "@S4"
gPlain := GetList[1]
gMask := GetList[2]
gScroll := GetList[3]
Probe(h,"caption geometry",{|| {gPlain:Caption,gPlain:CapRow,gPlain:CapCol,gMask:CapRow,gMask:CapCol}})
Probe(h,"caption cells",{|| Cells(2,6,9)})
Probe(h,"plain hit map",{|| {gPlain:HitTest(2,5),gPlain:HitTest(2,6),gPlain:HitTest(2,8),gPlain:HitTest(2,9),gPlain:HitTest(2,10),gPlain:HitTest(2,15),gPlain:HitTest(2,16),gPlain:HitTest(3,10)}})
gPlain:SetFocus()
Probe(h,"plain click",{|| Click(gPlain,2,13,K_LBUTTONDOWN)})
Probe(h,"plain double click",{|| Click(gPlain,2,15,K_LDBLCLK)})
Probe(h,"caption keeps position",{|| Click(gPlain,2,6,K_LBUTTONDOWN)})
Probe(h,"miss keeps position",{|| Click(gPlain,2,16,K_LBUTTONDOWN)})
SetKey(K_LBUTTONDOWN,{|| .T.})
Probe(h,"set key consumes click",{|| Click(gPlain,2,10,K_LBUTTONDOWN)})
SetKey(K_LBUTTONDOWN,NIL)
gPlain:KillFocus()
gPlain:CapRow := 1
gPlain:CapCol := 2
gPlain:Display()
Probe(h,"moved caption",{|| {gPlain:HitTest(1,2),gPlain:HitTest(1,4),gPlain:HitTest(1,5),gPlain:HitTest(2,6),Cells(1,2,4)}})
gMask:SetFocus()
Probe(h,"mask literal from left",{|| Click(gMask,4,12,K_LBUTTONDOWN)})
Probe(h,"mask last position",{|| Click(gMask,4,14,K_LBUTTONDOWN)})
Probe(h,"mask literal from right",{|| Click(gMask,4,12,K_LBUTTONDOWN)})
Probe(h,"mask first position",{|| Click(gMask,4,10,K_LBUTTONDOWN)})
gMask:KillFocus()
gScroll:SetFocus()
gScroll:End()
Probe(h,"scroll hit map",{|| {gScroll:HitTest(6,9),gScroll:HitTest(6,10),gScroll:HitTest(6,13),gScroll:HitTest(6,14),gScroll:HitTest(6,17)}})
Probe(h,"scroll click",{|| Click(gScroll,6,11,K_LBUTTONDOWN)})
gScroll:KillFocus()
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION CaptionText(h,aGets)
Emit(h,"caption evaluated",Describe(Len(aGets)))
RETURN "A&bc"

STATIC FUNCTION Click(g,nRow,nCol,nKey)
MSetPos(nRow,nCol)
g:ExitState := GE_NOEXIT
GetApplyKe(g,nKey)
RETURN {g:Pos,Row(),Col(),g:ExitState,g:TypeOut,g:Changed}

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", aColors := {}, n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
   AAdd(aColors,Asc(SubStr(cScreen,n+1,1)))
NEXT
RETURN {cText,aColors}

STATIC PROCEDURE Probe(h,cLabel,bTest)
LOCAL xValue, oError
BEGIN SEQUENCE
   xValue := Eval(bTest)
   Emit(h,cLabel,Describe(xValue))
RECOVER USING oError
   Emit(h,cLabel,"ERROR/"+oError:Subsystem+"/"+LTrim(Str(oError:SubCode))+"/"+oError:Operation+"/"+LTrim(Str(oError:GenCode)))
END SEQUENCE
RETURN

STATIC PROCEDURE Emit(h,cLabel,cValue)
FWrite(h,cLabel+"|"+cValue+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Describe(xValue)
LOCAL cType := ValType(xValue), cText := "", n
DO CASE
CASE cType == "C"
   cText := xValue
CASE cType == "N"
   cText := LTrim(Str(xValue))
CASE cType == "L"
   cText := IIf(xValue,"T","F")
CASE cType == "A"
   FOR n := 1 TO Len(xValue)
      cText += "{"+Describe(xValue[n])+"}"
   NEXT
ENDCASE
RETURN cType+"/"+cText
