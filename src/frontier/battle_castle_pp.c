#include "frontier/battle_castle_actions.h"

#include "pokemon.h"

BOOL BattleCastle_HasNonMaxPP(Pokemon *mon) {
    BOOL result = FALSE;

    u32 pp = GetMonData(mon, MON_DATA_MOVE1_PP, NULL);
    if (pp != GetMonData(mon, MON_DATA_MOVE1_MAX_PP, NULL)) {
        result = TRUE;
    }

    pp = GetMonData(mon, MON_DATA_MOVE2_PP, NULL);
    if (pp != GetMonData(mon, MON_DATA_MOVE2_MAX_PP, NULL)) {
        result = TRUE;
    }

    pp = GetMonData(mon, MON_DATA_MOVE3_PP, NULL);
    if (pp != GetMonData(mon, MON_DATA_MOVE3_MAX_PP, NULL)) {
        result = TRUE;
    }

    pp = GetMonData(mon, MON_DATA_MOVE4_PP, NULL);
    if (pp != GetMonData(mon, MON_DATA_MOVE4_MAX_PP, NULL)) {
        result = TRUE;
    }

    return result;
}
