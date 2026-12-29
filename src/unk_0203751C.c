#include "unk_02035900.h"

int sub_0203751C(void) {
    if (_021D4140.state != NULL) {
        return _021D4140.state->inputKeys & LINK_INPUT_ENABLED;
    }
    return 1;
}
