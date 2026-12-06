#include "GETEXIT.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, oGroup := RadioGroup(3,4,9,22), oSeparate := RadioGroup(12,4,18,22)
LOCAL oGet, nValue := 1, cValue := "B"
LOCAL oOne := RadioButto(5,6,"&One","A"), oTwo := RadioButto(6,6,"&Two","B"), oThree := RadioButto(7,6,"Th&ree","C")
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
CLS
Probe(h,"group factory",{|| {ValType(RadioGroup()),ValType(RadioGroup(3,4,9)),oGroup:ClassName()}})
Probe(h,"defaults",{|| {oGroup:Top,oGroup:Left,oGroup:Bottom,oGroup:Right,oGroup:Caption,oGroup:CapRow,oGroup:CapCol,oGroup:Buffer,oGroup:Value,oGroup:ItemCount,oGroup:TypeOut,oGroup:HasFocus,oGroup:ColorSpec,Hex(oGroup:ColdBox),Hex(oGroup:HotBox),ValType(oGroup:FBlock),oGroup:Message}})
oGroup:AddItem(oOne)
oGroup:AddItem(oTwo)
oGroup:AddItem(oThree)
oSeparate:AddItem(RadioButto(14,6,"&Alpha","A"))
oSeparate:AddItem(RadioButto(15,6,"&Beta","B"))
Probe(h,"char from empty",{|| {oSeparate:Select("B"):Value,oSeparate:Buffer}})
Probe(h,"num after char",{|| {oSeparate:Select(1):Value,oSeparate:Buffer}})
Probe(h,"char stays on same",{|| {oSeparate:Select("A"):Value,oSeparate:Buffer}})
Probe(h,"lowercase data",{|| {oSeparate:Select("b"):Value,oSeparate:Buffer}})
Probe(h,"same numeric",{|| {oSeparate:Select(1):Value,oSeparate:Buffer}})
Probe(h,"change numeric",{|| {oSeparate:Select(2):Value,oSeparate:Buffer}})
oSeparate:InsItem(1,RadioButto(13,6,"&Extra","E"))
Probe(h,"insert implementation",{|| {oSeparate:ItemCount,ValType(oSeparate:GetItem(1)),ValType(oSeparate:GetItem(2)),ValType(oSeparate:GetItem(3))}})
Probe(h,"insert selection",{|| {oSeparate:GetItem(1):Data,oSeparate:GetItem(2):Data,oSeparate:GetItem(3):Data,oSeparate:Value,oSeparate:Buffer}})
oSeparate:DelItem(1)
Probe(h,"delete before selection",{|| {oSeparate:ItemCount,oSeparate:Value,oSeparate:Buffer}})
oSeparate:DelItem(2)
Probe(h,"delete selected item",{|| {oSeparate:ItemCount,oSeparate:Value,oSeparate:Buffer}})
Probe(h,"items",{|| {oGroup:ItemCount,oGroup:TypeOut,oGroup:Value,oGroup:Buffer,ValType(oGroup:GetItem(0)),oGroup:GetItem(1):Data,oGroup:GetItem(2):Data,oGroup:GetItem(3):Data,ValType(oGroup:GetItem(4))}})
oGroup:Caption := "&Options"
oGroup:CapRow := 3
oGroup:CapCol := 6
oGroup:Display()
Probe(h,"display",{|| {Row(),Col(),Cells(3,4,14),Cells(5,6,13),Cells(6,6,13)}})
Probe(h,"hit map",{|| {oGroup:HitTest(3,4),oGroup:HitTest(3,6),oGroup:HitTest(5,5),oGroup:HitTest(5,6),oGroup:HitTest(5,9),oGroup:HitTest(6,10),oGroup:HitTest(9,22),oGroup:HitTest(10,6)}})
Probe(h,"accelerators",{|| {oGroup:GetAccel(Asc("o")),oGroup:GetAccel(Asc("T")),oGroup:GetAccel(Asc("r")),oGroup:GetAccel(280),oGroup:GetAccel(0)}})
oGroup:FBlock := {|| GroupState(h,"group focus",oGroup,oOne,oTwo,oThree)}
Probe(h,"select before focus",{|| {oGroup:Select(2):Value,oGroup:Buffer,oOne:Buffer,oTwo:Buffer,Cells(6,6,13)}})
Probe(h,"next without focus",{|| oGroup:NextItem():Value})
oGroup:SetFocus()
Probe(h,"focused display",{|| {oGroup:Value,oGroup:Buffer,Cells(3,4,14),Cells(6,6,13)}})
Probe(h,"next item",{|| {oGroup:NextItem():Value,oGroup:Buffer,oOne:HasFocus,oTwo:HasFocus,oThree:HasFocus,oTwo:Buffer,oThree:Buffer}})
Probe(h,"next at last",{|| {oGroup:NextItem():Value,oGroup:Buffer}})
Probe(h,"previous item",{|| {oGroup:PrevItem():Value,oGroup:Buffer}})
Probe(h,"select by data",{|| {oGroup:Select("B"):Value,oGroup:Buffer}})
Probe(h,"select missing data",{|| {oGroup:Select("missing"):Value,oGroup:Buffer}})
Probe(h,"select zero",{|| {oGroup:Select(0):Value,oGroup:Buffer}})
Probe(h,"select beyond range",{|| {oGroup:Select(99):Value,oGroup:Buffer}})
oGroup:KillFocus()
oGroup:SetStyle("<X.>")
oGroup:SetColor("R/W,W+/B,G/N,G+/N,W/G,R/N,BR+/N")
Probe(h,"bulk settings",{|| {oOne:Style,oTwo:Style,oThree:Style,oOne:ColorSpec}})
oGroup:AddItem(RadioButto(8,6,"&Four","D"))
Probe(h,"added item",{|| {oGroup:ItemCount,oGroup:GetItem(4):Data,oGroup:GetItem(4):Style,oGroup:Value,oGroup:Buffer}})
oGroup:DelItem(4)
Probe(h,"deleted item",{|| {oGroup:ItemCount,ValType(oGroup:GetItem(4)),oGroup:Value,oGroup:Buffer}})
oGet := GetNew(3,4,{|v| IIf(v == NIL,nValue,nValue := v)},"nValue")
oGet:Control := oGroup
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
KEYBOARD Chr(24)+"r"+Chr(13)
READ SAVE
Probe(h,"read with standalone group",{|| {nValue,oGroup:Value,oGroup:Buffer,oGroup:HasFocus,Updated(),oGet:ExitState}})
GetList := {}
oGet := GetNew(3,4,{|v| IIf(v == NIL,cValue,cValue := v)},"cValue")
oGet:Control := oGroup
oGet:Reader := {|g,aGets,oMenu,aMsg| GUIReader(g,aGets,oMenu,aMsg)}
AAdd(GetList,oGet)
KEYBOARD "o"+Chr(13)
READ SAVE
Probe(h,"read character data",{|| {cValue,oGroup:Value,oGroup:Buffer,oGroup:HasFocus,Updated(),oGet:ExitState}})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION GroupState(h,cLabel,oGroup,oOne,oTwo,oThree)
Emit(h,cLabel,Describe({oGroup:HasFocus,oGroup:Value,oGroup:Buffer,oOne:HasFocus,oTwo:HasFocus,oThree:HasFocus}))
RETURN .T.

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cScreen := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", cColors := "", n
FOR n := 1 TO Len(cScreen) STEP 2
   cText += SubStr(cScreen,n,1)
   cColors += SubStr(cScreen,n+1,1)
NEXT
RETURN {Hex(cText),Hex(cColors)}

STATIC FUNCTION Hex(cValue)
LOCAL cDigits := "0123456789ABCDEF", cText := "", n, j
FOR n := 1 TO Len(cValue)
   j := Asc(SubStr(cValue,n,1))
   cText += SubStr(cDigits,Int(j/16)+1,1)+SubStr(cDigits,j%16+1,1)
NEXT
RETURN cText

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
