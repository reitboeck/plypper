#define SAMPLE 42
#stdout early
#ifdef NOT_DEFINED
#error skipped
#endif
#error     stop "quoted" SAMPLE
#include "MSG.CH"
#stdout late
#error second ;
 error
PROCEDURE MAIN
RETURN
