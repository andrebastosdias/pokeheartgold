#include "heap.h"
#include "unk_02032844.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"

void sub_02034DF0(int mode) {
    _021D4134.state->unk_D70 = 0;
    u8 *work = _021D4134.state->wirelessAllocation;
    // Advance to the next cache line even when already aligned.
    sub_02033528(work + (32 - ((u32)work & 31)), mode);
    sub_02033234(_021D4134.state->ggid);
}

void sub_02034E2C(void) {
    for (int i = 0; i < 16; i++) {
        _021D4134.state->scanTimers[i] = 0;
    }
    MI_CpuFill8(_021D4134.state->parents, 0, sizeof(_021D4134.state->parents));
}

static void sub_02034E64(BOOL renewTgid) {
    _021D4134.state->renewTgid = renewTgid;
}

static void sub_02034E8C(void) {
    _021D4134.state->scanChanged = FALSE;
    _021D4134.state->error = FALSE;
    _021D4134.state->errorIfHostAlone = FALSE;
    _021D4134.state->shutdown = LINK_LOCAL_ACTIVE;
    _021D4134.state->shutdownRequested = FALSE;
    _021D4134.state->resetStep = 0;
    _021D4134.state->portRegistered = FALSE;
}

BOOL sub_02034EF0(BOOL allocate, int renewTgid, int entryFlag) {
    sub_02034E8C();
    sub_02034E64(renewTgid);
    sub_02033A68();
    if (!_021D4134.state->portRegistered) {
        sub_020337D0(sub_02036904, 14);
        _021D4134.state->portRegistered = TRUE;
    }
    _021D4134.state->entryFlag = entryFlag;
    if (sub_02033298() == 1 && sub_020332C0()) {
        return TRUE;
    }
    return FALSE;
}

BOOL sub_02034F64(BOOL allocate, int clearScan) {
    sub_02034E8C();
    if (clearScan) {
        sub_02034E2C();
    }
    if (!_021D4134.state->portRegistered) {
        sub_020337D0(sub_020367A8, 14);
        _021D4134.state->portRegistered = TRUE;
    }
    if (sub_02033298() == 1) {
        u8 bssid[6] = { 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF };
        if (sub_02032C1C(sub_02034C20, bssid, 0)) {
            return TRUE;
        }
    }
    return FALSE;
}

int sub_02034FE8(void) {
    if (_021D4134.state == NULL) {
        return TRUE;
    }
    switch (_021D4134.state->resetStep) {
    case 0:
        if (sub_02033990()) {
            sub_02032E24();
            _021D4134.state->resetStep = 1;
        } else if (!sub_0203393C()) {
            sub_02033858();
            _021D4134.state->resetStep = 2;
        }
        break;
    case 1:
        if (!sub_0203393C()) {
            sub_02033858();
            _021D4134.state->resetStep = 2;
        }
        break;
    case 2:
        if (sub_02033920()) {
            return TRUE;
        }
        if (sub_02033958()) {
            _021D4134.state->resetStep = 1;
        }
        break;
    }
    return FALSE;
}

BOOL sub_0203507C(void) {
    if (_021D4134.state != NULL && _021D4134.state->shutdown == LINK_LOCAL_ACTIVE) {
        _021D4134.state->shutdown = LINK_LOCAL_STOP_AND_FREE;
        sub_02033858();
        return TRUE;
    }
    return FALSE;
}

void sub_020350A8(int stop) {
    if (_021D4134.state != NULL) {
        if (stop) {
            _021D4134.state->shutdown = LINK_LOCAL_STOP_AND_KEEP;
        } else {
            _021D4134.state->shutdown = LINK_LOCAL_ACTIVE;
            sub_02034DF0(1);
        }
    }
}

void sub_020350D4(void) {
    Heap_Free(_021D4134.state->ruleset);
    Heap_Free(_021D4134.state->wirelessAllocation);
    Heap_Free(_021D4134.state->gameInfoAllocation);
    Heap_Free(_021D4134.state);
    _021D4134.state = NULL;
}
