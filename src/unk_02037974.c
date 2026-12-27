#include "unk_02035900.h"

void sub_02037974(void) {
    _021D4140.state->error = TRUE;
}

void sub_02037988(void) {
    if (_021D4140.state != NULL) {
        _021D4140.state->skipUpdate = TRUE;
    }
}
