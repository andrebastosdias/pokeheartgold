#include "unk_02032844.h"

void sub_020337D0(LinkPortRecvCallback callback, int port) {
    _021D4124.state->receive = callback;
    if (WM_SetPortCallback(port, sub_020331CC, NULL) != WM_ERRCODE_SUCCESS) {
        sub_02032844(9);
        while (TRUE) {}
    }
}

BOOL sub_02033800(const u8 *data, u16 size, int port, LinkPortSendCallback callback) {
    if (sub_020338F4() == 0 && !(sub_02033250() & 0xFE)) {
        return FALSE;
    }
    return sub_0203314C(data, size, port, callback);
}
