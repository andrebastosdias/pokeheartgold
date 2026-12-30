#include "frontier/battle_hall.h"

#include "math_util.h"

// The second boss uses the fourth pair of the same table
extern const BattleHallMonRange ov80_0223C5A8[4];
extern const BattleHallMonRange ov80_0223C5B4;

void BattleHall_SelectMonIds(u8 count, u8 monType, u8 rank, u8 battleIndex, u16 species, u16 *monIds, u8 boss) {
    const BattleHallMonRange *range;
    int selected = 0;
    BOOL wrapped = FALSE;
    u8 index = battleIndex * 2;
    u8 clampedRank = BattleHall_ClampRank(rank);
    if (boss != 0) {
        u16 i;
        u16 speciesIndex;
        for (i = 0; i < HALL_MON_COUNT; i++) {
            if (species == gBattleHallMons.species[i]) {
                speciesIndex = i;
                break;
            }
        }
        if (i == HALL_MON_COUNT) {
            speciesIndex = 376;
        }

        for (i = 0; i < 4; i++) {
            if (speciesIndex < ov80_0223C5A8[i].last) {
                break;
            }
        }
        if (i == 4) {
            i = 3;
        }
        if (boss == 2) {
            range = &ov80_0223C5B4;
        } else {
            range = &ov80_0223C5A8[i];
        }
    } else {
        range = &gBattleHallMonRanges[clampedRank];
    }
    u16 size = range->last - range->first + 1;
    u16 candidate = LCRandom() % size + range->first;
    candidate--;
    u16 start = candidate;
    while (selected < count) {
        u16 i;
        // After a full scan, only the previous battle is excluded
        if (!wrapped) {
            for (i = 0; i < index; i++) {
                if (candidate + 1 == monIds[i]) {
                    break;
                }
            }
        } else if (monIds[index - 2] == candidate + 1) {
            i = 0;
        } else {
            i = index;
        }

        if (i == index) {
            if (boss != 0) {
                if (gBattleHallMons.species[candidate] != species) {
                    monIds[index + selected] = candidate + 1;
                    selected++;
                }
            } else {
                const u16(*types)[2] = gBattleHallMons.types;
                if (types[candidate][0] == monType || types[candidate][1] == monType) {
                    if (gBattleHallMons.species[candidate] != species) {
                        monIds[index + selected] = candidate + 1;
                        selected++;
                    }
                }
            }
        }
        // The last ID can be drawn initially but the scan wraps before reaching it
        candidate++;
        if (candidate + 1 >= range->last) {
            candidate = range->first - 1;
        }
        if (candidate == start) {
            wrapped = TRUE;
        }
    }
}
