#include "constants/battle_menu.h"
#include "constants/moves.h"
#include "constants/sndseq.h"

#include "battle/battle_02261FD4.h"
#include "battle/battle_controller.h"
#include "battle/battle_hp_bar.h"
#include "battle/battle_input.h"
#include "battle/battle_selection.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_0224E4FC.h"

#include "filesystem_files_def.h"
#include "unk_02005D10.h"

void ov12_0225E4CC(SysTask *task, void *taskData) {
    BattleMoveTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E4EC(SysTask *task, void *taskData) {
    BattleMoveTask *data = taskData;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    if (selection == 0 || selection > MAX_MON_MOVES) {
        ov12_02261EB8(data->battleSystem);
    } else {
        u16 move = BattleMon_Get(BattleSystem_GetBattleContext(data->battleSystem), data->battler, BMON_DATA_MOVE1 + selection - 1, NULL);
        if (move == MOVE_NONE || move > NUM_MOVES) {
            ov12_02261EB8(data->battleSystem);
        }
    }
    BattleController_EmitSelectedMove(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E568(SysTask *task, void *taskData) {
    BattleTargetTask *data = taskData;
    BattleSystem_GetBgConfig(data->battleSystem);
    OpponentData *opponent = BattleSystem_GetOpponentData(data->battleSystem, data->battler);
    BattleInput *input = BattleSystem_GetBattleInput(data->battleSystem);
    int partner = BattleSystem_GetBattlerIdPartner(data->battleSystem, data->battler);
    BattleHpBar *partnerBar = partner != data->battler ? BattleSystem_GetHpBar(data->battleSystem, partner) : NULL;

    switch (data->state) {
    case 0: {
        if (BattleInput_CheckFeedbackDone(input) == FALSE) {
            break;
        }
        NARC *bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
        NARC *objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
        BattleInputTargetMenu menu;
        for (int i = 0; i < BATTLER_MAX; i++) {
            menu.targetMons[i] = data->targetMon[i];
        }
        menu.battlerType = data->battlerType;
        menu.selectionType = ov12_02266C84(data->range, data->battlerType);
        BattleInput_ChangeMenu(bgNarc, objNarc, input, BATTLE_MENU_TARGET, FALSE, &menu);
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
            ov12_02264EB4(data->hpBar);
            ov12_02262014(opponent);
            ov12_02265D74(partnerBar);
            if (data->shouldHidePanel == TRUE) {
                BattleInput_Deadstriped_022698AC(input, 0);
            }
        }
        data->state++;
        break;
    case 3:
        data->state++;
        // fallthrough
    default:
        if (ov12_022698B0(input) == TRUE) {
            int target = data->selection;
            u32 type = BattleSystem_GetBattleType(data->battleSystem);
            if (target != BATTLE_INPUT_CANCEL) {
                // The menu and result are one-based. Doubles roles start at 2.
                u8 battlerIds[BATTLER_TYPE_ENEMY_SIDE_SLOT_2 + 1];
                ov12_0223C1A0(data->battleSystem, battlerIds);
                if (type & BATTLE_TYPE_DOUBLES) {
                    target = battlerIds[data->selection + 1] + 1;
                } else {
                    target = battlerIds[data->selection - 1] + 1;
                }
            }
            BattleController_EmitSelectedTarget(data->battleSystem, data->battler, target);
            BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
            Heap_Free(data);
            SysTask_Destroy(task);
        }
        break;
    }
}

void ov12_0225E6FC(SysTask *task, void *taskData) {
    BattleTargetTask *data = taskData;
    // Battle context variable 11 holds the target selected for this battler.
    int target = ov12_022581D4(data->battleSystem, BattleSystem_GetBattleContext(data->battleSystem), 11, data->battler) + 1;
    GF_ASSERT(target < BATTLER_MAX + 1);
    BattleController_EmitSelectedTarget(data->battleSystem, data->battler, target);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E740(SysTask *task, void *taskData) {
    BattleTargetTask *data = taskData;
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}

void ov12_0225E760(SysTask *task, void *taskData) {
    BattleTargetTask *data = taskData;
    u8 selection;

    if (ov12_0223BE0C(data->battleSystem, data->battler, &selection) == TRUE) {
        ov12_02261ED4(data->battleSystem);
    }
    if (selection == 0 || selection > BATTLER_MAX) {
        ov12_02261EB8(data->battleSystem);
    } else {
        int target = selection - 1;
        switch (data->range) {
        case RANGE_SINGLE_TARGET:
            if (data->battler == target) {
                ov12_02261EB8(data->battleSystem);
            }
            break;
        case RANGE_SINGLE_TARGET_SPECIAL:
        case RANGE_RANDOM_OPPONENT:
        case RANGE_ADJACENT_OPPONENTS:
        case RANGE_ALL_ADJACENT:
        case RANGE_USER:
        case RANGE_USER_SIDE:
        case RANGE_FIELD:
        case RANGE_OPPONENT_SIDE:
        case RANGE_ALLY:
            break;
        case RANGE_SINGLE_TARGET_USER_SIDE:
            if (BattleSystem_GetBattlerSide(data->battleSystem, data->battler) != BattleSystem_GetBattlerSide(data->battleSystem, target)) {
                ov12_02261EB8(data->battleSystem);
            }
            break;
        case RANGE_FRONT:
            break;
        }
    }
    BattleController_EmitSelectedTarget(data->battleSystem, data->battler, selection);
    BattleController_EmitClearCommand(data->battleSystem, data->battler, data->command);
    Heap_Free(data);
    SysTask_Destroy(task);
}
