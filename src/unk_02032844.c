#include "unk_02032844.h"

void sub_02032844(int status) {
    _021D4124.state->status = status;
}

void sub_02032858(int error) {
    LinkWirelessState *state = _021D4124.state;

    // Status 9 or 10 preserves the previous error.
    if ((u32)state->status - 9 > 1) {
        state->errorCode = error;
    }
}
