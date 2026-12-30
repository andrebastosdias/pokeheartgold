#include "frontier/battle_hall.h"

#include "math_util.h"

void BattleHall_SelectTrainerClasses(u8 typeIndex, int count, u8 rank, u8 battleIndex, u16 *trainerIds) {
    int i = 0;
    u8 index = battleIndex * 2;
    rank = BattleHall_ClampRank(rank);
    do {
        u16 slot = LCRandom() % 12;
        if (slot < 8) {
            trainerIds[index + i] = gBattleHallRankClasses[rank][slot];
        } else {
            trainerIds[index + i] = gBattleHallTypeClasses[typeIndex][slot - 8];
        }
        i++;
    } while (i < count);
}

void BattleHall_SelectTrainers(u8 type, int count, u16 setIndex, u8 rank, u8 battleIndex, u16 *trainerIds) {
    u16 start;
    int i = 0;
    u8 index = battleIndex * 2;
    u8 clampedRank = BattleHall_ClampRank(rank);

    if (type == FRONTIER_MODE_SINGLE) {
        int battleNo = battleIndex + 1 + setIndex * 10;
        if (battleNo == 50) {
            trainerIds[index] = 307;
            return;
        }
        if (battleNo == 170) {
            trainerIds[index] = 308;
            return;
        }
    }

    do {
        u16 trainer = LCRandom() % NELEMS(gBattleHallTrainerClasses);
        start = trainer;
        while (TRUE) {
            u16 trainerClass = trainerIds[index + i];
            if (trainerClass == gBattleHallTrainerClasses[trainer]) {
                int j;
                for (j = 0; j < index + i; j++) {
                    if (trainer == trainerIds[j]) {
                        break;
                    }
                }
                if (j == index + i) {
                    trainerIds[index + i] = trainer;
                    i++;
                    break;
                }
            }
            trainer++;
            if (trainer >= HALL_TRAINER_COUNT) {
                trainer = 0;
            }
            // No unused trainer matched. Draw a different class and scan again
            if (trainer == start) {
                u16 slot;
                do {
                    slot = LCRandom() % 8;
                } while (trainerClass == gBattleHallRankClasses[clampedRank][slot]);
                trainerIds[index + i] = gBattleHallRankClasses[clampedRank][slot];
            }
        }
    } while (i < count);
}
