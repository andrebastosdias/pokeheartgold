#include "unk_02032844.h"
#include "unk_02034B0C.h"

BOOL sub_02035650(void) {
    if (_021D4134.state != NULL) {
        return TRUE;
    }
    return FALSE;
}

int sub_02035664(void) {
    if (_021D4134.state != NULL) {
        return sub_02033920();
    }
    return TRUE;
}

int sub_0203567C(void) {
    if (_021D4134.state != NULL) {
        return sub_02033250() & 0xFFFE;
    }
    return 0;
}

BOOL sub_0203569C(void) {
    if (_021D4134.state != NULL && _021D4134.state->error) {
        return TRUE;
    }
    return FALSE;
}
