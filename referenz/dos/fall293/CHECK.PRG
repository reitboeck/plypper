PROCEDURE Main()
LOCAL GetList := {}, h := FCreate("RESULT.TXT"), lCheck := .T., lPush := .F., nChoice := 1
LOCAL aOptions := {RadioButto(10,8,"&Red","R"),RadioButto(11,8,"&Green","B")}
LOCAL oCheck, oPush, oGroup, oError, saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
CLS
BEGIN SEQUENCE
   @ 2,8 GET lCheck CHECKBOX CAPTION "&Check" STYLE "{X.}" MESSAGE "default" ;
      STATE {|| Emit(h,"check state",lCheck)} ;
      GUISEND Message := "via GUISEND" SEND Control:Message := "via SEND"
   oCheck := ATail(GetList)
   @ 5,8 GET lPush PUSHBUTTON CAPTION "&Run" COLOR "R/N,W+/B,G/N,G+/N" ;
      STATE {|| Emit(h,"push state",lPush)} SEND VarPut(.T.) GUISEND Cargo := "push cargo"
   oPush := ATail(GetList)
   @ 9,5,13,24 GET nChoice RADIOGROUP aOptions CAPTION "&Choice" STYLE "[+ ]" ;
      SEND PostBlock := {|| PassRadio(h,nChoice)} GUISEND GetItem(2):Caption := "&Blue"
   oGroup := ATail(GetList)
   State(h,"before",oCheck,oPush,oGroup)
   KEYBOARD " "+Chr(9)+Chr(13)+Chr(9)+Chr(24)+Chr(13)
   READ SAVE
   State(h,"after",oCheck,oPush,oGroup)
   Emit(h,"read",{Updated(),Len(GetList),oCheck:ExitState,oPush:ExitState,oGroup:ExitState})
   SingleClauses(h)
RECOVER USING oError
   Emit(h,"unexpected",{oError:Subsystem,oError:Operation,oError:SubCode})
END SEQUENCE
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE SingleClauses(h)
LOCAL GetList := {}, lCheck := .F., nChoice := 1
LOCAL aOptions := {RadioButto(19,8,"Red"),RadioButto(20,8,"Blue")}, oControl
@ 16,8 GET lCheck CHECKBOX SEND Control:Cargo := "GET only"
oControl := ATail(GetList):Control
Emit(h,"only SEND",{oControl:Cargo,oControl:Buffer})
@ 18,5,21,24 GET nChoice RADIOGROUP aOptions GUISEND SetStyle("[+ ]")
oControl := ATail(GetList):Control
Emit(h,"only GUISEND",{oControl:GetItem(1):Style,oControl:GetItem(2):Style,Cells(19,8,14)})
RETURN

STATIC FUNCTION PassRadio(h,nChoice)
Emit(h,"radio VALID",nChoice)
RETURN .T.

STATIC PROCEDURE State(h,cLabel,oCheck,oPush,oGroup)
LOCAL oC, oP, oR
oC := oCheck:Control
oP := oPush:Control
oR := oGroup:Control
Emit(h,cLabel+" checkbox",{oCheck:VarGet(),oC:ClassName(),oC:Buffer,oC:Message,oC:Style,Cells(2,8,15)})
Emit(h,cLabel+" pushbutton",{oPush:VarGet(),oP:ClassName(),oP:Buffer,oP:Cargo,oP:ColorSpec,Cells(5,8,14)})
Emit(h,cLabel+" radiogroup",{oGroup:VarGet(),oR:ClassName(),oR:Value,oR:Buffer,ValType(oGroup:PostBlock),;
    oR:GetItem(2):Caption,oR:GetItem(1):Style,oR:GetItem(2):Style,Cells(11,8,16)})
RETURN

STATIC FUNCTION Cells(nRow,nLeft,nRight)
LOCAL cRaw := SaveScreen(nRow,nLeft,nRow,nRight), cText := "", cDigits := "0123456789ABCDEF", n, b
FOR n := 1 TO Len(cRaw)
   b := Asc(SubStr(cRaw,n,1))
   cText += SubStr(cDigits,Int(b/16)+1,1)+SubStr(cDigits,b%16+1,1)
NEXT
RETURN cText

STATIC PROCEDURE Emit(h,cLabel,xValue)
FWrite(h,cLabel+"|"+Describe(xValue)+Chr(13)+Chr(10))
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
