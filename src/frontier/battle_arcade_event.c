#include "constants/abilities.h"
#include "constants/battle.h"
#include "constants/weather.h"

#include "frontier/overlay_80_022340E8.h"
#include "frontier/overlay_80_02238034.h"

#include "math_util.h"
#include "party.h"
#include "pokemon.h"

typedef void (*ArcadeEventFunc)(ArcadeContext *ctx, Party *party, u8 count);

static void BattleArcade_ReduceHP(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_Poison(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_Paralyze(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_Burn(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_Sleep(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_Freeze(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_GiveBerries(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_GiveItems(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_RaiseLevel(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetSun(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetRain(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetSandstorm(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetHail(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetFog(ArcadeContext *ctx, Party *party, u8 count);
static void BattleArcade_SetTrickRoom(ArcadeContext *ctx, Party *party, u8 count);

void ov80_022352F4(ArcadeContext *ctx, Party *party, u8 count);
void ov80_02235300(ArcadeContext *ctx, Party *party, u8 count);
void ov80_0223530C(ArcadeContext *ctx, Party *party, u8 count);
void ov80_02235314(ArcadeContext *ctx, Party *party, u8 count);
void ov80_02235318(ArcadeContext *ctx, Party *party, u8 count);
void ov80_0223531C(ArcadeContext *ctx, Party *party, u8 count);
void ov80_02235320(ArcadeContext *ctx, Party *party, u8 count);

extern const u16 gBattleArcadeEarlyBerries[8];
extern const u16 gBattleArcadeMiddleBerries[20];
extern const u16 gBattleArcadeLateBerries[10];
extern const u16 gBattleArcadeEarlyItems[11];
extern const u16 gBattleArcadeMiddleItems[13];
extern const u16 gBattleArcadeLateItems[11];

static const u16 *sArcadeItems[] = {
    gBattleArcadeEarlyBerries,
    gBattleArcadeMiddleBerries,
    gBattleArcadeLateBerries,
    gBattleArcadeEarlyItems,
    gBattleArcadeMiddleItems,
    gBattleArcadeLateItems,
};

static ArcadeEventFunc sArcadeEvents[] = {
    BattleArcade_ReduceHP,
    BattleArcade_Poison,
    BattleArcade_Paralyze,
    BattleArcade_Burn,
    BattleArcade_Sleep,
    BattleArcade_Freeze,
    BattleArcade_GiveBerries,
    BattleArcade_GiveItems,
    BattleArcade_RaiseLevel,
    BattleArcade_ReduceHP,
    BattleArcade_Poison,
    BattleArcade_Paralyze,
    BattleArcade_Burn,
    BattleArcade_Sleep,
    BattleArcade_Freeze,
    BattleArcade_GiveBerries,
    BattleArcade_GiveItems,
    BattleArcade_RaiseLevel,
    BattleArcade_SetSun,
    BattleArcade_SetRain,
    BattleArcade_SetSandstorm,
    BattleArcade_SetHail,
    BattleArcade_SetFog,
    BattleArcade_SetTrickRoom,
    ov80_022352F4,
    ov80_02235300,
    ov80_0223530C,
    ov80_02235314,
    ov80_02235318,
    ov80_0223531C,
    ov80_02235320,
    ov80_02235318,
};

void BattleArcade_ApplyEvent(ArcadeContext *ctx, u8 event) {
    Party *party;
    u8 count;

    if (event < 9) {
        party = ctx->opponentParty;
        count = BattleArcade_GetOpponentMonCount(ctx->type, TRUE);
    } else {
        party = ctx->playerParty;
        count = BattleArcade_GetMonCount(ctx->type, TRUE);
    }
    sArcadeEvents[event](ctx, party, count);
}

static void BattleArcade_ReduceHP(ArcadeContext *ctx, Party *party, u8 count) {
    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        u32 maxHp = GetMonData(mon, MON_DATA_MAX_HP, NULL);
        u32 hp = 1.2 * maxHp;
        hp -= maxHp;
        hp = maxHp - hp;
        SetMonData(mon, MON_DATA_HP, &hp);
    }
}

static void BattleArcade_Poison(ArcadeContext *ctx, Party *party, u8 count) {
    int skipped = 0;

    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        u32 type1 = GetMonData(mon, MON_DATA_TYPE_1, NULL);
        u32 type2 = GetMonData(mon, MON_DATA_TYPE_2, NULL);
        u32 ability = GetMonData(mon, MON_DATA_ABILITY, NULL);

        if (type1 == TYPE_POISON || type2 == TYPE_POISON || type1 == TYPE_STEEL || type2 == TYPE_STEEL || ability == ABILITY_IMMUNITY) {
            skipped++;
        } else {
            u32 status = STATUS_POISON;
            SetMonData(mon, MON_DATA_STATUS, &status);
        }
    }

    if (skipped >= count) {
        ctx->eventFailed = TRUE;
    }
}

static void BattleArcade_Paralyze(ArcadeContext *ctx, Party *party, u8 count) {
    int skipped = 0;

    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        u32 type1 = GetMonData(mon, MON_DATA_TYPE_1, NULL);
        u32 type2 = GetMonData(mon, MON_DATA_TYPE_2, NULL);
        u32 ability = GetMonData(mon, MON_DATA_ABILITY, NULL);

        if (type1 == TYPE_GROUND || type2 == TYPE_GROUND || ability == ABILITY_LIMBER) {
            skipped++;
        } else {
            u32 status = STATUS_PARALYSIS;
            SetMonData(mon, MON_DATA_STATUS, &status);
        }
    }

    if (skipped >= count) {
        ctx->eventFailed = TRUE;
    }
}

static void BattleArcade_Burn(ArcadeContext *ctx, Party *party, u8 count) {
    int skipped = 0;

    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        u32 type1 = GetMonData(mon, MON_DATA_TYPE_1, NULL);
        u32 type2 = GetMonData(mon, MON_DATA_TYPE_2, NULL);
        u32 ability = GetMonData(mon, MON_DATA_ABILITY, NULL);

        if (type1 == TYPE_FIRE || type2 == TYPE_FIRE || ability == ABILITY_WATER_VEIL) {
            skipped++;
        } else {
            u32 status = STATUS_BURN;
            SetMonData(mon, MON_DATA_STATUS, &status);
        }
    }

    if (skipped >= count) {
        ctx->eventFailed = TRUE;
    }
}

static void BattleArcade_Sleep(ArcadeContext *ctx, Party *party, u8 count) {
    int skipped = 0;
    u8 slot = ctx->eventRoll % count;

    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, slot);
        u32 ability = GetMonData(mon, MON_DATA_ABILITY, NULL);

        if (ability == ABILITY_INSOMNIA || ability == ABILITY_VITAL_SPIRIT) {
            slot++;
            skipped++;
            if (slot >= count) {
                slot = 0;
            }
        } else {
            u32 status = LCRandom() % 4 + 2;
            SetMonData(mon, MON_DATA_STATUS, &status);
            break;
        }
    }

    if (skipped >= count) {
        ctx->eventFailed = TRUE;
    }
}

static void BattleArcade_Freeze(ArcadeContext *ctx, Party *party, u8 count) {
    int skipped = 0;
    u8 slot = ctx->eventRoll % count;

    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, slot);
        u32 type1 = GetMonData(mon, MON_DATA_TYPE_1, NULL);
        u32 type2 = GetMonData(mon, MON_DATA_TYPE_2, NULL);
        u32 ability = GetMonData(mon, MON_DATA_ABILITY, NULL);

        if (type1 == TYPE_ICE || type2 == TYPE_ICE || ability == ABILITY_MAGMA_ARMOR) {
            slot++;
            skipped++;
            if (slot >= count) {
                slot = 0;
            }
        } else {
            u32 status = STATUS_FREEZE;
            SetMonData(mon, MON_DATA_STATUS, &status);
            break;
        }
    }

    if (skipped >= count) {
        ctx->eventFailed = TRUE;
    }
}

static void BattleArcade_GiveBerries(ArcadeContext *ctx, Party *party, u8 count) {
    const u16 *items;
    int size;
    u32 set = BattleArcade_GetEffectiveSetIndex(ctx);

    if (set < 3) {
        items = sArcadeItems[0];
        size = NELEMS(gBattleArcadeEarlyBerries);
    } else if (set < 6) {
        items = sArcadeItems[1];
        size = NELEMS(gBattleArcadeMiddleBerries);
    } else {
        items = sArcadeItems[2];
        size = NELEMS(gBattleArcadeLateBerries);
    }

    u16 item = items[ctx->eventRoll % size];
    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        SetMonData(mon, MON_DATA_HELD_ITEM, &item);
    }
}

static void BattleArcade_GiveItems(ArcadeContext *ctx, Party *party, u8 count) {
    const u16 *items;
    int size;
    u32 set = BattleArcade_GetEffectiveSetIndex(ctx);

    if (set < 3) {
        items = sArcadeItems[3];
        size = NELEMS(gBattleArcadeEarlyItems);
    } else if (set < 6) {
        items = sArcadeItems[4];
        size = NELEMS(gBattleArcadeMiddleItems);
    } else {
        items = sArcadeItems[5];
        size = NELEMS(gBattleArcadeLateItems);
    }

    u16 item = items[ctx->eventRoll % size];
    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        SetMonData(mon, MON_DATA_HELD_ITEM, &item);
    }
}

static void BattleArcade_RaiseLevel(ArcadeContext *ctx, Party *party, u8 count) {
    for (int i = 0; i < count; i++) {
        Pokemon *mon = Party_GetMonByIndex(party, i);
        u32 level = GetMonData(mon, MON_DATA_LEVEL, NULL) + 3;
        if (level > MAX_LEVEL) {
            GF_ASSERT(FALSE);
            level = MAX_LEVEL;
        }
        u32 exp = GetMonExpBySpeciesAndLevel(GetMonData(mon, MON_DATA_SPECIES, NULL), level);
        SetMonData(mon, MON_DATA_EXPERIENCE, &exp);
        CalcMonLevelAndStats(mon);
    }
}

static void BattleArcade_SetSun(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = 1001;
}

static void BattleArcade_SetRain(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = WEATHER_RAIN;
}

static void BattleArcade_SetSandstorm(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = WEATHER_SANDSTORM;
}

static void BattleArcade_SetHail(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = WEATHER_UNKNOWN_4;
}

static void BattleArcade_SetFog(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = WEATHER_UNKNOWN_9;
}

static void BattleArcade_SetTrickRoom(ArcadeContext *ctx, Party *party, u8 count) {
    ctx->weather = 1002;
}
