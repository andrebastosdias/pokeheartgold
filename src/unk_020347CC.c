#include "unk_02034354.h"
#include "unk_02035900.h"

BOOL sub_020347CC(void) {
    int i;
    BOOL disconnected = FALSE;
    if (_021D4130 != NULL) {
        if (!sub_02037454()) {
            return FALSE;
        }
        for (i = 0; i < 8; i++) {
            if (!sub_020373B4(i) && _021D4130->status[i] != 0) {
                sub_020346E8(i);
                disconnected = TRUE;
            }
        }
    }
    return disconnected;
}
