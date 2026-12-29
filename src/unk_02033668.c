#include "unk_02032844.h"
#include "unk_02033AE0.h"
#include "unk_02037C94.h"

void sub_02033664(void *arg) {
}

BOOL sub_02033668(int mode, u16 tgid, u16 channel, u32 maxEntry, u16 beaconPeriod, BOOL entryFlag) {
    if (sub_020340C4(sub_0203993C())) {
        WM_SetLifeTime(sub_02033664, 0xFFFF, 100, 5, 100);
    }
    _021D4124.state->mpRecvBufferSize = 448;
    _021D4124.state->mpSendBufferSize = 224;
    _021D4124.state->mode = mode;
    sub_02032844(3);
    _021D4124.state->parentParam.tgid = tgid;
    _021D4124.state->parentParam.channel = channel;
    _021D4124.state->parentParam.beaconPeriod = beaconPeriod;
    switch (mode) {
    case 0:
        _021D4124.state->parentParam.parentMaxSize = 192;
        if (maxEntry >= 5) {
            _021D4124.state->parentParam.childMaxSize = 12;
        } else {
            _021D4124.state->parentParam.childMaxSize = 38;
        }
        break;
    case 4:
        _021D4124.state->parentParam.parentMaxSize = 100;
        _021D4124.state->parentParam.childMaxSize = 12;
        break;
    }
    _021D4124.state->parentParam.maxEntry = maxEntry;
    _021D4124.state->parentParam.CS_Flag = FALSE;
    _021D4124.state->parentParam.multiBootFlag = FALSE;
    _021D4124.state->parentParam.entryFlag = entryFlag;
    _021D4124.state->parentParam.KS_Flag = mode == 2;
    if (mode == 0 || mode == 2 || mode == 4) {
        return sub_02032874();
    }
    return FALSE;
}
