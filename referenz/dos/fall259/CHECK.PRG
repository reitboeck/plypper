#include "GETEXIT.CH"
#define K_RIGHT 4
#define K_LEFT 19
#define K_CTRL_RIGHT 2
#define K_CTRL_LEFT 26
#define K_END 6
#define K_HOME 1
#define K_INS 22
#define K_DEL 7
#define K_BS 8
#define K_ESC 27
#define K_UP 5
#define K_SH_TAB 271
#define K_DOWN 24
#define K_TAB 9
#define K_ENTER 13
#define K_PGUP 18
#define K_PGDN 3
#define K_CTRL_HOME 29
#define K_CTRL_END 23
#define K_CTRL_U 21
#define K_CTRL_T 20
#define K_CTRL_Y 25
#define K_CTRL_BS 127
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT"), GetList := {}, o, cData := "ab cd ", cShort := "a"
LOCAL saved := ErrorBlock({|err| Break(err)})
SET SCOREBOARD OFF
SET CONFIRM ON
SET ESCAPE ON
ReadInsert(.F.)
@ 2,10 GET cData
@ 4,10 GET cShort
ReadKill(.F.)
o := GetList[1]
KeyState(h,"before focus",o)
Probe(h,"unfocused key",{|| GetApplyKey(o,Asc("r"))})
o:SetFocus()
KeyState(h,"initial focus",o)
Key(h,"overstrike",o,Asc("x"))
Key(h,"right",o,K_RIGHT)
Key(h,"left",o,K_LEFT)
Key(h,"word right",o,K_CTRL_RIGHT)
Key(h,"word left",o,K_CTRL_LEFT)
Key(h,"end",o,K_END)
Key(h,"home",o,K_HOME)
Key(h,"toggle insert",o,K_INS)
Key(h,"insert",o,Asc("Q"))
Key(h,"delete",o,K_DEL)
Key(h,"backspace",o,K_BS)
Key(h,"undo control",o,K_CTRL_U)
Key(h,"edited again",o,Asc("m"))
Key(h,"undo escape",o,K_ESC)
SET ESCAPE OFF
Key(h,"escape disabled",o,K_ESC)
SET ESCAPE ON
Key(h,"up",o,K_UP)
Key(h,"shift tab",o,K_SH_TAB)
Key(h,"down",o,K_DOWN)
Key(h,"tab",o,K_TAB)
Key(h,"enter",o,K_ENTER)
Key(h,"page up",o,K_PGUP)
Key(h,"page down",o,K_PGDN)
Key(h,"control home",o,K_CTRL_HOME)
Key(h,"control end",o,K_CTRL_END)
Key(h,"unknown key",o,-90)
Key(h,"delete word right",o,K_CTRL_T)
Key(h,"undo word delete",o,K_CTRL_U)
Key(h,"cursor end again",o,K_END)
Key(h,"delete word left",o,K_CTRL_BS)
Key(h,"delete to end",o,K_CTRL_Y)
GetApplyKe(o,K_HOME)
Key(h,"CP437 byte",o,132)
Probe(h,"invalid get",{|| GetApplyKey(NIL,K_RIGHT)})
o:KillFocus()
o := GetList[2]
o:SetFocus()
ReadInsert(.F.)
Key(h,"full with confirm",o,Asc("z"))
SET CONFIRM OFF
Key(h,"full without confirm",o,Asc("w"))
Probe(h,"still bound",{|| cShort})
o:KillFocus()
ErrorBlock(saved)
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Key(h,cLabel,o,nKey)
   o:ExitState := GE_NOEXIT
   GetApplyKey(o,nKey)
   KeyState(h,cLabel,o)
RETURN

STATIC PROCEDURE KeyState(h,cLabel,o)
   Probe(h,cLabel,{|| {o:Pos,o:Buffer,o:Changed,o:TypeOut,o:ExitState,ReadInsert(),o:VarGet()}})
RETURN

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
