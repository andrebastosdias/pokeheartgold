#include "frontier/battle_castle.h"

void BattleCastle_ReviveAndCureParty(Party *party) {
    int count = Party_GetCount(party);
    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        if (GetMonData(mon, MON_DATA_SPECIES_EXISTS, NULL)) {
            u32 value;
            if (GetMonData(mon, MON_DATA_HP, NULL) == 0) {
                value = 1;
                SetMonData(mon, MON_DATA_HP, &value);
            }
            value = 0;
            SetMonData(mon, MON_DATA_STATUS, &value);
        }
    }
}
