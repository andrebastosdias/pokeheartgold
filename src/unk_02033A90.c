#include "unk_02032844.h"

void sub_02033A90(void (*callback)(int netId)) {
    _021D4124.state->onJoin = callback;
}
