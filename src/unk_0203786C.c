#include "unk_02035900.h"

void sub_0203786C(int ready) {
    _021D4140.state->wifiReady = ready;
}

BOOL sub_02037880(void) {
    return _021D4140.state->wifiReady;
}

void sub_02037894(int seat, int netId) {
    if (_021D4140.state != NULL) {
        _021D4140.state->seats[netId] = seat;
    }
}

int sub_020378AC(int netId) {
    if (_021D4140.state != NULL && _021D4140.state->seats[netId] != 0xFF) {
        return _021D4140.state->seats[netId];
    }
    return netId;
}
