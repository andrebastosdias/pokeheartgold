#include "overlay_00_thumb.h"
#include "unk_02035900.h"

BOOL sub_020378CC(void) {
    if (sub_02034044(sub_0203993C())) {
        return ov00_021E7080();
    }
    return FALSE;
}

void sub_020378E4(int limit) {
    if (sub_02034044(sub_0203993C()) && _021D4140.state->limitPendingFrames != limit) {
        _021D4140.state->limitPendingFrames = limit;
        if (limit) {
            _021D4140.state->pendingHostFrames = 0;
            for (int i = 0; i < 8; i++) {
                _021D4140.state->pendingPeerFrames[i] = 0;
            }
        }
    }
}

void sub_02037930(BOOL enabled) {
    sub_020378E4(enabled);
    if (sub_02034044(sub_0203993C())) {
        if (enabled) {
            ov00_021E70CC(FALSE);
        } else {
            ov00_021E70CC(TRUE);
        }
    }
}

BOOL sub_02037958(void) {
    return _021D4140.state->directionTimer != 0;
}
