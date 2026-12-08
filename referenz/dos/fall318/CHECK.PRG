#include "SET.CH"
PROCEDURE Main()
LOCAL h := FCreate("RESULT.TXT")
Emit(h,"initial",Set(_SET_DEBUG),NIL)
Emit(h,"debug on",AltD(1),Set(_SET_DEBUG))
Emit(h,"debug call",AltD(),Set(_SET_DEBUG))
Emit(h,"debug invalid",AltD(2),Set(_SET_DEBUG))
Emit(h,"debug nil",AltD(NIL),Set(_SET_DEBUG))
Emit(h,"debug false",AltD(.F.),Set(_SET_DEBUG))
Emit(h,"debug character",AltD("OFF"),Set(_SET_DEBUG))
Emit(h,"debug negative",AltD(-1),Set(_SET_DEBUG))
Emit(h,"debug fraction",AltD(0.75),Set(_SET_DEBUG))
Emit(h,"debug off",AltD(0),Set(_SET_DEBUG))
Emit(h,"debug call while off",AltD(),Set(_SET_DEBUG))
Emit(h,"set numeric on",Set(_SET_DEBUG,1),Set(_SET_DEBUG))
Emit(h,"set logical off",Set(_SET_DEBUG,.F.),Set(_SET_DEBUG))
Emit(h,"set character off",Set(_SET_DEBUG,"OFF"),Set(_SET_DEBUG))
Emit(h,"set numeric two",Set(_SET_DEBUG,2),Set(_SET_DEBUG))
Emit(h,"set numeric off",Set(_SET_DEBUG,0),Set(_SET_DEBUG))
Emit(h,"set negative",Set(_SET_DEBUG,-1),Set(_SET_DEBUG))
Emit(h,"set two while off",Set(_SET_DEBUG,2),Set(_SET_DEBUG))
Set(_SET_DEBUG,1)
Emit(h,"set negative while on",Set(_SET_DEBUG,-1),Set(_SET_DEBUG))
Emit(h,"set fraction",Set(_SET_DEBUG,0.75),Set(_SET_DEBUG))
Emit(h,"altd low word one",AltD(65537),Set(_SET_DEBUG))
Emit(h,"altd low word zero",AltD(65536),Set(_SET_DEBUG))
Emit(h,"set low word one",Set(_SET_DEBUG,65537),Set(_SET_DEBUG))
Emit(h,"set low word zero",Set(_SET_DEBUG,65536),Set(_SET_DEBUG))
Emit(h,"set nil",Set(_SET_DEBUG,NIL),Set(_SET_DEBUG))
FClose(h)
ErrorLevel(7)
RETURN

STATIC PROCEDURE Emit(out,label,first,second)
FWrite(out,label+"|"+Describe(first)+"|"+Describe(second)+Chr(13)+Chr(10))
RETURN

STATIC FUNCTION Describe(value)
LOCAL kind := ValType(value)
DO CASE
CASE kind == "N"
   RETURN kind+"/"+LTrim(Str(value,20,2))
CASE kind == "L"
   RETURN kind+"/"+IIf(value,"T","F")
ENDCASE
RETURN kind
