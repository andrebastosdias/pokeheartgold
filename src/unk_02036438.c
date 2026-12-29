#include "unk_02035900.h"

BOOL sub_02036438(int index) {
    int empty = 0;
    int frameSize = sub_0203772C(sub_0203993C());
    int count = sub_02033FC4(sub_0203993C()) + 1;
    for (int i = 0; i < count; i++) {
        sub_02033C28(&_021D4140.state->relayBuffers[i]);
        if (sub_020373B4(i)) {
            _021D4140.state->hostFrames[index][i * frameSize] = LINK_FRAME_NO_DATA;
        } else {
            empty++;
            _021D4140.state->hostFrames[index][i * frameSize] = LINK_FRAME_DISCONNECTED;
            continue;
        }
        sub_02033B4C(&_021D4140.state->relayBuffers[i], &_021D4140.state->hostFrames[index][i * frameSize], frameSize);
        if (_021D4140.state->hostFrames[index][i * frameSize] == LINK_FRAME_NO_DATA) {
            empty++;
        }
    }
    if (empty == count) {
        return FALSE;
    }
    return TRUE;
}
