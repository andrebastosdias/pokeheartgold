#include "constants/trainer_class.h"

#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

u8 ov12_02261EF0(BattleSystem *battleSystem, int battler, u8 trainerClass) {
    if (!(BattleSystem_GetBattleType(battleSystem) & BATTLE_TYPE_LINK)
        || (trainerClass != TRAINERCLASS_PKMN_TRAINER_ETHAN && trainerClass != TRAINERCLASS_PKMN_TRAINER_LYRA)) {
        return trainerClass;
    }

    switch (PlayerProfile_GetVersion(BattleSystem_GetPlayerProfile(battleSystem, battler))) {
    case 0:
        trainerClass += TRAINERCLASS_PKMN_TRAINER_LUCAS_DP;
        break;
    case VERSION_PLATINUM:
        trainerClass += TRAINERCLASS_PKMN_TRAINER_LUCAS_PT;
        break;
    }

    return trainerClass;
}
