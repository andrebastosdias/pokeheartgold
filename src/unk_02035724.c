#include "constants/comm_type.h"

#include "unk_02034B0C.h"

u16 sub_02035724(u16 mode) {
    u16 period = WM_GetDispersionBeaconPeriod();
    GF_ASSERT(mode < NUM_COMM_TYPES);
    if (mode == COMM_TYPE_10) {
        return period / 4;
    }
    if (mode == COMM_TYPE_UNION || mode == COMM_TYPE_13) {
        return period / 4;
    }
    return period;
}
