#include "unk_02032844.h"
#include "unk_02035900.h"

static void sub_02036AA0(BOOL success) {
    if (success) {
        _0210F900.send++;
    } else {
        GF_ASSERT(FALSE);
    }
}

void sub_02036ABC(BOOL success) {
    if (success) {
        _0210F900.host++;
    } else {
        GF_ASSERT(FALSE);
    }
}

void sub_02036AD8(void) {
    if (_021D4140.state == NULL || sub_02034044(sub_0203993C())) {
        return;
    }
    int size = sub_0203772C(sub_0203993C());
    sub_02033FC4(sub_0203993C());
    if (sub_02033298() != 4) {
        return;
    }
    if (!sub_020373B4(sub_0203769C())) {
        sub_0203769C();
        return;
    }
    if (_0210F900.send != 2 && _0210F900.send != 0) {
        return;
    }
    if (sub_0203769C() != 0) {
        _0210F900.send++;
        if (!sub_02033800(_021D4140.state->sendFrames[_021D4140.state->sendIndex], size, 14, sub_02036AA0)) {
            _0210F900.send--;
            return;
        }
        _021D4140.state->sendIndex = 1 - _021D4140.state->sendIndex;
        _021D4140.state->pendingHostFrames++;
    } else if (sub_02033250() & 0xFFFE) {
        _0210F900.send++;
        // The host processes its own peer frame locally.
        sub_02036AA0(TRUE);
        sub_0203690C(0, _021D4140.state->sendFrames[_021D4140.state->sendIndex], size);
        _021D4140.state->sendIndex = 1 - _021D4140.state->sendIndex;
        _021D4140.state->pendingHostFrames++;
    }
}
