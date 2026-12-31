#include "frontier/frontier_battle.h"

#include "math_util.h"

static const FrontierTrainerRange sBattleCastleTrainerRanges[8] = {
    { 0,   99,  100, 119 },
    { 80,  119, 120, 139 },
    { 100, 139, 140, 159 },
    { 120, 159, 160, 179 },
    { 140, 179, 180, 199 },
    { 160, 199, 200, 219 },
    { 180, 219, 220, 239 },
    { 200, 299, 200, 299 },
};

static int BattleCastle_DrawTrainer(u8 type, u32 set, int index) {
    int lower;
    int size;

    if (type == FRONTIER_MODE_SINGLE) {
        if (index + 1 + set * 7 == 21) {
            return 313;
        }
        if (index + 1 + set * 7 == 49) {
            return 314;
        }
    }
    if (set >= 8) {
        set = 7;
    }

    if (index == 6 || index == 13) {
        lower = sBattleCastleTrainerRanges[set].lastLower;
        size = sBattleCastleTrainerRanges[set].lastUpper - lower;
    } else {
        lower = sBattleCastleTrainerRanges[set].lower;
        size = sBattleCastleTrainerRanges[set].upper - lower;
    }
    return lower + LCRandom() % size;
}

void BattleCastle_SelectTrainers(u8 type, u32 set, u16 *trainerIds, int count) {
    int i = 0;
    do {
        int j;
        trainerIds[i] = BattleCastle_DrawTrainer(type, set, i);
        for (j = 0; j < i; j++) {
            if (trainerIds[j] == trainerIds[i]) {
                break;
            }
        }
        if (j == i) {
            i++;
        }
    } while (i < count);
}
