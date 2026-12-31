#include "constants/battle_menu.h"

#include "battle/battle_022378C0.h"
#include "battle/battle_controller.h"
#include "battle/battle_controller_opponent.h"
#include "battle/battle_input.h"
#include "battle/battle_party_menu.h"
#include "battle/battle_selection.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_02258800.h"

#include "unk_020163E0.h"

void BattleSelection_ReplyAIItem(SysTask *task, void *taskData) {
    BattleBagTask *data = taskData;
    BattleItemUse item;

    // Only the item field is set. The actual choice is stored in trainerAIData
    item.item = 1;
    BattleController_EmitSelectedBagItem(data->battleSystem, data->battler, item);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data->menu->partyMenu->party);
    Heap_Free(data->menu->partyMenu);
    Heap_Free(data->menu);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225F3FC(SysTask *task, void *taskData) {
    BattleBagTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data->menu->partyMenu->party);
    Heap_Free(data->menu->partyMenu);
    Heap_Free(data->menu);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225F434(SysTask *task, void *taskData) {
    BattleBagTask *data = taskData;
    BattleItemUse item;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    item.item = selection;
    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    item.item |= selection << 8;
    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    item.category = selection & 0xF;
    item.target = 0;
    BattleController_EmitSelectedBagItem(data->battleSystem, data->battler, item);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data->menu->partyMenu->party);
    Heap_Free(data->menu->partyMenu);
    Heap_Free(data->menu);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225F4E0(SysTask *task, void *taskData) {
    BattlePartyTask *data = taskData;
    PaletteData *palette = BattleSystem_GetPaletteData(data->battleSystem);

    switch (data->state) {
    case 0: {
        Window *window = BattleSystem_GetWindow(data->battleSystem, 0);
        FillWindowPixelBuffer(window, 0xFF);
        CopyWindowPixelsToVram_TextMode(window);
        data->keyPressed = BattleInput_GetKeyPressed(BattleSystem_GetBattleInput(data->battleSystem));
        sub_0201649C(BattleSystem_GetMessageIcon(data->battleSystem), TRUE);
        PaletteData_BeginPaletteFade(palette, PLTTBUF_MAIN_BG_F | PLTTBUF_MAIN_OBJ_F, 0xC00, -8, 0, 7, RGB_BLACK);
        PaletteData_BeginPaletteFade(palette, PLTTBUF_SUB_BG_F | PLTTBUF_SUB_OBJ_F, 0xFFFF, -8, 0, 16, RGB_BLACK);
        data->state++;
        break;
    }
    case 1: {
        if (PaletteData_GetSelectedBuffersBitmask(palette) != 0) {
            break;
        }
        ov12_02237B0C(data->battleSystem);
        data->menu = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattlePartyMenu));
        data->menu->party = SaveArray_Party_Alloc(HEAP_ID_BATTLE);

        int i;
        if ((BattleSystem_GetBattleType(data->battleSystem) & (BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI)) == (BATTLE_TYPE_LINK | BATTLE_TYPE_MULTI)
            || BattleSystem_GetBattleType(data->battleSystem) == BATTLE_TYPE_FRONTIER_WITH_AI_PARTNER) {
            int first, second;
            if (BattleSystem_GetBattlerType(data->battleSystem, data->battler) == BATTLER_TYPE_PLAYER_SIDE_SLOT_1) {
                first = data->battler;
                second = BattleSystem_GetBattlerIdPartner(data->battleSystem, first);
            } else {
                first = BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler);
                second = data->battler;
            }

            // The first trainer uses even slots and the second uses odd slots
            Pokemon *empty = AllocMonZeroed(HEAP_ID_BATTLE);
            for (i = 0; i < PARTY_SIZE; i++) {
                Party_AddMon(data->menu->party, empty);
            }
            Heap_Free(empty);
            for (i = 0; i < BattleSystem_GetPartySize(data->battleSystem, first); i++) {
                Pokemon *mon = BattleSystem_GetPartyMon(data->battleSystem, first, data->partyOrder[first][i]);
                CopyPokemonToPokemon(mon, Party_GetMonByIndex(data->menu->party, i * 2));
                data->menu->partyOrder[i * 2] = data->partyOrder[first][i];
            }
            for (i = 0; i < BattleSystem_GetPartySize(data->battleSystem, second); i++) {
                Pokemon *mon = BattleSystem_GetPartyMon(data->battleSystem, second, data->partyOrder[second][i]);
                CopyPokemonToPokemon(mon, Party_GetMonByIndex(data->menu->party, i * 2 + 1));
                data->menu->partyOrder[i * 2 + 1] = data->partyOrder[second][i];
            }

            if (BattleSystem_GetBattlerType(data->battleSystem, data->battler) == BATTLER_TYPE_PLAYER_SIDE_SLOT_2) {
                data->menu->slot = 1;
            } else {
                data->menu->slot = 0;
            }
        } else {
            int owner;
            if ((BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_DOUBLES)
                && !(BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_MULTI)) {
                owner = data->battler & 1;
            } else {
                owner = data->battler;
            }
            data->menu->slot = BattleSystem_GetBattlerType(data->battleSystem, data->battler) == BATTLER_TYPE_PLAYER_SIDE_SLOT_2 ? 1 : 0;
            Party *party = BattleSystem_GetParty(data->battleSystem, data->battler);
            for (i = 0; i < Party_GetCount(party); i++) {
                Pokemon *mon = BattleSystem_GetPartyMon(data->battleSystem, owner, data->partyOrder[owner][i]);
                Party_AddMon(data->menu->party, mon);
                data->menu->partyOrder[i] = data->partyOrder[owner][i];
            }
        }
        data->menu->battleSystem = data->battleSystem;
        data->menu->heapId = HEAP_ID_BATTLE;
        data->menu->done = FALSE;
        data->menu->switchBlocked = data->switchBlocked;
        data->menu->doublesSelection = data->doublesSelection;
        data->menu->listMode = data->listMode;
        data->menu->unk22 = data->unk14;
        data->menu->battler = data->battler;
        data->menu->keyPressed = data->keyPressed;
        data->menu->activeSlot = !(data->battlersSwitchingMask & MaskOfFlagNo(data->battler)) ? data->selectedPartySlot[data->battler] : PARTY_SIZE;

        if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_MULTI) {
            data->menu->partnerSlot = PARTY_SIZE;
        } else if (!(data->battlersSwitchingMask & MaskOfFlagNo(BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler)))) {
            data->menu->partnerSlot = data->selectedPartySlot[BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler)];
        } else {
            data->menu->partnerSlot = PARTY_SIZE;
        }

        BattlePartyMenu_Start(data->menu);
        data->state++;
        break;
    }
    case 2:
        if (data->menu->done) {
            ov12_02237BB8(data->battleSystem);
            BattleInput_SetKeyPressed(BattleSystem_GetBattleInput(data->battleSystem), data->menu->keyPressed);
            PaletteData_BeginPaletteFade(palette, PLTTBUF_MAIN_BG_F | PLTTBUF_MAIN_OBJ_F, 0xC00, -8, 7, 0, RGB_BLACK);
            PaletteData_BeginPaletteFade(palette, PLTTBUF_SUB_BG_F | PLTTBUF_SUB_OBJ_F, 0xFFFF, -8, 16, 0, RGB_BLACK);
            data->state++;
        }
        break;
    case 3:
        if (PaletteData_GetSelectedBuffersBitmask(palette) == 0) {
            sub_0201649C(BattleSystem_GetMessageIcon(data->battleSystem), FALSE);
            if (data->menu->slot == PARTY_SIZE) {
                BattleController_EmitPartyMenuResult(data->battleSystem, data->battler, BATTLE_INPUT_CANCEL);
            } else {
                BattleController_EmitPartyMenuResult(data->battleSystem, data->battler, data->menu->partyOrder[data->menu->slot] + 1);
            }
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data->menu->party);
            Heap_Free(data->menu);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}

void ov12_0225F8AC(SysTask *task, void *taskData) {
    BattlePartyTask *data = taskData;
    u32 battleType = BattleSystem_GetBattleType(data->battleSystem);
    int battler = data->battler;
    Party *party;
    int partner;

    if ((battleType & BATTLE_TYPE_TAG) || (battleType & BATTLE_TYPE_MULTI)) {
        partner = battler;
    } else {
        partner = BattleSystem_GetBattlerIdPartner(data->battleSystem, battler);
    }

    int slot = BattleAI_SwitchedSlot(data->battleSystem, battler);
    if (slot == PARTY_SIZE) {
        slot = BattleAI_PostKOSwitchIn(data->battleSystem, battler);
        if (slot == PARTY_SIZE) {
            party = BattleSystem_GetParty(data->battleSystem, data->battler);
            for (slot = 0; slot < Party_GetCount(party); slot++) {
                Pokemon *mon = BattleSystem_GetPartyMon(data->battleSystem, data->battler, slot);
                if (GetMonData(mon, MON_DATA_HP, NULL)
                    && slot != data->selectedPartySlot[battler]
                    && slot != data->selectedPartySlot[partner]) {
                    break;
                }
            }
        }
    }

    BattleController_EmitPartyMenuResult(data->battleSystem, data->battler, slot + 1);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}
