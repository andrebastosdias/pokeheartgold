#include "unk_02032844.h"

static void sub_020331A4(void *arg);

BOOL sub_0203314C(const u8 *data, u16 size, int port, LinkPortSendCallback callback) {
    DC_FlushRange(_021D4124.state->mpSendBuffer, _021D4124.state->mpSendBufferSize);
    if (WM_SetMPDataToPortEx(sub_020331A4, (void *)callback, (const u16 *)data, size, 0xFFFF, port, WM_PRIORITY_NORMAL) == WM_ERRCODE_OPERATING) {
        return TRUE;
    }
    return FALSE;
}

static void sub_020331A4(void *arg) {
    WMPortSendCallback *result = arg;
    u16 error = result->errcode;
    if (error != WM_ERRCODE_SUCCESS && error != WM_ERRCODE_SEND_FAILED) {
        sub_02032858(error);
        return;
    }
    LinkPortSendCallback callback = (LinkPortSendCallback)result->arg;
    if (callback != NULL) {
        callback(error == WM_ERRCODE_SUCCESS);
    }
}

void sub_020331CC(void *arg) {
    WMPortRecvCallback *event = arg;
    if (event->errcode != WM_ERRCODE_SUCCESS) {
        sub_02032858(event->errcode);
        return;
    }
    if (_021D4124.state->receive == NULL || event->state == WM_STATECODE_PORT_INIT) {
        return;
    }
    if (event->state == WM_STATECODE_PORT_RECV) {
        _021D4124.state->receive(event->aid, (const u8 *)event->data, event->length);
    } else if (event->state == WM_STATECODE_DISCONNECTED) {
        _021D4124.state->receive(event->aid, NULL, 0);
    }
}
