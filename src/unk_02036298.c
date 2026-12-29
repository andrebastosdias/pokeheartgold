#include "overlay_00_thumb.h"
#include "unk_02032844.h"
#include "unk_02035900.h"

void sub_02036298(void) {
    if (sub_02034084(sub_0203993C())) {
        if (_021D4140.state->wifiReady) {
            if (_021D4140.state->limitPendingFrames) {
                if (!sub_02036630()) {
                    return;
                }
                if (_0210F900.send == LINK_SEND_IDLE) {
                    sub_02036E60(_021D4140.state->sendFrames[0]);
                    _0210F900.send = 2;
                }
            } else if (_0210F900.send == LINK_SEND_IDLE) {
                if (!sub_02036E60(_021D4140.state->sendFrames[0])) {
                    return;
                }
                _0210F900.send = 2;
            }
            if (sub_02036FA8()) {
                return;
            }
            if (ov00_021E60E8(_021D4140.state->sendFrames[0], 38)) {
                int count = sub_02033FC4(sub_0203993C()) + 1;
                for (int i = 0; i < count; i++) {
                    if (sub_020373B4(i)) {
                        _021D4140.state->pendingPeerFrames[i]++;
                    }
                }
                _0210F900.send = LINK_SEND_IDLE;
            }
        }
    } else if (sub_02034044(sub_0203993C())) {
        if (!_021D4140.state->wifiReady) {
            return;
        }
        if (_021D4140.state->limitPendingFrames) {
            if (_021D4140.state->pendingHostFrames > 3) {
                return;
            }
            if (_0210F900.send == LINK_SEND_IDLE) {
                sub_02036E60(_021D4140.state->sendFrames[0]);
                _0210F900.send = 2;
            }
        } else if (_0210F900.send == LINK_SEND_IDLE) {
            if (!sub_02036E60(_021D4140.state->sendFrames[0])) {
                return;
            }
            _0210F900.send = 2;
        }
        if (sub_02036FA8()) {
            return;
        }
        if (ov00_021E5F84(_021D4140.state->sendFrames[0], 38)) {
            _0210F900.send = LINK_SEND_IDLE;
            _021D4140.state->pendingHostFrames++;
        }
    } else {
        if (sub_02033298() != 4 || !sub_020373B4(sub_0203769C())) {
            return;
        }
        if (_0210F900.send == LINK_SEND_IDLE && _021D4140.state->pendingHostFrames <= 3) {
            sub_02036E60(_021D4140.state->sendFrames[_021D4140.state->sendIndex]);
            sub_02036E60(_021D4140.state->sendFrames[1 - _021D4140.state->sendIndex]);
            _0210F900.send = 0;
        }
        sub_02036AD8();
    }
}
