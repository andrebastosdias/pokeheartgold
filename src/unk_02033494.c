#include "unk_02032844.h"

s16 sub_02033494(u16 channelMask) {
    s16 i;
    s16 channel = 0;
    u16 count = 0;
    for (i = 0; i < 16; i++) {
        if (channelMask & (1 << i)) {
            channel = i + 1;
            count++;
        }
    }
    if (count <= 1) {
        return channel;
    }

    _021D4124.state->channelSeed = _021D4124.state->channelSeed * 69069 + 12345;
    u16 index = (count * (_021D4124.state->channelSeed & 0xFF)) >> 8;
    for (i = 0; i < 16; i++) {
        if (channelMask & 1) {
            if (index == 0) {
                return i + 1;
            }
            index--;
        }
        channelMask >>= 1;
    }
    return 0;
}

BOOL sub_02033528(void *work, int mode) {
    // Keep an already aligned work area at its current address.
    u32 offset = (u32)work << 27;
    offset >>= 27;
    if (offset != 0) {
        work = (u8 *)work + (32 - offset);
    }
    _021D4124.state = work;
    _021D4124.state->mpRecvBufferSize = 0;
    _021D4124.state->mpSendBufferSize = 0;
    _021D4124.state->receive = NULL;
    _021D4124.state->localId = 0;
    _021D4124.state->connectedMask = 1;
    _021D4124.state->errorCode = 0;
    _021D4124.state->status = 0;
    _021D4124.state->parentParam.userGameInfo = NULL;
    _021D4124.state->parentParam.userGameInfoLength = 0;
    _021D4124.state->unk_131C = 0;
    _021D4124.state->playerLimit = 8;
    _021D4124.state->unk_1335 = 0;
    _021D4124.state->unk_1342 = 0;
    if (!sub_020335D4(mode)) {
        return FALSE;
    }
    return TRUE;
}
