#define SAMPLE 42
#ifdef NEVER_DEFINED
#stdout SKIPPED stdout
#error SKIPPED error
#else
    #stdout    text "quoted" SAMPLE
#stdout first ;
 second
#stdout
#endif
PROCEDURE MAIN
LOCAL f := FCreate("RESULT.TXT")
FClose(f)
ErrorLevel(7)
RETURN
