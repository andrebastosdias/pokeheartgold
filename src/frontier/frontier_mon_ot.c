#include "frontier/frontier_battle.h"

#include "math_util.h"

u32 FrontierMon_InitWithRandomOT(FrontierMon *mon, u16 monId, int index, u8 iv, u32 pid, enum HeapID heapID, NarcId narc) {
    u32 otId = LCRandom();
    otId |= (u32)LCRandom() << 16;
    return FrontierMon_Init(mon, monId, otId, pid, iv, index, FALSE, heapID, narc);
}
