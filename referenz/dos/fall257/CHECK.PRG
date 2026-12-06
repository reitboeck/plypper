PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), nReads := 0, cValue := "abc", b, oGet, plain, x
LOCAL saved := ErrorBlock({|err| Break(err)})
SET COLOR TO W/B,R/G,G/B,B/R,R/B
SET SCOREBOARD OFF
CLS
SetPos(6,7)
b := {|v| IIf(PCount()==0,(nReads+=1,cValue),cValue:=v)}
oGet := GetNew(2,4,b,"mixedName","@!","W+/B,R/G")
Probe(h,"create",{|| {ValType(oGet),oGet:ClassName(),oGet:Row,oGet:Col,oGet:Name,oGet:Picture,oGet:ColorSpec,ValType(oGet:Block),oGet:HasFocus,oGet:Changed,oGet:ExitState,nReads,Row(),Col()}})
Probe(h,"screen before display",{|| CellRow(2,4,6)})
oGet:Display()
Probe(h,"display",{|| {CellRow(2,4,6),nReads,cValue}})
oGet:SetFocus()
Probe(h,"focus",{|| {oGet:HasFocus,oGet:Buffer,oGet:Changed,CellRow(2,4,6),nReads}})
oGet:Overstrike("z")
Probe(h,"editing",{|| {oGet:Buffer,oGet:Changed,cValue}})
oGet:Assign()
oGet:KillFocus()
Probe(h,"binding",{|| {cValue,oGet:VarGet(),oGet:HasFocus}})
plain := GetNew(4,5,b,"plain")
Probe(h,"optional",{|| {plain:Name,plain:Picture,plain:ColorSpec,plain:Row,plain:Col}})
SetPos(6,7)
x := GetNew(NIL,NIL,b,"position")
Probe(h,"default coordinates",{|| {x:Row,x:Col,x:Name}})
x := GetNew(8,3,b)
Probe(h,"default name",{|| {x:Name,x:Picture,x:ColorSpec}})
x := GetNew()
Probe(h,"empty get",{|| {x:Name,x:Type,x:ExitState,ValType(x:Block)}})
Probe(h,"unbound display",{|| {ValType(x:Display()),x:HasFocus,x:Type}})
Probe(h,"unbound focus",{|| {ValType(x:SetFocus()),x:HasFocus,ValType(x:Buffer),ValType(x:VarGet())}})
Probe(h,"unbound release",{|| {ValType(x:KillFocus()),x:HasFocus}})
x := GetNew("row",.T.,b,7,NIL,NIL)
Probe(h,"explicit nil color",{|| {x:Row,x:Col,x:Name,x:Picture,x:ColorSpec}})
x := GetNew(9,1,{|| 123.45},"number")
Probe(h,"numeric before display",{|| {x:Type,x:HasFocus,x:Changed}})
x:Display()
Probe(h,"numeric display",{|| {x:Type,CellRow(9,1,14)}})
x:SetFocus()
Probe(h,"numeric buffer",{|| {x:Type,x:Buffer,x:Changed}})
x:KillFocus()
x := GetNew(10,4,b,"one","@!","G/N")
Probe(h,"one color",{|| x:ColorSpec})
x := GetNew(10,4,b,"three","@!","G/N,W/B,R/N")
Probe(h,"three colors",{|| x:ColorSpec})
x := GetNew(10,4,b,"four","@!","G/N,W/B,R/N,N/W")
Probe(h,"four colors",{|| x:ColorSpec})
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC FUNCTION CellRow(nRow,nLeft,nRight)
LOCAL s := SaveScreen(nRow,nLeft,nRow,nRight), n, c := "", a := {}
FOR n := 1 TO Len(s) STEP 2
   c += SubStr(s,n,1)
   AAdd(a,Asc(SubStr(s,n+1,1)))
NEXT
RETURN {c,a}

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
