#include "overlay_00_thumb.h"
#include "unk_02032844.h"
#include "unk_02033AE0.h"
#include "unk_02035900.h"

u16 sub_0203769C(void) {
    if (_021D4140.state != NULL) {
        if (sub_02034044(sub_0203993C())) {
            int netId = ov00_021E6964();
            if (netId != -1) {
                return netId;
            }
        } else {
            return sub_020338F4();
        }
    }
    return 0;
}

BOOL sub_020376D4(int command, void *data) {
    return sub_02036FD8(command, data, 0);
}

BOOL sub_020376E0(int command, void *data) {
    return sub_02037030(command, data, 0);
}

BOOL sub_020376EC(int command) {
    return sub_02037030(command, NULL, 0);
}
