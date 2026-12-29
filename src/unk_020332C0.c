#include "unk_02032844.h"
#include "unk_02037C94.h"

BOOL sub_020332C0(void) {
    u16 mac[3];
    OS_GetMacAddress((u8 *)mac);
    _021D4124.state->channelSeed = OS_GetVBlankCount() + mac[0] + mac[1] + mac[2];
    _021D4124.state->channelSeed = _021D4124.state->channelSeed * 69069 + 12345;
    _021D4124.state->selectedChannel = 0;
    _021D4124.state->minBusyRatio = 101;
    sub_02032844(3);

    u16 result = sub_0203335C(1);
    if (result == 24) {
        sub_02032858(24);
        sub_02032844(9);
        sub_02039AD8(1);
        return FALSE;
    }
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        sub_02032844(9);
        return FALSE;
    }
    return TRUE;
}
