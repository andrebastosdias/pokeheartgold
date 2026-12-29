#include "unk_02035900.h"

void sub_02037498(int speed) {
    _021D4140.state->moveSpeed = speed;
}

u8 sub_020374AC(int netId) {
    return _021D4140.state->peerMoveSpeed[netId];
}

u16 sub_020374C0(int netId) {
    if (_021D4140.state == NULL) {
        return 0;
    }
    u16 keys = _021D4140.state->peerDirectionKeys[netId];
    _021D4140.state->peerDirectionKeys[netId] = 0;
    return keys;
}

void sub_020374E4(void) {
    if (_021D4140.state != NULL) {
        _021D4140.state->inputKeys |= LINK_INPUT_ENABLED;
    }
}

void sub_02037504(void) {
    if (_021D4140.state != NULL) {
        _021D4140.state->inputKeys = 0;
    }
}
