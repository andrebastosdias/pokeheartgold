#include "battle/battle_022378C0.h"

#include "global.h"

#include "battle/battle_controller_player.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_0224E4FC.h"

#include "math_util.h"
#include "pokemon_mood.h"
#include "unk_02074E5C.h"

typedef struct BattlerInit {
    u8 id;
    u8 type;
} BattlerInit;

// Role tables in overlay_12_022378C0.s. Multi indexes both axes by seat.
extern const u8 sSoloTypes[2];
extern const u8 sLinkSoloTypes[2][2];
extern const u8 sLinkDoubleTypes[2][BATTLER_MAX];
extern const u8 sLinkMultiTypes[BATTLER_MAX][BATTLER_MAX];
extern const u8 sDoubleTypes[BATTLER_MAX];

OpponentData *ov12_02258D74(BattleSystem *battleSystem, BattlerInit *init);
void ov12_02260EA4(BattleSystem *battleSystem, OpponentData *opponentData);

enum { CTX_SELECTED_MON_INDEX = 2 };

static inline BOOL CanLead(Pokemon *mon) {
    return GetMonData(mon, MON_DATA_SPECIES, NULL)
        && !GetMonData(mon, MON_DATA_IS_EGG, NULL)
        && GetMonData(mon, MON_DATA_HP, NULL);
}

// An exhausted scan stores the party count, even when it is less than six.
static inline void SelectLead(BattleSystem *battleSystem, int battler) {
    int slot;

    for (slot = 0; slot < Party_GetCount(battleSystem->trainerParty[battler]); slot++) {
        Pokemon *mon = Party_GetMonByIndex(battleSystem->trainerParty[battler], slot);
        if (CanLead(mon)) {
            break;
        }
    }
    ov12_022582B8(battleSystem, battleSystem->ctx, CTX_SELECTED_MON_INDEX, battler, slot);
}

// The second battler sharing a party must skip its partner's lead.
static inline void SelectDoubleLead(BattleSystem *battleSystem, int battler, int owner) {
    int slot;

    for (slot = 0; slot < Party_GetCount(battleSystem->trainerParty[owner]); slot++) {
        Pokemon *mon = Party_GetMonByIndex(battleSystem->trainerParty[owner], slot);
        if (battler > 1) {
            if (slot != ov12_022581D4(battleSystem, battleSystem->ctx, CTX_SELECTED_MON_INDEX, owner) && CanLead(mon)) {
                break;
            }
        } else if (CanLead(mon)) {
            break;
        }
    }
    ov12_022582B8(battleSystem, battleSystem->ctx, CTX_SELECTED_MON_INDEX, battler, slot);
}

static inline void InitBattlers(BattleSystem *battleSystem, BattlerInit *init, const u8 *types, int count) {
    int i;

    for (i = 0; i < count; i++) {
        init->id = i;
        init->type = types[i];
        battleSystem->opponentData[i] = ov12_02258D74(battleSystem, init);
        ov12_02260EA4(battleSystem, battleSystem->opponentData[i]);
    }
    battleSystem->maxBattlers = i;
}

static inline void CopyParties(BattleSystem *battleSystem, BattleSetup *setup) {
    for (int i = 0; i < BATTLER_MAX; i++) {
        Party_Copy(setup->party[i], battleSystem->trainerParty[i]);
    }
}

static inline void InitLinkParties(BattleSystem *battleSystem, BattleSetup *setup) {
    for (int i = 0; i < BATTLER_MAX; i++) {
        ov12_02260EA4(battleSystem, battleSystem->opponentData[i]);
        Party_Copy(setup->party[i], battleSystem->trainerParty[i]);
    }
}

void ov12_02238A68(BattleSystem *battleSystem, BattleSetup *setup) {
    int i, j;
    Pokemon *mon;
    int gender;
    BattlerInit init;

    battleSystem->battleType = setup->battleType;
    for (i = 0; i < BATTLER_MAX; i++) {
        battleSystem->playerProfile[i] = PlayerProfile_New(HEAP_ID_BATTLE);
        PlayerProfile_Copy(setup->profile[i], battleSystem->playerProfile[i]);
        battleSystem->chatotVoice[i] = setup->chatot[i];
    }
    battleSystem->localLinkId = setup->localLinkId;
    for (i = 0; i < BATTLER_MAX; i++) {
        battleSystem->linkSeats[i] = setup->linkSeats[i];
    }

    battleSystem->savedLCRNGSeed = GetLCRNGSeed();
    battleSystem->rand = setup->battleSeed;
    battleSystem->randTemp = setup->battleSeed;
    battleSystem->battleSpecial = setup->battleSpecial;

    battleSystem->bag = Save_Bag_New(HEAP_ID_BATTLE);
    Save_Bag_Copy(setup->bag, battleSystem->bag);
    battleSystem->pokedex = Pokedex_New(HEAP_ID_BATTLE);
    Pokedex_Copy(setup->pokedex, battleSystem->pokedex);
    battleSystem->storage = setup->storagePC;
    battleSystem->options = setup->options;
    battleSystem->unk1B8 = (u32 *)setup->palPad;
    battleSystem->bagCursor = setup->bagCursor;
    battleSystem->unk1C0 = setup->unk1B8;
    battleSystem->unk98 = setup->unk_128;
    battleSystem->unk2424 = setup->evolutionLocation;
    battleSystem->unk9C = (u32 *)setup->unk_134;
    battleSystem->safariBallCnt = setup->safariBalls;
    battleSystem->terrain = setup->terrain;
    battleSystem->backgroundId = setup->battleBg;
    battleSystem->location = setup->mapSection;
    battleSystem->timezone = setup->timeOfDay;
    battleSystem->unk241C = setup->fixedDamaageMovesBanned;
    battleSystem->unk2428 = setup->unk_164;
    battleSystem->metBill = setup->metBill;
    battleSystem->unk2474_1 = setup->momsSavingsActive;
    battleSystem->isFishing = setup->unk_1D0;
    battleSystem->weather = setup->weatherType;
    battleSystem->gameStats = setup->gameStats;
    GF_ASSERT(setup->gameStats != NULL);
    battleSystem->bugContestCaughtMon = setup->bugContestMon;

    for (i = 0; i < BATTLER_MAX; i++) {
        battleSystem->trainerId[i] = setup->trainerId[i];
        battleSystem->trainers[i] = setup->trainer[i];
    }

    // The context consumes the first four battle RNG draws before maxBattlers is set.
    battleSystem->ctx = BattleContext_New(battleSystem);
    for (i = 0; i < BATTLER_MAX; i++) {
        battleSystem->trainerParty[i] = SaveArray_Party_Alloc(HEAP_ID_BATTLE);
        battleSystem->unk248C[i] = setup->unk1CC[i];
    }
    for (i = 0; i < BATTLER_MAX; i++) {
        for (j = 0; j < Party_GetCount(setup->party[i]); j++) {
            mon = Party_GetMonByIndex(setup->party[i], j);
            gender = GetMonGender(mon);
            SetMonData(mon, MON_DATA_GENDER, &gender);
        }
    }

    if (battleSystem->battleType & BATTLE_TYPE_LINK) {
        u8 localId;

        sub_02074E5C(battleSystem);
        localId = ov12_0223BFC0(battleSystem);
        ov12_0223A664(battleSystem, setup);

        if (battleSystem->battleType & BATTLE_TYPE_FRONTIER) {
            for (i = 0; i < BATTLER_MAX; i++) {
                init.id = i;
                init.type = sDoubleTypes[i];
                battleSystem->opponentData[i] = ov12_02258D74(battleSystem, &init);
            }
            battleSystem->maxBattlers = i;
            InitLinkParties(battleSystem, setup);
            for (i = 0; i < battleSystem->maxBattlers; i++) {
                SelectLead(battleSystem, i);
            }
            ov12_02256F28(battleSystem, battleSystem->ctx);
        } else if (battleSystem->battleType & BATTLE_TYPE_MULTI) {
            for (i = 0; i < BATTLER_MAX; i++) {
                init.id = i;
                init.type = sLinkMultiTypes[ov12_0223BFCC(battleSystem, localId)][ov12_0223BFCC(battleSystem, i)];
                battleSystem->opponentData[i] = ov12_02258D74(battleSystem, &init);
            }
            battleSystem->maxBattlers = i;
            InitLinkParties(battleSystem, setup);
            for (i = 0; i < battleSystem->maxBattlers; i++) {
                SelectLead(battleSystem, i);
            }
            ov12_02256F28(battleSystem, battleSystem->ctx);
        } else if (battleSystem->battleType & BATTLE_TYPE_DOUBLES) {
            InitBattlers(battleSystem, &init, sLinkDoubleTypes[localId], BATTLER_MAX);
            CopyParties(battleSystem, setup);
            for (i = 0; i < battleSystem->maxBattlers; i++) {
                SelectDoubleLead(battleSystem, i, i & 1);
            }
        } else {
            InitBattlers(battleSystem, &init, sLinkSoloTypes[localId], 2);
            for (i = 0; i < BATTLER_MAX; i++) {
                Party_Copy(setup->party[i], battleSystem->trainerParty[i]);
                SelectLead(battleSystem, i);
            }
        }
        // Link Frontier and multi also initialize the party order inside their branches.
        ov12_02256F28(battleSystem, battleSystem->ctx);
    } else if (battleSystem->battleType & BATTLE_TYPE_TAG) {
        // Only the player side shares a party in tag battles.
        int firstSlot;

        InitBattlers(battleSystem, &init, sDoubleTypes, BATTLER_MAX);
        CopyParties(battleSystem, setup);
        for (i = 0; i < battleSystem->maxBattlers; i++) {
            for (j = 0; j < BattleSystem_GetPartySize(battleSystem, i); j++) {
                mon = BattleSystem_GetPartyMon(battleSystem, i, j);
                if (i == BATTLER_PLAYER2) {
                    if (CanLead(mon) && firstSlot != j) {
                        break;
                    }
                } else if (CanLead(mon)) {
                    break;
                }
            }
            ov12_022582B8(battleSystem, battleSystem->ctx, CTX_SELECTED_MON_INDEX, i, j);
            if (i == BATTLER_PLAYER) {
                firstSlot = j;
            }
        }
        ov12_02256F28(battleSystem, battleSystem->ctx);
        battleSystem->isBattleController = TRUE;
    } else if (battleSystem->battleType & BATTLE_TYPE_MULTI) {
        InitBattlers(battleSystem, &init, sDoubleTypes, BATTLER_MAX);
        CopyParties(battleSystem, setup);
        for (i = 0; i < battleSystem->maxBattlers; i++) {
            SelectLead(battleSystem, i);
        }
        ov12_02256F28(battleSystem, battleSystem->ctx);
        battleSystem->isBattleController = TRUE;
    } else if (battleSystem->battleType & BATTLE_TYPE_DOUBLES) {
        InitBattlers(battleSystem, &init, sDoubleTypes, BATTLER_MAX);
        CopyParties(battleSystem, setup);
        for (i = 0; i < battleSystem->maxBattlers; i++) {
            SelectDoubleLead(battleSystem, i, i & 1);
        }
        ov12_02256F28(battleSystem, battleSystem->ctx);
        battleSystem->isBattleController = TRUE;
    } else {
        InitBattlers(battleSystem, &init, sSoloTypes, 2);
        for (i = 0; i < BATTLER_MAX; i++) {
            Party_Copy(setup->party[i], battleSystem->trainerParty[i]);
            SelectLead(battleSystem, i);
        }
        ov12_02256F28(battleSystem, battleSystem->ctx);
        battleSystem->isBattleController = TRUE;
    }

    if (battleSystem->battleType & BATTLE_TYPE_PAL_PARK) {
        mon = Party_GetMonByIndex(battleSystem->trainerParty[BATTLER_ENEMY], 0);
        GetMonData(mon, MON_DATA_OT_NAME, battleSystem->trainers[BATTLER_ENEMY].name);
    }

    if ((battleSystem->battleType & BATTLE_TYPE_TRAINER)
        && (ov12_022395BC(battleSystem->trainers[BATTLER_ENEMY].data.trainerClass) == TRUE
            || ov12_022395BC(battleSystem->trainers[BATTLER_ENEMY2].data.trainerClass) == TRUE)) {
        for (i = 0; i < Party_GetCount(battleSystem->trainerParty[BATTLER_PLAYER]); i++) {
            mon = Party_GetMonByIndex(battleSystem->trainerParty[BATTLER_PLAYER], i);
            MonApplyFriendshipMod(mon, FRIENDSHIP_EVENT_LEAGUE_BATTLE, battleSystem->location);
            ApplyMonMoodModifier(mon, MON_MOOD_MODIFIER_2);
        }
        for (i = 0; i < Party_GetCount(battleSystem->trainerParty[BATTLER_PLAYER2]); i++) {
            mon = Party_GetMonByIndex(battleSystem->trainerParty[BATTLER_PLAYER2], i);
            MonApplyFriendshipMod(mon, FRIENDSHIP_EVENT_LEAGUE_BATTLE, battleSystem->location);
            ApplyMonMoodModifier(mon, MON_MOOD_MODIFIER_2);
        }
    }

    BOOL mixedVersions = FALSE;
    battleSystem->unk2478 = 0;
    battleSystem->unk2474_2 = 0;
    for (i = 0; i < battleSystem->maxBattlers; i++) {
        int version = PlayerProfile_GetVersion(BattleSystem_GetPlayerProfile(battleSystem, i));
        if (version != GAME_VERSION) {
            mixedVersions = TRUE;
        }
        if (version != VERSION_HEARTGOLD && version != VERSION_SOULSILVER) {
            battleSystem->unk2474_2 = 1;
        }
    }
    if (battleSystem->isBattleController) {
        battleSystem->unk2478 = mixedVersions;
    } else {
        battleSystem->unk2478 = 0;
    }
}
