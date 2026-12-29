#include "unk_02034B0C.h"
#include "unk_02035900.h"

int sub_020376F8(void) {
    return sub_0203567C();
}

BOOL sub_02037700(void) {
    if (_021D4140.state != NULL && _021D4140.state->error) {
        sub_020398D4(1, 1);
        return TRUE;
    }
    return sub_0203569C();
}
