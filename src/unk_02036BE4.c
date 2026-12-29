#include "unk_02035900.h"

#define LINK_DIRECTION_REVERSE 2

void sub_02036BE4(void) {
    u16 direction = 0;

    if (_021D4140.state->directionMode == 0 || !(_021D4140.state->inputKeys & PAD_PLUS_KEY_MASK)) {
        return;
    }

    if (_021D4140.state->directionMode == LINK_DIRECTION_REVERSE) {
        if (_021D4140.state->inputKeys & PAD_KEY_LEFT) {
            direction |= PAD_KEY_RIGHT;
        }
        if (_021D4140.state->inputKeys & PAD_KEY_RIGHT) {
            direction |= PAD_KEY_LEFT;
        }
        if (_021D4140.state->inputKeys & PAD_KEY_UP) {
            direction |= PAD_KEY_DOWN;
        }
        if (_021D4140.state->inputKeys & PAD_KEY_DOWN) {
            direction |= PAD_KEY_UP;
        }
    } else if (_021D4140.state->randomDirectionKeys != 0) {
        // A zero timer still allows one more use of the saved direction.
        direction = _021D4140.state->randomDirectionKeys;
        _021D4140.state->randomDirectionTimer--;
        if (_021D4140.state->randomDirectionTimer < 0) {
            _021D4140.state->randomDirectionKeys = 0;
        }
    } else {
        switch (MATH_Rand32(&_021D4140.state->inputRng, 4)) {
        case 0:
            direction = PAD_KEY_LEFT;
            break;
        case 1:
            direction = PAD_KEY_RIGHT;
            break;
        case 2:
            direction = PAD_KEY_UP;
            break;
        case 3:
            direction = PAD_KEY_DOWN;
            break;
        }

        s8 *timer = &_021D4140.state->randomDirectionTimer;
        *timer = MATH_Rand32(&_021D4140.state->inputRng, 16);
        _021D4140.state->randomDirectionKeys = direction;
    }

    _021D4140.state->inputKeys &= ~PAD_PLUS_KEY_MASK;
    _021D4140.state->inputKeys += direction;
}
