#include "unk_02032844.h"
#include "unk_02035900.h"

#define LINK_FRAME_CONTINUATION 1
#define LINK_FRAME_EMPTY        2
#define LINK_HOST_FRAME_TYPE    11
#define LINK_HOST_HEADER_SIZE   5
#define LINK_HOST_PAYLOAD_SIZE  (192 - LINK_HOST_HEADER_SIZE)

BOOL sub_02036E60(u8 *data) {
    LinkFrame frame;
    int size = sub_0203772C(sub_0203993C());
    // The original makes a second mode lookup for this unused result.
    sub_02033FC4(sub_0203993C());

    if (_021D4140.state->sendContinuation == 0) {
        data[0] = 0;
    } else {
        data[0] = LINK_FRAME_CONTINUATION;
    }
    if (sub_02035FF0() == 0) {
        sub_02036DA0(data);
    }
    _021D4140.state->sendContinuation = FALSE;

    if (sub_02033C50(&_021D4140.state->sendQueue)) {
        data[0] |= LINK_FRAME_EMPTY;
        // An empty queue can still carry input or a continuation flag.
        if (data[0] == LINK_FRAME_EMPTY) {
            return FALSE;
        }
    } else {
        frame.remaining = size - 1;
        frame.data = data + 1;
        if (sub_02033ECC(&_021D4140.state->sendQueue, &frame, TRUE) == FALSE) {
            _021D4140.state->sendContinuation = TRUE;
        }
        if (sub_02035FF0() == 1) {
            _021D4140.state->sendSequence++;
            data[0] |= (_021D4140.state->sendSequence << 4) & 0xF0;
        }
    }
    return TRUE;
}

void sub_02036F30(u8 *data) {
    LinkFrame frame;
    int connectedMask;

    data[0] = LINK_HOST_FRAME_TYPE;
    if (_021D4140.state->hostContinuation == 0) {
        data[1] = 0;
    } else {
        data[1] = LINK_FRAME_CONTINUATION;
    }
    connectedMask = sub_02033250();
    data[2] = connectedMask >> 8;
    data[3] = connectedMask;
    frame.remaining = LINK_HOST_PAYLOAD_SIZE;
    frame.data = data + LINK_HOST_HEADER_SIZE;
    if (sub_02033ECC(&_021D4140.state->hostQueue, &frame, FALSE)) {
        _021D4140.state->hostContinuation = FALSE;
        data[4] = LINK_HOST_PAYLOAD_SIZE - frame.remaining;
    } else {
        _021D4140.state->hostContinuation = TRUE;
        data[4] = LINK_HOST_PAYLOAD_SIZE;
    }
}

// The driver skips the send on multiples of a nonzero interval.
BOOL sub_02036FA8(void) {
    if (_021D4140.state->sendSkipInterval == 0) {
        return FALSE;
    }
    if (_021D4140.state->updateCounter % _021D4140.state->sendSkipInterval == 0) {
        return TRUE;
    }
    return FALSE;
}
