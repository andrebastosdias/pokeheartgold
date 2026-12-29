#include "unk_02032844.h"

void sub_02033240(void *data, u16 size) {
    _021D4124.state->parentParam.userGameInfo = data;
    _021D4124.state->parentParam.userGameInfoLength = size;
}

u16 sub_02033250(void) {
    return _021D4124.state->connectedMask;
}
