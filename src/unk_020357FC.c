#include "unk_02034B0C.h"

void sub_020357C4(const u8 *macAddress, int netId) {
    if (_021D4134.state != NULL) {
        GF_ASSERT(netId < 8);
        MI_CpuCopy8(macAddress, _021D4134.state->macAddress[netId], 6);
    }
}

BOOL sub_020357FC(void) {
    if (_021D4134.state != NULL) {
        return _021D4134.state->shutdownRequested;
    }
    return FALSE;
}

void sub_0203581C(void) {
    if (_021D4134.state != NULL) {
        _021D4134.state->shutdownRequested = TRUE;
    }
}
