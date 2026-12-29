#include "system.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

void sub_020360EC(SysTask *task, void *data) {
    if (_021D4140.vblankSendPending) {
        sub_02036AD8();
        if (sub_0203769C() == 0 && sub_020373B4(0)) {
            sub_02036508();
        }
        _021D4140.vblankSendPending = FALSE;
    }
}

static void sub_0203611C(void) {
    if (sub_020357FC()) {
        if (sub_0203769C() == 0) {
            // The host waits until all other peers have left.
            if (sub_0203567C() == 0) {
                sub_02036024();
            }
        } else {
            sub_02036024();
        }
    }
}

BOOL sub_02036144(void) {
    sub_0203817C();
    if (_021D4140.state != NULL) {
        if (!_021D4140.state->skipUpdate) {
            _021D4140.state->updateCounter++;
            _021D4140.vblankSendPending = FALSE;
            sub_02035F4C();

            _021D4140.state->inputKeys |= gSystem.heldKeys & 0x7FFF;
            sub_02036BE4();
            sub_02036298();
            _021D4140.state->inputKeys &= LINK_INPUT_ENABLED;

            if (sub_02035FF0() == 0) {
                sub_020372E4();
            }
            if (sub_0203769C() == 0 && sub_020373B4(0) && !sub_02034084(sub_0203993C())) {
                sub_0203667C();
            }
            if (sub_0203769C() == 0 || sub_02035FF0() == 1) {
                sub_02037334();
            }
            _021D4140.vblankSendPending = TRUE;
        }

        // Driver maintenance still runs when the frame update is skipped.
        sub_020355C8(_021D4140.state->connectedMask);
        if (sub_0203769C() == 0) {
            sub_02035E9C();
        }
        sub_0203611C();
    } else {
        sub_020355C8(0);
    }
    sub_02039A00(0);
    sub_02037ADC();
    return TRUE;
}
