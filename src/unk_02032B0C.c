#include "unk_02032844.h"

BOOL sub_02032B0C(void) {
    sub_02032844(3);
    WMErrCode result = WM_EndMP(sub_02032B30);
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        return FALSE;
    }
    return TRUE;
}
