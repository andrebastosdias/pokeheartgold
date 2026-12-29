#include "unk_02032844.h"

BOOL sub_02033080(void) {
    sub_02032844(3);
    WMErrCode result = WM_EndMP(sub_020330A4);
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        return FALSE;
    }
    return TRUE;
}
