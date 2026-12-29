#include "unk_020379A0.h"

#include "unk_02035900.h"

LinkSync *_021D414C;

void sub_020379A0(enum HeapID heapID) {
    if (_021D414C == NULL) {
        _021D414C = Heap_Alloc(heapID, sizeof(LinkSync));
        MI_CpuFill8(_021D414C, 0, sizeof(LinkSync));
    }

    for (int i = 0; i < 8; i++) {
        _021D414C->peerSync[i] = 0xFF;
    }
    _021D414C->completed = 0xFF;
    _021D414C->requested = 0xFF;
    _021D414C->pending = FALSE;
    _021D414C->retryComplete = FALSE;
}

void sub_020379F8(void) {
    Heap_Free(_021D414C);
    _021D414C = NULL;
}

BOOL sub_02037A10(void) {
    return _021D414C != NULL;
}

void sub_02037A24(int netId, int size, void *data, void *context) {
    u8 syncId = *(u8 *)data;

    if (sub_0203769C() == 0) {
        u8 message[2];
        message[0] = netId;
        message[1] = syncId;
        sub_02037184(LINK_SYNC_PEER, message);
        _021D414C->peerSync[netId] = syncId;
        for (int i = 0; i < 8; i++) {
            if (sub_020373B4(i) && syncId != _021D414C->peerSync[i]) {
                return;
            }
        }
        if (!sub_02037184(LINK_SYNC_COMPLETE, &syncId)) {
            _021D414C->retryComplete = TRUE;
        }
    }
}

void sub_02037A98(int netId, int size, void *data, void *context) {
    u8 *message = data;
    _021D414C->peerSync[message[0]] = message[1];
}

void sub_02037AAC(int netId, int size, void *data, void *context) {
    _021D414C->completed = *(u8 *)data;
}

void sub_02037AC0(u8 syncId) {
    _021D414C->requested = syncId;
    _021D414C->pending = TRUE;
}

void sub_02037ADC(void) {
    if (_021D414C == NULL) {
        return;
    }
    if (_021D414C->pending && sub_020376E0(LINK_SYNC_REQUEST, &_021D414C->requested)) {
        _021D414C->pending = FALSE;
    }
    if (_021D414C->retryComplete && sub_02037184(LINK_SYNC_COMPLETE, &_021D414C->peerSync[0])) {
        _021D414C->retryComplete = FALSE;
    }
}

BOOL sub_02037B38(u8 syncId) {
    if (_021D414C == NULL) {
        return TRUE;
    }
    return _021D414C->completed == syncId;
}

u8 sub_02037B5C(int netId) {
    return _021D414C->peerSync[netId];
}

void sub_02037B6C(int netId, int size, void *data, void *context) {
    u8 *message = data;
    _021D414C->messages[netId].type = message[0];
    _021D414C->messages[netId].value = message[1];
}

u32 sub_02037B88(void) {
    return sizeof(LinkSyncMessage);
}

void sub_02037B8C(u32 type, u8 value) {
    LinkSyncMessage message;
    message.type = type;
    message.value = value;
    sub_020376E0(LINK_SYNC_MESSAGE, &message);
}

s32 sub_02037BA0(s32 netId, s32 type) {
    if (_021D414C == NULL) {
        return -1;
    }
    if (_021D414C->messages[netId].type == type) {
        return _021D414C->messages[netId].value;
    }
    return -1;
}

void sub_02037BC8(void) {
    for (int i = 0; i < 8; i++) {
        MI_CpuFill8(&_021D414C->messages[i], 0, sizeof(LinkSyncMessage));
    }
}

void sub_02037BEC(void) {
    for (int i = 0; i < 8; i++) {
        _021D414C->received[i] = FALSE;
    }
}

BOOL sub_02037C0C(u32 netId, const void *data) {
    if (_021D414C != NULL) {
        MI_CpuCopy8(data, _021D414C->blocks[netId].data, sizeof(_021D414C->blocks[netId].data));
        sub_020376E0(LINK_SYNC_BLOCK, _021D414C->blocks[netId].data);
        return TRUE;
    }
    return FALSE;
}

u16 *sub_02037C44(s32 netId) {
    if (_021D414C->received[netId]) {
        return _021D414C->blocks[netId].data;
    }
    return NULL;
}

void sub_02037C68(int netId, int size, void *data, void *context) {
    _021D414C->received[netId] = TRUE;
    MI_CpuCopy8(data, _021D414C->blocks[netId].data, sizeof(_021D414C->blocks[netId].data));
}
