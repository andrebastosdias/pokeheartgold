#include "unk_02032844.h"

BOOL sub_02032874(void) {
    sub_02032844(3);
    WMErrCode result = WM_SetParentParameter(sub_020328A4, &_021D4124.state->parentParam);
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        sub_02032844(9);
        return FALSE;
    }
    return TRUE;
}
