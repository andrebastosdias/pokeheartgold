#include "unk_02035900.h"

int sub_0203772C(u16 mode) {
    if ((u32)sub_02033FC4(mode) >= 5) {
        return 12;
    }
    if (sub_02035FF0() == 0) {
        return 12;
    }
    return 38;
}

int sub_0203774C(u32 mode) {
    return sub_02033FC4(mode) + 1;
}

int sub_0203775C(u32 mode) {
    return sub_02033FF0(mode) + 1;
}
