#include "unk_02032844.h"

u16 sub_02033468(void) {
    sub_02032844(1);
    _021D4124.state->selectedChannel = sub_02033494(_021D4124.state->channelMask);
    return _021D4124.state->selectedChannel;
}
