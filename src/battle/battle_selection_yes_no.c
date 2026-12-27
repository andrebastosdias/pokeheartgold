#include "constants/battle_menu.h"
#include "constants/battle_subscript.h"
#include "constants/message_tags.h"
#include "constants/sndseq.h"
#include "constants/species.h"

#include "battle/battle_02261FD4.h"
#include "battle/battle_controller.h"
#include "battle/battle_hp_bar.h"
#include "battle/battle_input.h"
#include "battle/battle_selection.h"
#include "battle/battle_system.h"

#include "filesystem_files_def.h"
#include "unk_02005D10.h"

void ov12_0225F960(SysTask *task, void *taskData) {
    BattlePartyTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225F980(SysTask *task, void *taskData) {
    BattlePartyTask *data = taskData;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    if (selection == 0 || selection > PARTY_SIZE) {
        ov12_02261EB8(data->battleSystem);
    } else {
        int slot = selection - 1;
        Party *party = BattleSystem_GetParty(data->battleSystem, data->battler);
        if (slot == data->selectedPartySlot[data->battler] || slot == data->doublesSelection) {
            ov12_02261EB8(data->battleSystem);
        } else if (selection > Party_GetCount(party)) {
            ov12_02261EB8(data->battleSystem);
        } else {
            Pokemon *mon = BattleSystem_GetPartyMon(data->battleSystem, data->battler, selection - 1);
            if (GetMonData(mon, MON_DATA_HP, NULL) == 0) {
                ov12_02261EB8(data->battleSystem);
            }
            if (GetMonData(mon, MON_DATA_SPECIES_OR_EGG, NULL) == SPECIES_EGG) {
                ov12_02261EB8(data->battleSystem);
            }
        }
    }
    BattleController_EmitPartyMenuResult(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225FA44(SysTask *task, void *taskData) {
    BattleYesNoTask *data = taskData;
    BattleSystem_GetBgConfig(data->battleSystem);
    BattleInput *input = BattleSystem_GetBattleInput(data->battleSystem);
    OpponentData *opponent = BattleSystem_GetOpponentData(data->battleSystem, data->battler);
    int partner = BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler);
    BattleHpBar *partnerBar = partner != data->battler ? BattleSystem_GetHpBar(data->battleSystem, partner) : NULL;
    NARC *bgNarc;
    NARC *objNarc;

    switch (data->state) {
    case 0:
        if (BattleInput_CheckFeedbackDone(input) == FALSE) {
            break;
        }
        if (data->promptMsg != 0) {
            MsgData *messages = BattleSystem_GetMessageLoader(data->battleSystem);
            BattleMessage msg;
            if (data->yesNoType == YES_NO_GIVE_NICKNAME) {
                msg.tag = TAG_NICKNAME | 0x80;
                msg.param[0] = data->nickname;
            } else {
                msg.tag = TAG_NONE;
            }
            msg.id = data->promptMsg;
            data->printer = BattleSystem_PrintBattleMessage(data->battleSystem, messages, &msg, BattleSystem_GetTextFrameDelay(data->battleSystem));
        }
        data->state = 1;
        break;
    case 1: {
        if (TextPrinterCheckActive(data->printer) && data->promptMsg != 0) {
            break;
        }
        bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
        objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
        BattleInput_DisableBallGauge(input);
        BattleInputTwoOptionMenu menu;
        menu.moveNo = data->move;
        switch (data->yesNoType) {
        case YES_NO_BASIC:
        case YES_NO_GIVE_NICKNAME:
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_YES_NO, FALSE, &menu);
            break;
        case YES_NO_FORGET_MOVE:
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_KEEP_FORGET_MOVE, FALSE, &menu);
            break;
        case YES_NO_GIVE_UP_ON_MOVE:
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_GIVE_UP_ON_MOVE, FALSE, &menu);
            break;
        case YES_NO_NEXT_MON:
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_SWITCH_OR_FLEE, FALSE, &menu);
            break;
        case YES_NO_CHANGE_MON:
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_SWITCH_OR_KEEP, FALSE, &menu);
            break;
        default:
            GF_ASSERT(FALSE);
            break;
        }
        data->state = 2;
        NARC_Delete(bgNarc);
        NARC_Delete(objNarc);
        break;
    }
    case 2:
        data->selection = BattleInput_CheckTouch(input);
        if (data->selection != -1) {
            PlaySE(SEQ_SE_DP_DECIDE);
            data->state = 3;
        }
        break;
    case 3:
        if (BattleInput_CheckFeedbackDone(input) == TRUE) {
            bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
            objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
            ov12_02264EB4(data->hpBar);
            ov12_02262014(opponent);
            ov12_02265D74(partnerBar);
            BattleInput_DisableBallGauge(input);
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_0, FALSE, NULL);
            if (data->selection == BATTLE_INPUT_YES) {
                BattleInput_Deadstriped_022698AC(input, 0);
            }
            data->state = 4;
            NARC_Delete(bgNarc);
            NARC_Delete(objNarc);
        }
        break;
    case 4:
        if (ov12_022698B0(input) == TRUE) {
            BattleController_EmitSelectedCommand(data->battleSystem, data->battler, data->selection);
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}

void ov12_0225FC80(SysTask *task, void *taskData) {
    BattleYesNoTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225FCA0(SysTask *task, void *taskData) {
    BattleYesNoTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225FCC0(SysTask *task, void *taskData) {
    BattleYesNoTask *data = taskData;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    if (selection == 0 || (selection != BATTLE_INPUT_CANCEL && selection != BATTLE_INPUT_YES)) {
        ov12_02261EB8(data->battleSystem);
    }
    BattleController_EmitSelectedCommand(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}
