#include "unk_02034B0C.h"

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
