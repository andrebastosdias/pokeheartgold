#include "unk_02032844.h"

// Copy the last halfword first, as in the original scan requests.
static inline void CopyScanBssid(const u8 *bssid) {
    ((u16 *)_021D4124.state->scanParam.bssid)[2] = ((const u16 *)bssid)[2];
    ((u16 *)_021D4124.state->scanParam.bssid)[1] = ((const u16 *)bssid)[1];
    ((u16 *)_021D4124.state->scanParam.bssid)[0] = ((const u16 *)bssid)[0];
}

BOOL sub_02032B84(int mode, const u8 *bssid, u16 channel) {
    _021D4124.state->mpRecvBufferSize = 512;
    _021D4124.state->mpSendBufferSize = 64;
    sub_02032844(2);
    _021D4124.state->parent.channel = 1;
    CopyScanBssid(bssid);
    _021D4124.state->mode = mode;
    _021D4124.state->scanCallback = NULL;
    _021D4124.state->scanChannel = channel;
    _021D4124.state->scanParam.channel = 0;
    _021D4124.state->connectAfterScan = TRUE;
    if (!sub_02032C84()) {
        sub_02032844(9);
        return FALSE;
    }
    return TRUE;
}

BOOL sub_02032C1C(void (*callback)(WMBssDesc *), const u8 *bssid, u16 channel) {
    sub_02032844(2);
    _021D4124.state->scanCallback = callback;
    _021D4124.state->scanChannel = channel;
    _021D4124.state->scanParam.channel = 0;
    _021D4124.state->connectAfterScan = FALSE;
    CopyScanBssid(bssid);
    if (!sub_02032C84()) {
        sub_02032844(9);
        return FALSE;
    }
    return TRUE;
}
