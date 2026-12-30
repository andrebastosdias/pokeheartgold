#include "global.h"

#include "unk_02030A98.h"

u8 BattleHall_GetTypeRank(int index, const u8 *ranks) {
    u8 byte = index >> 1;
    u8 nibble = index % 2;
    return (ranks[byte] >> (nibble * 4)) & 0xF;
}
