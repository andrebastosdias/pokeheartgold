#include "unk_02032844.h"
#include "unk_02037C94.h"

BOOL sub_02032E9C(void) {
    u8 ssid[WM_SIZE_SSID];
    if ((u32)_021D4124.state->status - 4 <= 2) {
        return TRUE;
    }

    sub_02032844(3);
    // The original initializes only the mode and the three-byte tag.
    MI_CpuCopy8(_0210F8FC, &ssid[1], 3);
    ssid[0] = sub_0203993C();
    WMErrCode result = WM_StartConnect(sub_02032F0C, &_021D4124.state->parent, ssid);
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        return FALSE;
    }
    return TRUE;
}
