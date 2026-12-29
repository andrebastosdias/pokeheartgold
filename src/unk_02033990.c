#include "unk_02032844.h"

BOOL sub_02033990(void) {
    if (_021D4124.state != NULL) {
        if (_021D4124.state->status == 2) {
            return TRUE;
        }
        return FALSE;
    }
    return FALSE;
}
