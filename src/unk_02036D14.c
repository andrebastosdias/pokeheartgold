#include "unk_02035900.h"

#define LINK_INPUT_DIRECTION   0x10
#define LINK_INPUT_UP          0x00
#define LINK_INPUT_DOWN        0x04
#define LINK_INPUT_LEFT        0x08
#define LINK_INPUT_RIGHT       0x0C
#define LINK_INPUT_DIR_MASK    0x0C
#define LINK_INPUT_SPEED_SHIFT 5

int sub_02036D14(const u8 *data, int netId) {
    _021D4140.state->peerDirectionKeys[netId] = 0;
    if ((data[0] & LINK_INPUT_DIRECTION) == LINK_INPUT_DIRECTION) {
        u8 direction = data[0] & LINK_INPUT_DIR_MASK;
        if (direction == LINK_INPUT_UP) {
            _021D4140.state->peerDirectionKeys[netId] |= PAD_KEY_UP;
        } else if (direction == LINK_INPUT_DOWN) {
            _021D4140.state->peerDirectionKeys[netId] |= PAD_KEY_DOWN;
        } else if (direction == LINK_INPUT_LEFT) {
            _021D4140.state->peerDirectionKeys[netId] |= PAD_KEY_LEFT;
        } else if (direction == LINK_INPUT_RIGHT) {
            _021D4140.state->peerDirectionKeys[netId] |= PAD_KEY_RIGHT;
        }
        _021D4140.state->peerMoveSpeed[netId] = (data[0] >> LINK_INPUT_SPEED_SHIFT) & 7;
    }
    return 1;
}

int sub_02036DA0(u8 *data) {
    if (_021D4140.state->suppressInput) {
        return 0;
    }
    if (sub_0203751C() == 0) {
        return 0;
    }
    if (_021D4140.state->directionTimer != 0) {
        _021D4140.state->directionTimer--;
    }

    if (_021D4140.state->inputKeys & PAD_KEY_UP) {
        data[0] |= LINK_INPUT_DIRECTION | LINK_INPUT_UP;
        _021D4140.state->directionTimer = 8;
    } else if (_021D4140.state->inputKeys & PAD_KEY_DOWN) {
        data[0] |= LINK_INPUT_DIRECTION | LINK_INPUT_DOWN;
        _021D4140.state->directionTimer = 8;
    } else if (_021D4140.state->inputKeys & PAD_KEY_LEFT) {
        data[0] |= LINK_INPUT_DIRECTION | LINK_INPUT_LEFT;
        _021D4140.state->directionTimer = 8;
    } else if (_021D4140.state->inputKeys & PAD_KEY_RIGHT) {
        data[0] |= LINK_INPUT_DIRECTION | LINK_INPUT_RIGHT;
        _021D4140.state->directionTimer = 8;
    }
    data[0] |= _021D4140.state->moveSpeed << LINK_INPUT_SPEED_SHIFT;
    return 0;
}
