PROCEDURE SecondModule(h)
WriteInfo(h,"other module",{ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1)})
LongProcedureName(h)
RETURN

STATIC PROCEDURE LongProcedureName(h)
WriteInfo(h,"static",{ProcName(),ProcLine(),ProcFile(),ProcName(1),ProcLine(1),ProcFile(1),ProcName(2),ProcLine(2),ProcFile(2)})
WriteInfo(h,"fractional",{ProcName(1.9),ProcLine(1.9),ProcFile(1.9)})
RETURN
