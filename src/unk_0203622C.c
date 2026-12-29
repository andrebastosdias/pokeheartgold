#include "unk_02034B0C.h"
#include "unk_02035900.h"

void sub_0203622C(void) {
    u8 pending = _021D4140.vblankSendPending;
    _021D4140.vblankSendPending = FALSE;
    if (_021D4140.state != NULL) {
        sub_02035DA4();
    }
    _021D4140.vblankSendPending = pending;
}

void sub_0203624C(void) {
    u8 pending = _021D4140.vblankSendPending;
    _021D4140.vblankSendPending = FALSE;
    if (_021D4140.state != NULL) {
        _021D4140.state->route = 1;
        sub_02035DA4();
    }
    _021D4140.vblankSendPending = pending;
}

void sub_02036274(void) {
    u8 pending = _021D4140.vblankSendPending;
    _021D4140.vblankSendPending = FALSE;
    if (_021D4140.state != NULL) {
        sub_02035DA4();
        sub_02034E2C();
    }
    _021D4140.vblankSendPending = pending;
}
