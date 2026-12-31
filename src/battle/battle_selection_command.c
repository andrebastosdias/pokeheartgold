#include "constants/battle_menu.h"
#include "constants/message_tags.h"
#include "constants/sndseq.h"

#include "battle/battle_02261FD4.h"
#include "battle/battle_controller.h"
#include "battle/battle_hp_bar.h"
#include "battle/battle_input.h"
#include "battle/battle_selection.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_0224E4FC.h"
#include "battle/trainer_ai.h"
#include "msgdata/msg/msg_0197.h"

#include "filesystem_files_def.h"
#include "pokemon.h"
#include "system.h"
#include "unk_02005D10.h"

void ov12_0225DAD4(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    BattleSystem_GetBgConfig(data->battleSystem);
    BattleInput *input = BattleSystem_GetBattleInput(data->battleSystem);
    OpponentData *opponent = BattleSystem_GetOpponentData(data->battleSystem, data->battler);
    u32 type = BattleSystem_GetBattleType(data->battleSystem);
    int partner = BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler);
    BattleHpBar *partnerBar = partner != data->battler ? BattleSystem_GetHpBar(data->battleSystem, partner) : NULL;
    NARC *bgNarc;
    NARC *objNarc;

    switch (data->state) {
    case 0: {
        BattleInputMove moves;
        for (int i = 0; i < MAX_MON_MOVES; i++) {
            moves.moveNo[i] = data->moves[i];
            moves.pp[i] = data->curPP[i];
            moves.ppMax[i] = data->maxPP[i];
        }
        BattleInput_LoadFightMenuText(BattleSystem_GetBattleInput(data->battleSystem), data->battlerType, &moves);
        data->state++;
        // fallthrough
    }
    case 1: {
        BattleMessage msg;
        MsgData *messages = BattleSystem_GetMessageLoader(data->battleSystem);
        if (type & BATTLE_TYPE_TUTORIAL) {
            switch (ov12_0223BB04(data->battleSystem)) {
            case 0:
                msg.tag = TAG_NICKNAME;
                msg.param[0] = data->battler | (data->partySlot << 8);
                msg.id = msg_0197_00921;
                BattleSystem_PrintBattleMessage(data->battleSystem, messages, &msg, 0);
                data->state = 3;
                break;
            case 1:
                msg.tag = TAG_NONE;
                msg.id = msg_0197_01226 + BattleSystem_GetTrainerGender(data->battleSystem, BATTLER_PLAYER);
                data->printer = BattleSystem_PrintBattleMessage(data->battleSystem, messages, &msg, BattleSystem_GetTextFrameDelay(data->battleSystem));
                data->state = 2;
                break;
            }
        } else {
            if (type & BATTLE_TYPE_SAFARI) {
                msg.tag = TAG_TRNAME;
                msg.param[0] = BattleSystem_GetTrainerIndex(data->battleSystem, data->battler);
                msg.id = msg_0197_00922;
            } else if (type & BATTLE_TYPE_PAL_PARK) {
                msg.tag = TAG_TRNAME;
                msg.param[0] = BattleSystem_GetTrainerIndex(data->battleSystem, data->battler);
                msg.id = msg_0197_01222;
            } else {
                msg.tag = TAG_NICKNAME;
                msg.param[0] = data->battler | (data->partySlot << 8);
                msg.id = msg_0197_00921;
            }
            BattleSystem_PrintBattleMessage(data->battleSystem, messages, &msg, 0);
            data->state = 3;
        }
        break;
    }
    case 2:
        if (!TextPrinterCheckActive(data->printer)) {
            data->state = 3;
        }
        break;
    case 3:
        ov12_02264E84(data->hpBar);
        ov12_02261FD4(opponent, data->battleSystem);
        data->state = 4;
        // fallthrough
    case 4: {
        if (BattleInput_CheckFeedbackDone(input) == FALSE) {
            break;
        }
        bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
        objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
        BattleInputMainMenu menu;
        menu.battlerId = data->battler;
        menu.battlerType = data->battlerType;
        menu.selectedMon = data->partySlot;
        menu.hp = data->curHP;
        menu.maxHp = data->maxHP;
        menu.monIconStatus = data->ballStatusBattler;
        menu.cancelRunDisplay = ov12_0223B580(data->battleSystem, data->battler, data->switchingOrCanPickCommandMask);

        if (opponent->commandMenuShown) {
            BattleInput_Deadstriped_022698AC(input, 1);
            if (BattleSystem_GetBattleSpecial(data->battleSystem) & BATTLE_SPECIAL_FIRST_RIVAL) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_6, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_PAL_PARK) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_PAL_PARK, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_SAFARI) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_8, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_BUG_CONTEST) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_20, FALSE, &menu);
            } else if (menu.battlerType == BATTLER_TYPE_PLAYER_SIDE_SLOT_2 && !(BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_MULTI)) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_4, FALSE, &menu);
            } else {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_3, FALSE, &menu);
            }
            ov12_0223BB64(data->battleSystem, 1);
        } else {
            if (BattleSystem_GetBattleSpecial(data->battleSystem) & BATTLE_SPECIAL_FIRST_RIVAL) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_5, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_PAL_PARK) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_PAL_PARK_INITIAL, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_SAFARI) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_7, FALSE, &menu);
            } else if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_BUG_CONTEST) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_19, FALSE, &menu);
            } else if (menu.battlerType != BATTLER_TYPE_PLAYER_SIDE_SLOT_2) {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_MAIN_INITIAL, FALSE, &menu);
            } else {
                BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_MAIN, FALSE, &menu);
            }
            opponent->commandMenuShown = TRUE;
        }
        BattleInput_SetPartyExpPercents(input, data->expPercents);
        BattleInput_UpdateBallGaugeAnimation(input, data->ballStatus[0], data->ballStatus[1]);
        BattleInput_EnableBallGauge(input);
        NARC_Delete(bgNarc);
        NARC_Delete(objNarc);
        if (partnerBar != NULL) {
            ov12_02265D70(partnerBar);
        }
        data->state = 5;
        break;
    }
    case 5:
        if (gSystem.newKeys & PAD_BUTTON_START) {
            for (int i = 0; i < BattleSystem_GetMaxBattlers(data->battleSystem); i++) {
                ov12_02264C84(&BattleSystem_GetOpponentData(data->battleSystem, i)->hpBar);
            }
        }
        data->selection = BattleInput_CheckTouch(input);
        if (data->selection != -1) {
            data->substate = 10;
            PlaySE(SEQ_SE_DP_DECIDE);
            data->state = 6;
        }
        break;
    case 6:
        if (BattleInput_CheckFeedbackDone(input) != TRUE && data->selection != BATTLE_INPUT_FIGHT) {
            break;
        }
        switch (data->selection) {
        case BATTLE_INPUT_FIGHT:
            if (BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_NO_MOVES) {
                data->state = 7;
            }
            break;
        // Keep the Bag and Pokemon cases separate for matching
        case BATTLE_INPUT_BAG:
            bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
            objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_0, FALSE, NULL);
            BattleInput_Deadstriped_022698AC(input, 0);
            ov12_02265D74(partnerBar);
            ov12_02264EB4(data->hpBar);
            ov12_02262014(opponent);
            NARC_Delete(bgNarc);
            NARC_Delete(objNarc);
            break;
        case BATTLE_INPUT_POKEMON:
            bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
            objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_0, FALSE, NULL);
            BattleInput_Deadstriped_022698AC(input, 0);
            ov12_02265D74(partnerBar);
            ov12_02264EB4(data->hpBar);
            ov12_02262014(opponent);
            NARC_Delete(bgNarc);
            NARC_Delete(objNarc);
            break;
        case BATTLE_INPUT_RUN:
            bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
            objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
            if (BattleInput_GetCancelRunFlag(input) == TRUE) {
                ov12_02265D74(partnerBar);
                data->selection = BATTLE_INPUT_CANCEL;
            }
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_0, FALSE, NULL);
            NARC_Delete(bgNarc);
            NARC_Delete(objNarc);
            break;
        default:
            GF_ASSERT(FALSE);
            break;
        }
        // Overwrites state 7 for BATTLE_TYPE_NO_MOVES
        data->state = 8;
        break;
    case 7:
        if (BattleInput_CheckFeedbackDone(input) == TRUE) {
            bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
            objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
            BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_0, FALSE, NULL);
            BattleInput_Deadstriped_022698AC(input, 0);
            ov12_02265D74(partnerBar);
            ov12_02264EB4(data->hpBar);
            ov12_02262014(opponent);
            BattleInput_DisableBallGauge(input);
            data->state = 8;
            NARC_Delete(bgNarc);
            NARC_Delete(objNarc);
        }
        break;
    case 8:
        if (ov12_022698B0(input) == TRUE) {
            BattleController_EmitSelectedCommand(data->battleSystem, data->battler, data->selection);
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}

void ov12_0225E104(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    int command = TrainerAI_PickCommand(data->battleSystem, data->battler);
    BattleController_EmitSelectedCommand(data->battleSystem, data->battler, command);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E134(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void BattleSelection_SafariCommand(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    int stage = ov12_0223B694(data->battleSystem);
    BattleContext *ctx = BattleSystem_GetBattleContext(data->battleSystem);
    u16 species = BattleMon_Get(ctx, data->battler, BMON_DATA_SPECIES, NULL);
    int rate = GetMonBaseStat(species, BASE_GREAT_MARSH_RATE);
    rate = sSafariEscapeRateStages[stage][0] * rate / sSafariEscapeRateStages[stage][1];
    if (BattleSystem_Random(data->battleSystem) % 255 <= rate) {
        BattleController_EmitSelectedCommand(data->battleSystem, data->battler, BATTLE_INPUT_RUN);
    } else {
        BattleController_EmitSelectedCommand(data->battleSystem, data->battler, BATTLE_INPUT_SAFARI_WATCHING);
    }
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void BattleSelection_PalParkCommand(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    BattleController_EmitSelectedCommand(data->battleSystem, data->battler, BATTLE_INPUT_RUN);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}
