#include "gf_rtc.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"

void sub_0203776C(int netId, int size, void *data, void *context) {
    if (!sub_020357FC() && sub_0203769C() == 0) {
        // Command 2 has no payload.
        u8 unused;
        sub_02037184(2, &unused);
    }
    sub_0203581C();
}

void sub_0203778C(MATHRandContext32 *rng) {
    RTCDate date;
    RTCTime time;
    GF_RTC_CopyDateTime(&date, &time);
    // Pack the date and time, adding the VBlank count to seconds before widening.
    u64 packedDate = date.day + ((date.month + ((u64)date.year << 4)) << 5);
    u32 seconds = time.second + gSystem.vblankCounter;
    u64 seed = seconds + ((time.minute + ((time.hour + (packedDate << 5)) << 6)) << 6);
    MATH_InitRand32(rng, seed);
}

BOOL sub_02037824(int command) {
    return sub_02033F9C(&_021D4140.state->hostQueue, command);
}

BOOL sub_0203783C(void) {
    return sub_02033C50(&_021D4140.state->hostQueue);
}

BOOL sub_02037854(void) {
    return sub_02033C50(&_021D4140.state->sendQueue);
}
