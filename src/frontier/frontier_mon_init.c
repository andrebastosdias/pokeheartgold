#include "constants/abilities.h"
#include "constants/items.h"
#include "constants/moves.h"

#include "frontier/frontier_battle.h"

#include "math_util.h"
#include "msgdata.h"
#include "pm_version.h"
#include "pokemon.h"

extern s32 _s32_div_f(s32 dividend, s32 divisor);

static const u16 sItemReplacementList[] = { ITEM_BRIGHTPOWDER, ITEM_LUM_BERRY, ITEM_LEFTOVERS, ITEM_QUICK_CLAW };

u32 FrontierMon_Init(FrontierMon *mon, u16 monId, u32 otId, u32 pid, u8 iv, u8 replacementItemIndex, BOOL replaceItem, enum HeapID heapID, NarcId narc) {
    s32 i;
    FrontierMonNarcData data;

    MI_CpuClear8(mon, sizeof(FrontierMon));
    ov80_02229EF4(&data, monId, narc);
    mon->species = data.species;
    mon->form = data.form;
    if (replaceItem) {
        if (replacementItemIndex >= NELEMS(sItemReplacementList)) {
            replacementItemIndex %= NELEMS(sItemReplacementList);
        }
        mon->item = sItemReplacementList[replacementItemIndex];
    } else {
        mon->item = data.item;
    }

    u32 friendship = FRIENDSHIP_MAX;
    for (i = 0; i < MAX_MON_MOVES; i++) {
        mon->moves[i] = data.moves[i];
        if (data.moves[i] == MOVE_FRUSTRATION) {
            friendship = 0;
        }
    }

    mon->otId = otId;
    u32 pidGen;
    if (pid == 0) {
        do {
            pidGen = LCRandom();
            pidGen |= (u32)LCRandom() << 16;
        } while (data.nature != GetNatureFromPersonality(pidGen)
            || CalcShininessByOtIdAndPersonality(otId, pidGen) == TRUE);
        mon->pid = pidGen;
    } else {
        mon->pid = pid;
        pidGen = pid;
    }

    mon->hpIv = iv;
    mon->atkIv = iv;
    mon->defIv = iv;
    mon->spdIv = iv;
    mon->spAtkIv = iv;
    mon->spDefIv = iv;

    s32 ev = 0;
    for (i = 0; i < NUM_STATS; i++) {
        if (data.evs & MaskOfFlagNo(i)) {
            ev++;
        }
    }
    // Hall doubles can read a blank second record. The runtime returns the dividend for a zero divisor
    ev = _s32_div_f(MAX_EV_SUM, ev);
    if (ev > MAX_EV_PER_STAT) {
        ev = MAX_EV_PER_STAT;
    }
    for (i = 0; i < NUM_STATS; i++) {
        if (data.evs & MaskOfFlagNo(i)) {
            mon->evs[i] = ev;
        }
    }

    mon->ppUp = 0;
    mon->language = gGameLanguage;

    u32 ability = GetMonBaseStat(mon->species, BASE_ABILITY_2);
    if (ability != ABILITY_NONE) {
        if (mon->pid % 2) {
            mon->ability = ability;
        } else {
            mon->ability = GetMonBaseStat(mon->species, BASE_ABILITY_1);
        }
    } else {
        mon->ability = GetMonBaseStat(mon->species, BASE_ABILITY_1);
    }
    mon->friendship = friendship;
    GetSpeciesNameIntoArray(mon->species, heapID, mon->nickname);
    return pidGen;
}
