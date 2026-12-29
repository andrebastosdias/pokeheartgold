#include "unk_02032844.h"

void sub_020339B4(void *data, int size, u32 ggid, int tgid) {
    if (_021D4124.state->status == 4) {
        WM_SetGameInfo(NULL, data, size, ggid, tgid, WM_ATTR_FLAG_ENTRY);
    }
}
