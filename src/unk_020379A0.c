#include "unk_020379A0.h"

#include "unk_02035900.h"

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
