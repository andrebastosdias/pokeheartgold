#include "overlay_00_thumb.h"
#include "sys_task_api.h"
#include "unk_02034354.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

BOOL sub_02036010(void) {
    return sub_02035FF0() == 1;
}

void sub_02036024(void) {
    BOOL cleanup = FALSE;
    if (_021D4140.state != NULL) {
        if (sub_02034044(sub_0203993C())) {
            ov00_021E6CB8();
            cleanup = TRUE;
        } else if (sub_0203507C()) {
            cleanup = TRUE;
        }
    }
    if (cleanup) {
        sub_020379F8();
        sub_020343E4();
        _021D4140.vblankSendPending = FALSE;
        SysTask_Destroy(_021D4140.state->vblankTask);
        _021D4140.state->vblankTask = NULL;
        Heap_Free(_021D4140.state->hostData);
        Heap_Free(_021D4140.state->receiveData);
        Heap_Free(_021D4140.state->peerData);
        Heap_Free(_021D4140.state->relayData);
        sub_02033F90(&_021D4140.state->hostQueue);
        sub_02033F90(&_021D4140.state->sendQueue);
        Heap_Free(_021D4140.allocation);
        _021D4140.state = NULL;
        _021D4140.allocation = NULL;
    }
}

BOOL sub_020360E4(int index) {
    return sub_02035218(index);
}
