#include "frontier/battle_factory.h"

#include "math_util.h"

static const FactoryMonRange *sOpponentRanges[2] = { NULL, NULL };

const FactoryMonRange *BattleFactory_GetOpponentRange(int trainerId, int levelMode) {
    int count;
    if (levelMode == 0) {
        sOpponentRanges[0] = gBattleFactoryLevel50;
        count = NELEMS(gBattleFactoryLevel50);
    } else {
        sOpponentRanges[0] = gBattleFactoryOpenOpponents;
        count = NELEMS(gBattleFactoryOpenOpponents);
    }
    int i;
    for (i = 0; i < count; i++) {
        if (trainerId < sOpponentRanges[0][i].trainerLimit) {
            break;
        }
    }
    if (i >= count) {
        GF_ASSERT(FALSE);
        i = count - 1;
    }
    return &sOpponentRanges[0][i];
}

const FactoryMonRange *BattleFactory_GetRentalRange(int set, int levelMode) {
    if (set >= 8) {
        set = 7;
    }
    if (levelMode == 0) {
        return &gBattleFactoryLevel50[set];
    }
    return &gBattleFactoryOpenRentals[set];
}

BOOL BattleFactory_SelectMonIds(const u16 *species, const u16 *items, int excludedCount, int count, u16 *ids, enum HeapID heapID, const FactoryMonRange *range, u16 swaps, u8 *ivs) {
    FrontierMonNarcData records[PARTY_SIZE];
    GF_ASSERT(count <= PARTY_SIZE);
    int i;
    int selected = 0;
    int iv;
    int width = range->upper - range->lower;
    int upgrades = 0;
    if (swaps != 0) {
        upgrades = 5;
        for (i = 0; i < NELEMS(gBattleFactorySwapThresholds); i++) {
            if (swaps <= gBattleFactorySwapThresholds[i]) {
                upgrades = i;
                break;
            }
        }
    }

    while (selected != count) {
        int id;
        if (selected >= count - upgrades && range->canUpgrade == TRUE) {
            width = range[1].upper - range[1].lower;
            id = range[1].upper - LCRandom() % (width + 1);
            iv = range[1].iv;
        } else {
            id = range->upper - LCRandom() % (width + 1);
            iv = range->iv;
        }

        ov80_02229EF4(&records[selected], id, NARC_a_2_0_3);
        for (i = 0; i < selected; i++) {
            if (records[i].species == records[selected].species || records[i].item == records[selected].item) {
                break;
            }
        }
        if (i != selected) {
            continue;
        }
        for (i = 0; i < excludedCount; i++) {
            if (records[selected].species == species[i] || records[selected].item == items[i]) {
                break;
            }
        }
        if (i != excludedCount) {
            continue;
        }
        ids[selected] = id;
        ivs[selected] = iv;
        selected++;
    }
    return FALSE;
}
