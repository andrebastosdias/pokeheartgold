#include "unk_02035900.h"

void sub_020367A8(u16 netId, const u8 *data, u16 size) {
    sub_020367B0(netId, data, size);
}

void sub_020367B0(u16 netId, const u8 *data, u16 size) {
    // The local driver also calls this routine for its own host frame.
    _021D4140.state->pendingHostFrames--;
    if (data == NULL) {
        return;
    }
    if (data[0] == LINK_HOST_FRAME_TYPE) {
        if (sub_02035FF0() == 1) {
            return;
        }
        data++;
    } else if (sub_02035FF0() == 0) {
        return;
    }
    if (_021D4140.state->waitForHostStart && (data[0] & LINK_FRAME_CONTINUATION)) {
        return;
    }
    _021D4140.state->waitForHostStart = FALSE;
    if (sub_02035FF0() == 1) {
        int frameSize = sub_0203772C(sub_0203993C());
        // Each peer has a fixed slot, even when disconnected.
        int count = sub_02033FC4(sub_0203993C()) + 1;
        for (int i = 0; i < count; i++) {
            if (data[0] == LINK_FRAME_DISCONNECTED) {
                _021D4140.state->connectedMask &= ~(1 << i);
            } else {
                _021D4140.state->connectedMask |= 1 << i;
            }
            if (data[0] == LINK_FRAME_DISCONNECTED) {
                data += frameSize;
                continue;
            }
            if (data[0] == LINK_FRAME_NO_DATA) {
                data += frameSize;
                continue;
            }
            if (_021D4140.state->waitForPeerStart[i] && (data[0] & LINK_FRAME_CONTINUATION)) {
                data += frameSize;
                continue;
            }
            data++;
            sub_02033AF0(&_021D4140.state->peerBuffers[i], data, frameSize - 1, 0x54C + i);
            data += frameSize - 1;
            _021D4140.state->waitForPeerStart[i] = FALSE;
        }
    } else {
        _021D4140.state->connectedMask = data[1];
        _021D4140.state->connectedMask <<= 8;
        _021D4140.state->connectedMask += data[2];
        sub_02033AF0(&_021D4140.state->hostBuffer, data + 4, data[3], 0x560);
    }
}

void sub_02036904(u16 netId, const u8 *data, u16 size) {
    sub_0203690C(netId, data, size);
}

void sub_0203690C(u16 netId, const u8 *data, u16 size) {
    _021D4140.state->pendingPeerFrames[netId]--;
    if (data == NULL) {
        return;
    }
    if (_021D4140.state->waitForPeerStart[netId] && (data[0] & LINK_FRAME_CONTINUATION)) {
        return;
    }
    _021D4140.state->waitForPeerStart[netId] = FALSE;
    if (sub_02035FF0() == 1) {
        int frameSize = sub_0203772C(sub_0203993C());
        sub_02033FC4(sub_0203993C());
        if (!(data[0] & LINK_FRAME_EMPTY)) {
            sub_02033AF0(&_021D4140.state->relayBuffers[netId], data, frameSize, 0x5A5);
        }
        _021D4140.state->peerFrameCount[netId]++;
    } else {
        sub_02036D14(data, netId);
        if (!(data[0] & LINK_FRAME_EMPTY)) {
            sub_02033AF0(&_021D4140.state->peerBuffers[netId], data + 1, 11, 0x5AE);
        }
    }
}

void sub_020369CC(u16 netId, const u8 *data, u16 size) {
    _021D4140.state->pendingPeerFrames[netId]--;
    if (data == NULL) {
        return;
    }
    if (_021D4140.state->waitForPeerStart[netId] && (data[0] & LINK_FRAME_CONTINUATION)) {
        return;
    }
    _021D4140.state->waitForPeerStart[netId] = FALSE;
    if (sub_02035FF0() == 1) {
        int frameSize = sub_0203772C(sub_0203993C());
        sub_02033FC4(sub_0203993C());
        if (data[0] == LINK_FRAME_DISCONNECTED) {
            _021D4140.state->connectedMask &= ~(1 << netId);
        } else {
            _021D4140.state->connectedMask |= 1 << netId;
        }
        // This path checks the entire header for the empty marker.
        if (data[0] == LINK_FRAME_DISCONNECTED || data[0] == LINK_FRAME_EMPTY || data[0] == LINK_FRAME_NO_DATA) {
            return;
        }
        if (_021D4140.state->waitForPeerStart[netId] && (data[0] & LINK_FRAME_CONTINUATION)) {
            return;
        }
        sub_02033AF0(&_021D4140.state->peerBuffers[netId], data + 1, frameSize - 1, 0x5E7);
        _021D4140.state->waitForPeerStart[netId] = FALSE;
    }
}
