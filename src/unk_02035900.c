#include "unk_02035900.h"

#include "constants/comm_type.h"

#include "heap.h"
#include "sys_task_api.h"
#include "unk_02032844.h"
#include "unk_02034B0C.h"
#include "unk_020379A0.h"

LinkSendState _0210F900 = { LINK_SEND_IDLE, LINK_SEND_IDLE };
LinkComm _021D4140;

static BOOL sub_02035900(BOOL allocate, int size) {
    BOOL reuse = FALSE;
    _021D4140.vblankSendPending = FALSE;
    if (allocate) {
        int count = sub_02033FC4(sub_0203993C()) + 1;
        if (_021D4140.state != NULL) {
            return TRUE;
        }

        sub_020379A0(HEAP_ID_15);
        _021D4140.allocation = Heap_Alloc(HEAP_ID_15, sizeof(LinkCommState) + 32);
        // Advance to the next 32-byte boundary even for an aligned allocation.
        u32 address = (u32)_021D4140.allocation;
        _021D4140.state = (LinkCommState *)((32 - (address & 31)) + address);
        MI_CpuFill8(_021D4140.state, 0, sizeof(LinkCommState));

        if (sub_02034044(sub_0203993C())) {
            _021D4140.state->bufferSize = size * 2 + 64;
        } else {
            _021D4140.state->bufferSize = size + 64;
        }
        _021D4140.state->totalBufferSize = _021D4140.state->bufferSize * count;
        _021D4140.state->route = 0;
        _021D4140.state->unk6AE = 42;
        _021D4140.state->hostData = Heap_Alloc(HEAP_ID_15, _021D4140.state->bufferSize * 2);
        _021D4140.state->receiveData = Heap_Alloc(HEAP_ID_15, _021D4140.state->bufferSize);
        _021D4140.state->peerData = Heap_Alloc(HEAP_ID_15, _021D4140.state->totalBufferSize);
        _021D4140.state->relayData = Heap_Alloc(HEAP_ID_15, _021D4140.state->totalBufferSize);

        if (sub_0203993C() == COMM_TYPE_10) {
            sub_02033F44(&_021D4140.state->sendQueue, 100, &_021D4140.state->sendBuffer);
            sub_02033F44(&_021D4140.state->hostQueue, 800, &_021D4140.state->hostQueueBuffer);
        } else {
            sub_02033F44(&_021D4140.state->sendQueue, 20, &_021D4140.state->sendBuffer);
            sub_02033F44(&_021D4140.state->hostQueue, 280, &_021D4140.state->hostQueueBuffer);
        }
    } else {
        reuse = TRUE;
        GF_ASSERT(_021D4140.state != NULL);
    }

    _021D4140.state->connectedMask = 0;
    for (int i = 0; i < 4; i++) {
        _021D4140.state->seats[i] = 0xFF;
    }
    if (!reuse) {
        sub_02035DA4();
    }
    sub_0203778C(&_021D4140.state->inputRng);
    if (!reuse) {
        _021D4140.state->vblankTask = SysTask_CreateOnVBlankQueue(sub_020360EC, NULL, 0);
    }
    _021D4140.state->wifiReady = FALSE;
    return TRUE;
}

static void sub_02035AE0(void) {
    int i;
    int count = sub_02033FC4(sub_0203993C()) + 1;
    _021D4140.state->directionMode = 0;
    _021D4140.state->randomDirectionTimer = 0;

    MI_CpuFill8(_021D4140.state->peerData, 0, _021D4140.state->totalBufferSize);
    MI_CpuFill8(_021D4140.state->peerBuffers, 0, sizeof(_021D4140.state->peerBuffers));
    int size = _021D4140.state->totalBufferSize / count;
    for (i = 0; i < count; i++) {
        sub_02033AE0(&_021D4140.state->peerBuffers[i], _021D4140.state->peerData + i * size, size);
    }
    MI_CpuFill8(_021D4140.state->relayData, 0, _021D4140.state->totalBufferSize);
    MI_CpuFill8(_021D4140.state->relayBuffers, 0, sizeof(_021D4140.state->relayBuffers));
    for (i = 0; i < count; i++) {
        sub_02033AE0(&_021D4140.state->relayBuffers[i], _021D4140.state->relayData + i * size, size);
    }

    MI_CpuFill8(_021D4140.state->hostQueueData, 0, sizeof(_021D4140.state->hostQueueData));
    sub_02033AE0(&_021D4140.state->hostQueueBuffer, _021D4140.state->hostQueueData, sizeof(_021D4140.state->hostQueueData));
    // Both fills span two frames. The second extends into sendData, cleared below.
    MI_CpuFill8(_021D4140.state->hostFrames, LINK_PACKET_PADDING, sizeof(_021D4140.state->hostFrames));
    MI_CpuFill8((u8 *)_021D4140.state + offsetof(LinkCommState, hostFrames[1]), LINK_PACKET_PADDING, sizeof(_021D4140.state->hostFrames));

    MI_CpuFill8(_021D4140.state->sendData, 0, sizeof(_021D4140.state->sendData));
    sub_02033AE0(&_021D4140.state->sendBuffer, _021D4140.state->sendData, sizeof(_021D4140.state->sendData));
    MI_CpuFill8(_021D4140.state->sendFrames[0], LINK_PACKET_PADDING, 38);
    MI_CpuFill8(_021D4140.state->sendFrames[1], LINK_PACKET_PADDING, 38);
    _021D4140.state->sendFrames[0][0] = LINK_FRAME_DISCONNECTED;
    _021D4140.state->sendFrames[1][0] = LINK_FRAME_DISCONNECTED;

    MI_CpuFill8(_021D4140.state->hostData, 0, _021D4140.state->bufferSize * 2);
    sub_02033AE0(&_021D4140.state->hostBuffer, _021D4140.state->hostData, _021D4140.state->bufferSize * 2);
    _021D4140.state->sendContinuation = FALSE;
    _021D4140.state->hostContinuation = FALSE;
    for (i = 0; i < 8; i++) {
        _021D4140.state->peerFrameCount[i] = 0;
        _021D4140.state->waitForPeerStart[i] = TRUE;
        _021D4140.state->peerDirectionKeys[i] = 0;
        _021D4140.state->peerReceive[i].command = LINK_PACKET_PADDING;
        _021D4140.state->peerReceive[i].size = LINK_PACKET_VARIABLE_SIZE;
        _021D4140.state->peerReceive[i].destination = NULL;
        _021D4140.state->peerReceive[i].received = 0;
        _021D4140.state->pendingPeerFrames[i] = 0;
    }
    _021D4140.state->pendingHostFrames = 0;
    _021D4140.state->hostReceive.command = LINK_PACKET_PADDING;
    _021D4140.state->hostReceive.size = LINK_PACKET_VARIABLE_SIZE;
    _021D4140.state->hostReceive.destination = NULL;
    _021D4140.state->hostReceive.received = 0;
    _021D4140.state->waitForHostStart = TRUE;
    _021D4140.state->unk6B3 = 1;
    _021D4140.relayReady = FALSE;
    sub_02033F70(&_021D4140.state->sendQueue);
    sub_02033F70(&_021D4140.state->hostQueue);
    _021D4140.state->unk6B7 = 0;
}

void sub_02035DA4(void) {
    _021D4140.state->sendIndex = 0;
    _021D4140.state->hostIndex = 0;
    _021D4140.state->limitPendingFrames = TRUE;
    sub_02035AE0();
    _0210F900.host = LINK_SEND_IDLE;
    _0210F900.send = LINK_SEND_IDLE;
}

static void sub_02035DD8(void) {
    sub_02035AE0();
}

static void sub_02035DE0(int netId) {
    _021D4140.state->peerFrameCount[netId] = 0;
    _021D4140.state->waitForPeerStart[netId] = TRUE;
    _021D4140.state->pendingPeerFrames[netId] = 0;

    int count = sub_02033FC4(sub_0203993C()) + 1;
    int size = _021D4140.state->totalBufferSize / count;
    s32 offset = netId * size;
    sub_02033AE0(&_021D4140.state->relayBuffers[netId], _021D4140.state->relayData + offset, size);
    sub_02033AE0(&_021D4140.state->peerBuffers[netId], _021D4140.state->peerData + offset, size);
    _021D4140.state->peerReceive[netId].command = LINK_PACKET_PADDING;
    _021D4140.state->peerReceive[netId].size = LINK_PACKET_VARIABLE_SIZE;
    _021D4140.state->peerReceive[netId].destination = NULL;
    _021D4140.state->peerReceive[netId].received = 0;
}

void sub_02035E9C(void) {
    for (int i = 1; i < 8; i++) {
        if (!sub_020373B4(i) && !_021D4140.state->waitForPeerStart[i]) {
            sub_02035DE0(i);
        }
    }
}

static void sub_02035ED0(int netId) {
    sub_02035DE0(netId);
}

BOOL sub_02035ED8(BOOL allocate, int arg1, int size, int arg3) {
    BOOL result = TRUE;
    if (!sub_02034044(sub_0203993C())) {
        result = sub_02034EF0(allocate, arg1, arg3);
        sub_02033A90(sub_02035ED0);
    }
    sub_02035900(allocate, size);
    return result;
}

BOOL sub_02035F14(BOOL allocate, int arg1, int size) {
    BOOL result = TRUE;
    if (!sub_02034044(sub_0203993C())) {
        result = sub_02034F64(allocate, arg1);
    }
    sub_02035900(allocate, size);
    _0210F900.send = LINK_SEND_IDLE;
    return result;
}

void sub_02035F4C(void) {
    BOOL changed = FALSE;
    if (sub_0203769C() == 0) {
        if (_0210F900.host != LINK_SEND_IDLE) {
            return;
        }
    } else if (_0210F900.send != LINK_SEND_IDLE) {
        return;
    }

    if (_021D4140.state->route == 2) {
        _021D4140.state->route = 0;
        changed = TRUE;
    }
    if (_021D4140.state->route == 3) {
        _021D4140.state->route = 1;
        changed = TRUE;
    }
    if (changed) {
        sub_02035DD8();
    }
    sub_02037594();
}

void sub_02035FA8(int route) {
    int current = _021D4140.state->route;
    if (current == 0 && route == 1) {
        _021D4140.state->route = 3;
    } else if (current == 1 && route == 0) {
        _021D4140.state->route = 2;
    }
}

void sub_02035FD8(void) {
    sub_02035FA8(1);
}

void sub_02035FE4(void) {
    sub_02035FA8(0);
}
