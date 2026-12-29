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
#include "unk_02005D10.h"

void ov12_0225E1FC(SysTask *task, void *taskData) {
    BattleCommandTask *data = taskData;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    if (selection == 0 || selection > BATTLE_INPUT_RUN || selection == BATTLE_INPUT_BAG) {
        ov12_02261EB8(data->battleSystem);
    }
    BattleController_EmitSelectedCommand(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E250(SysTask *task, void *taskData) {
    BattleMoveTask *data = taskData;
    BattleSystem_GetBgConfig(data->battleSystem);
    BattleInput *input = BattleSystem_GetBattleInput(data->battleSystem);
    OpponentData *opponent = BattleSystem_GetOpponentData(data->battleSystem, data->battler);
    int partner = BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler);
    BattleHpBar *partnerBar = partner != data->battler ? BattleSystem_GetHpBar(data->battleSystem, partner) : NULL;

    switch (data->state) {
    case 0: {
        if (BattleInput_CheckFeedbackDone(input) == FALSE) {
            break;
        }
        MsgData *messages = BattleSystem_GetMessageLoader(data->battleSystem);
        BattleMessage msg;
        msg.tag = TAG_NICKNAME;
        msg.param[0] = data->battler | (data->partySlot << 8);
        msg.id = msg_0197_00921;
        BattleSystem_PrintBattleMessage(data->battleSystem, messages, &msg, 0);
        BattleInput_EnableBallGauge(input);

        NARC *bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
        NARC *objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
        BattleInputFightMenu menu;
        for (int i = 0; i < MAX_MON_MOVES; i++) {
            menu.moveNo[i] = data->moves[i];
            menu.pp[i] = data->ppCur[i];
            menu.ppMax[i] = data->ppMax[i];
        }
        menu.battlerType = data->battlerType;
        BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_FIGHT, FALSE, &menu);
        NARC_Delete(bgNarc);
        NARC_Delete(objNarc);
        data->state++;
        break;
    }
    case 1:
        data->selection = BattleInput_CheckTouch(input);
        if (data->selection != -1) {
            PlaySE(SEQ_SE_DP_DECIDE);
            data->state++;
        }
        break;
    case 2:
        if (data->selection != BATTLE_INPUT_CANCEL) {
            if (!(BattleSystem_GetBattleType(data->battleSystem) & BATTLE_TYPE_DOUBLES)) {
                BattleInput_Deadstriped_022698AC(input, 0);
                ov12_02265D74(partnerBar);
                ov12_02264EB4(data->hpBar);
                ov12_02262014(opponent);
            }
            BattleInput_DisableBallGauge(input);
        }
        BattleController_EmitSelectedMove(data->battleSystem, data->battler, data->selection);
        data->state++;
        break;
    case 3:
        data->state++;
        // fallthrough
    default:
        if (ov12_022698B0(input) == TRUE) {
            ov12_0223BB10(data->battleSystem, TRUE);
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}

void ov12_0225E404(SysTask *task, void *taskData) {
    BattleMoveTask *data = taskData;
    u32 battleType = BattleSystem_GetBattleType(data->battleSystem);
    BattleContext *ctx = BattleSystem_GetBattleContext(data->battleSystem);
    int selection;

    if ((battleType & (BATTLE_TYPE_TRAINER | BATTLE_TYPE_ROAMER))
        || (BattleSystem_GetBattleSpecial(data->battleSystem) & BATTLE_SPECIAL_FIRST_RIVAL)
        || BattleSystem_GetBattlerSide(data->battleSystem, data->battler) == BATTLER_SIDE_PLAYER) {
        selection = TrainerAI_Main(data->battleSystem, data->battler);
        if (selection == 0xFF) {
            return;
        }
        selection++;
    } else {
        int choices[MAX_MON_MOVES];
        int count = 0;
        for (int i = 0; i < MAX_MON_MOVES; i++) {
            if (!(data->invalidMoves & MaskOfFlagNo(i))) {
                choices[count] = i + 1;
                count++;
            }
        }
        selection = choices[BattleSystem_Random(data->battleSystem) % count];
        int target = ov12_022506D4(data->battleSystem, ctx, data->battler, data->moves[selection - 1], 1, 0);
        ov12_022582B8(data->battleSystem, ctx, CTX_AI_SELECTED_TARGET, data->battler, target);
    }

    BattleController_EmitSelectedMove(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}
