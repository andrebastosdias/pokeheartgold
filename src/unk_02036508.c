#include "overlay_00_thumb.h"
#include "unk_02032844.h"
#include "unk_02035900.h"

void sub_02036508(void) {
    if (_021D4140.state == NULL || sub_02034044(sub_0203993C())) {
        return;
    }
    sub_0203772C(sub_0203993C());
    int count = sub_02033FC4(sub_0203993C()) + 1;
    if (_0210F900.host != 2 && _0210F900.host != 0) {
        return;
    }
    _0210F900.host++;
    if (sub_02035FF0() == 1 && !_021D4140.relayReady) {
        // Keep the assembled relay frame if the send needs a retry.
        sub_02036438(_021D4140.state->hostIndex);
        _021D4140.relayReady = TRUE;
    }
    if (sub_02033298() == 4) {
        if (!sub_02033800(_021D4140.state->hostFrames[_021D4140.state->hostIndex], 192, 14, sub_02036ABC)) {
            _0210F900.host--;
        }
    }
    if (_0210F900.host == 1 || _0210F900.host == 3) {
        _021D4140.relayReady = FALSE;
        for (int i = 0; i < count; i++) {
            if (sub_020373B4(i)) {
                _021D4140.state->pendingPeerFrames[i]++;
            }
        }
        sub_020367B0(0, _021D4140.state->hostFrames[_021D4140.state->hostIndex], 192);
        _021D4140.state->hostIndex = 1 - _021D4140.state->hostIndex;
    }
    if (sub_02033298() != 4) {
        _0210F900.host++;
    }
}

BOOL sub_02036630(void) {
    int count = sub_02033FC4(sub_0203993C()) + 1;
    for (int i = 1; i < count; i++) {
        if (sub_020373B4(i) && _021D4140.state->pendingPeerFrames[i] > 3) {
            return FALSE;
        }
    }
    return TRUE;
}

void sub_0203667C(void) {
    int count = sub_02033FC4(sub_0203993C()) + 1;
    if (sub_02034044(sub_0203993C())) {
        if (!sub_020373B4(0)) {
            return;
        }
        if (_021D4140.state->limitPendingFrames) {
            if (!sub_02036630()) {
                return;
            }
            if (_0210F900.host == LINK_SEND_IDLE) {
                if (sub_02035FF0() == 1) {
                    sub_02036438(0);
                }
                _0210F900.host = 2;
            }
        } else {
            if (_0210F900.host == LINK_SEND_IDLE && sub_02035FF0() == 1) {
                if (!sub_02036438(0)) {
                    return;
                }
            }
            _0210F900.host = 2;
        }
        if (ov00_021E602C(_021D4140.state->hostFrames[0], 192)) {
            _0210F900.host = LINK_SEND_IDLE;
            for (int i = 0; i < count; i++) {
                if (sub_020373B4(i)) {
                    _021D4140.state->pendingPeerFrames[i]++;
                }
            }
        }
    } else {
        if (sub_02033298() != 4 || _0210F900.host != LINK_SEND_IDLE || !sub_02036630()) {
            return;
        }
        if (sub_02035FF0() == 0) {
            sub_02036F30(_021D4140.state->hostFrames[_021D4140.state->hostIndex]);
            sub_02036F30(_021D4140.state->hostFrames[1 - _021D4140.state->hostIndex]);
        }
        _0210F900.host = 0;
        sub_02036508();
    }
}
