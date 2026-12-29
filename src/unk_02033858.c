#include "unk_02032844.h"

void sub_02033830(void) {
    if (_021D4124.state->status == 2) {
        while (TRUE) {}
    }
    if (!sub_02033108()) {
        sub_02032844(10);
    }
}

void sub_02033858(void) {
    int status = _021D4124.state->status;
    if (status == 1) {
        return;
    }
    if (status != 6 && status != 5 && status != 4) {
        sub_02032844(3);
        sub_02033830();
        return;
    }

    sub_02032844(3);
    switch (_021D4124.state->mode) {
    case 1:
    case 5:
        if (!sub_02033080()) {
            sub_02033830();
        }
        break;
    case 0:
    case 4:
        if (!sub_02032B0C()) {
            sub_02033830();
        }
        break;
    }
}

BOOL sub_020338D0(void) {
    sub_02032844(3);
    if (WM_End(sub_02033214) != WM_ERRCODE_OPERATING) {
        sub_02032844(9);
        return FALSE;
    }
    return TRUE;
}
