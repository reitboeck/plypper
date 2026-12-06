#ifndef _BUTTON_DEFINED
#define _BUTTON_DEFINED

#define MENU_SEPARATOR          ( Chr(196) )
#define SEPARATOR_DOUBLE        ( Chr(204) + Chr(205) + Chr(185) )
#define SEPARATOR_SINGLE        ( Chr(195) + MENU_SEPARATOR + Chr(180) )
#define SEPARATOR_DOUBLE_SINGLE ( Chr(199) + MENU_SEPARATOR + Chr(182) )

#define HTNOWHERE      0
#define HTTOPLEFT     -1
#define HTTOP         -2
#define HTTOPRIGHT    -3
#define HTRIGHT       -4
#define HTBOTTOMRIGHT -5
#define HTBOTTOM      -6
#define HTBOTTOMLEFT  -7
#define HTLEFT        -8
#define HTBORDERFIRST -8
#define HTBORDERLAST  -1
#define HTCAPTION     -1025
#define HTCLIENT      -2049
#define HTSEPARATOR   -4098
#define HTMENU        -6145

#endif
