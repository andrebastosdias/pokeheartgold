#include "unk_02035900.h"

enum {
    ROUTE_CHANGE_IDLE,
    ROUTE_CHANGE_SEND,
    ROUTE_CHANGE_WAIT_FOR_REPLY,
    ROUTE_CHANGE_REPLY,
};

enum {
    LINK_ROUTE_REQUEST = 10,
    LINK_ROUTE_BROADCAST,
    LINK_ROUTE_REPLY,
};

BOOL sub_0203753C(int command, void *data, int size) {
    if (sub_02035FF0() == 1) {
        return sub_02033DF0(&_021D4140.state->sendQueue, command, data, size, TRUE, FALSE);
    }
    return sub_02033DF0(&_021D4140.state->hostQueue, command, data, size, TRUE, FALSE);
}

void sub_02037594(void) {
    BOOL sent;
    if (_021D4140.state != NULL) {
        switch (_021D4140.state->routeChangeState) {
        case ROUTE_CHANGE_SEND:
            if (sub_02035FF0() == 1) {
                sent = sub_020376E0(LINK_ROUTE_BROADCAST, &_021D4140.state->requestedRoute);
            } else {
                sent = sub_02037108(LINK_ROUTE_BROADCAST, &_021D4140.state->requestedRoute, 1);
            }
            if (sent) {
                _021D4140.state->routeChangeState = ROUTE_CHANGE_WAIT_FOR_REPLY;
            }
            break;
        case ROUTE_CHANGE_REPLY:
            if (sub_020376E0(LINK_ROUTE_REPLY, &_021D4140.state->requestedRoute)) {
                sub_02035FA8(_021D4140.state->requestedRoute);
                _021D4140.state->routeChangeState = ROUTE_CHANGE_IDLE;
            }
            break;
        }
    }
}

void sub_02037618(int netId, int size, void *data, void *context) {
    if (sub_0203769C() == 0) {
        _021D4140.state->routeChangeState = ROUTE_CHANGE_SEND;
        _021D4140.state->requestedRoute = *(u8 *)data;
    }
}

void sub_02037640(int netId, int size, void *data, void *context) {
    if (sub_0203769C() != 0) {
        _021D4140.state->requestedRoute = *(u8 *)data;
        _021D4140.state->routeChangeState = ROUTE_CHANGE_REPLY;
    }
}

void sub_02037668(int netId, int size, void *data, void *context) {
    if (sub_0203769C() == 0 && _021D4140.state->routeChangeState == ROUTE_CHANGE_WAIT_FOR_REPLY) {
        sub_02035FA8(*(u8 *)data);
        _021D4140.state->routeChangeState = ROUTE_CHANGE_IDLE;
    }
}
