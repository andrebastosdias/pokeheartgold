#include "frontier/battle_factory.h"

void BattleFactory_GenerateRentals(int set, int levelMode, u16 *ids, FrontierMon *mons, u8 *ivs, u32 *pids, u16 swaps, const u16 *species, const u16 *items) {
    const FactoryMonRange *range = BattleFactory_GetRentalRange(set, levelMode);
    if (species == NULL) {
        BattleFactory_SelectMonIds(NULL, NULL, 0, PARTY_SIZE, ids, HEAP_ID_FIELD2, range, swaps, ivs);
    } else {
        // The original uses the species list for both exclusions, even when items is supplied.
        BattleFactory_SelectMonIds(species, species, PARTY_SIZE, PARTY_SIZE, ids, HEAP_ID_FIELD2, range, swaps, ivs);
    }
    FrontierMon_InitTeam(mons, ids, ivs, NULL, pids, PARTY_SIZE, HEAP_ID_FIELD2, NARC_a_2_0_3);
}

void BattleFactory_GenerateOpponents(u8 count, int trainerId, int levelMode, const FrontierMon *rentals, u16 *ids, FrontierMon *mons, u8 *ivs, u32 *pids, int rentalCount) {
    int i;
    FrontierMon mon;
    u16 species[PARTY_SIZE * 2];
    u16 items[PARTY_SIZE * 2];
    const FactoryMonRange *range = BattleFactory_GetOpponentRange(trainerId, levelMode);
    for (i = 0; i < rentalCount; i++) {
        mon = rentals[i];
        species[i] = mon.species;
        items[i] = mon.item;
    }
    BattleFactory_SelectMonIds(species, items, rentalCount, count, ids, HEAP_ID_FIELD2, range, 0, ivs);
    FrontierMon_InitTeam(mons, ids, ivs, NULL, pids, count, HEAP_ID_FIELD2, NARC_a_2_0_3);
}
