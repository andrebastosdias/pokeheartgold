#include "unk_02032844.h"
#include "unk_02037C94.h"

u16 sub_0203335C(u16 channel) {
    u16 allowed = WM_GetAllowedChannel();
    if (allowed == 0x8000) {
        sub_02032858(WM_ERRCODE_ILLEGAL_STATE);
        sub_02032844(9);
        sub_02039AD8(1);
        return WM_ERRCODE_ILLEGAL_STATE;
    }
    if (allowed == 0) {
        sub_02032858(22);
        sub_02032844(9);
        sub_02039AD8(1);
        return 24;
    }

    while (!((1 << (channel - 1)) & allowed)) {
        if (++channel > 16) {
            return 24;
        }
    }
    return sub_02033454(sub_020333D8, channel);
}
