#include "unk_02032844.h"

void sub_02033214(void *arg) {
    WMCallback *result = arg;
    if (result->errcode != WM_ERRCODE_SUCCESS) {
        sub_02032844(10);
        return;
    }
    WVR_TerminateAsync(NULL, NULL);
    sub_02032844(0);
}

void sub_02033234(u32 ggid) {
    _021D4124.state->parentParam.ggid = ggid;
}

void sub_02033240(void *data, u16 size) {
    _021D4124.state->parentParam.userGameInfo = data;
    _021D4124.state->parentParam.userGameInfoLength = size;
}

u16 sub_02033250(void) {
    return _021D4124.state->connectedMask;
}
