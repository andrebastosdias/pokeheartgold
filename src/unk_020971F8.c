#include "unk_020971F8.h"

#include "unk_02033AE0.h"
#include "unk_0203AC88.h"

void sub_020971F8(void *arg0) {
    sub_0203410C(sub_0203AC88(), sub_0203AC90(), arg0);
}

void sub_02097214(void) {
    sub_0203410C(sub_0203AC88(), sub_0203AC90(), NULL);
}

u32 sub_0209722C(void) {
    return 0;
}

u32 sub_02097230(void) {
    return 8;
}

u32 sub_02097234(void) {
    return 4;
}

void sub_02097238(int netId, int size, void *data, void *context) {
    if (context != NULL) {
        ov44_02233100(context, data);
    }
}

void sub_02097248(int netId, int size, void *data, void *context) {
    if (context != NULL) {
        ov44_02233160(context);
    }
}

void sub_02097258(int netId, int size, void *data, void *context) {
    if (context != NULL) {
        ov44_0223317C(context, data);
    }
}
