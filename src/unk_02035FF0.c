#include "unk_02035900.h"

int sub_02035FF0(void) {
    // Keep using the current route until the pending change takes effect.
    int route = _021D4140.state->route;
    if (route == 2) {
        return 1;
    }
    if (route == 3) {
        return 0;
    }
    return route;
}
