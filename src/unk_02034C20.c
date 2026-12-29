#include "constants/comm_type.h"

#include "unk_02033AE0.h"
#include "unk_02034B0C.h"
#include "unk_02037C94.h"

BOOL sub_02034BF8(const u8 *a, const u8 *b, int size) {
    for (int i = 0; i < size; i++) {
        if (*a != *b) {
            return FALSE;
        }
        a++;
        b++;
    }
    return TRUE;
}

void sub_02034C20(WMBssDesc *parent) {
    LinkGameInfo *info;
    int mode = sub_0203993C();
    int subMode = sub_02039954();
    info = (LinkGameInfo *)parent->gameInfo.userGameInfo;
    if (mode != COMM_TYPE_14 && !(sub_0203401C(info->mode) && sub_0203401C(mode))) {
        if (info->payload.player.unk_54 && info->mode == COMM_TYPE_10) {
            return;
        }
        if (info->mode != mode) {
            return;
        }
    }
    if (mode != COMM_TYPE_14 && info->subMode != subMode) {
        return;
    }
    MI_CpuCopy8(parent, &_021D4134.state->scanResult, sizeof(WMBssDesc));
    _021D4134.state->scanPending = TRUE;
}

void sub_02034C94(void) {
    WMBssDesc *result = &_021D4134.state->scanResult;
    if (!_021D4134.state->scanPending) {
        return;
    }
    _021D4134.state->scanPending = FALSE;
    for (int i = 0; i < 16; i++) {
        if (_021D4134.state->scanTimers[i] != 0 && sub_02034BF8(_021D4134.state->parents[i].bssid, result->bssid, WM_SIZE_BSSID)) {
            _021D4134.state->scanTimers[i] = 300;
            MI_CpuCopy8(result, &_021D4134.state->parents[i], sizeof(WMBssDesc));
            return;
        }
    }

    int i;
    for (i = 0; i < 16; i++) {
        if (_021D4134.state->scanTimers[i] == 0) {
            break;
        }
    }
    if (i < 16) {
        _021D4134.state->scanTimers[i] = 300;
        MI_CpuCopy8(result, &_021D4134.state->parents[i], sizeof(WMBssDesc));
        _021D4134.state->scanChanged = TRUE;
    }
}
