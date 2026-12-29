#include "unk_02032844.h"
#include "unk_02033AE0.h"
#include "unk_02037C94.h"

BOOL sub_0203373C(int mode, const WMBssDesc *parent) {
    if (sub_020340C4(sub_0203993C())) {
        WM_SetLifeTime(sub_02033664, 0xFFFF, 100, 5, 100);
    }
    _021D4124.state->mpRecvBufferSize = 512;
    _021D4124.state->mpSendBufferSize = 64;
    _021D4124.state->mode = mode;
    sub_02032844(3);
    if (mode == 1 || mode == 3 || mode == 5) {
        MI_CpuCopy8(parent, &_021D4124.state->parent, sizeof(WMBssDesc));
        DC_FlushRange(&_021D4124.state->parent, sizeof(WMBssDesc));
        DC_WaitWriteBufferEmpty();
        return sub_02032E9C();
    }
    return FALSE;
}
