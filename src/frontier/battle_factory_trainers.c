#include "frontier/frontier_battle.h"

#include "math_util.h"

static int BattleFactory_DrawTrainer(u8 type, u32 set, int index) {
    int lower;
    int size;

    if (set >= 8) {
        set = 7;
    }
    if (type == FRONTIER_MODE_SINGLE) {
        if (index + 1 + set * 7 == 21) {
            return 309;
        }
        if (index + 1 + set * 7 == 49) {
            return 310;
        }
    }

    if (index == 6 || index == 13) {
        lower = gBattleFactoryTrainerRanges[set].lastLower;
        size = gBattleFactoryTrainerRanges[set].lastUpper - lower;
    } else {
        lower = gBattleFactoryTrainerRanges[set].lower;
        size = gBattleFactoryTrainerRanges[set].upper - lower;
    }
    return lower + LCRandom() % size;
}

void BattleFactory_SelectTrainers(u8 type, u32 set, u16 *trainerIds, int count) {
    int i = 0;
    do {
        int j;
        trainerIds[i] = BattleFactory_DrawTrainer(type, set, i);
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
