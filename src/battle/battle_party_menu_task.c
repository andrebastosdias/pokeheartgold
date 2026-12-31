#include "battle/battle_party_menu.h"
#include "battle/battle_system.h"

#include "systask_environment.h"

static void BattlePartyMenu_Task(SysTask *task, void *taskData);

void BattlePartyMenu_Start(BattlePartyMenu *menu) {
    if (menu->slot > PARTY_SIZE - 1) {
        menu->slot = 0;
    }

    SysTask *task = CreateSysTaskAndEnvironment(BattlePartyMenu_Task, sizeof(BattlePartyMenuData), 0, menu->heapId);
    BattlePartyMenuData *data = SysTask_GetData(task);
    memset(data, 0, sizeof(BattlePartyMenuData));
    data->menu = menu;
    data->bgConfig = BattleSystem_GetBgConfig(menu->battleSystem);
    data->palette = BattleSystem_GetPaletteData(menu->battleSystem);
    data->state = BATTLE_PARTY_STATE_INIT;
    data->initialSlot = menu->slot;
    data->canToggleContestMoves = 0;
    data->battlerType = BattleSystem_GetBattlerType(menu->battleSystem, menu->battler);
}

static void BattlePartyMenu_Task(SysTask *task, void *taskData) {
    BattlePartyMenuData *data = taskData;

    switch (data->state) {
    case BATTLE_PARTY_STATE_INIT:
        data->state = BattlePartyMenu_Init(data);
        break;
    case BATTLE_PARTY_STATE_SELECT_SLOT:
        data->state = BattlePartyMenu_HandleSlot(data);
        break;
    case BATTLE_PARTY_STATE_SELECT_ACTION:
        data->state = BattlePartyMenu_HandleAction(data);
        break;
    case BATTLE_PARTY_STATE_SUMMARY:
        data->state = ov08_0221C3C8(data);
        break;
    case BATTLE_PARTY_STATE_MOVES:
        data->state = ov08_0221C488(data);
        break;
    case BATTLE_PARTY_STATE_MOVE_DETAIL:
        data->state = ov08_0221C58C(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_PARTY:
        data->state = BattlePartyMenu_ShowParty(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_ACTIONS:
        data->state = BattlePartyMenu_ShowActions(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_SUMMARY:
        data->state = ov08_0221C930(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_MOVES:
        data->state = ov08_0221C93C(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_MOVE_DETAIL:
        data->state = ov08_0221C948(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_MOVE_SELECTION:
        data->state = ov08_0221C954(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_FORGET_MOVE:
        data->state = ov08_0221C978(data);
        break;
    case BATTLE_PARTY_STATE_SHOW_PP_MOVES:
        data->state = ov08_0221C9A4(data);
        break;
    case BATTLE_PARTY_STATE_14:
        data->state = ov08_0221C9C8(data);
        break;
    case BATTLE_PARTY_STATE_PRINT_MESSAGE:
        data->state = BattlePartyMenu_PrintMessage(data);
        break;
    case BATTLE_PARTY_STATE_ERASE_MESSAGE:
        data->state = BattlePartyMenu_EraseMessage(data);
        break;
    case BATTLE_PARTY_STATE_WAIT_PRINTER:
        data->state = BattlePartyMenu_WaitForPrinter(data);
        break;
    case BATTLE_PARTY_STATE_WAIT_DISMISS:
        data->state = BattlePartyMenu_WaitForDismiss(data);
        break;
    case BATTLE_PARTY_STATE_SELECT_MOVE:
        data->state = ov08_0221C604(data);
        break;
    case BATTLE_PARTY_STATE_CONFIRM_FORGET_MOVE:
        data->state = BattlePartyMenu_HandleForgetMove(data);
        break;
    case BATTLE_PARTY_STATE_SELECT_PP_MOVE:
        data->state = BattlePartyMenu_HandlePPMove(data);
        break;
    case BATTLE_PARTY_STATE_WAIT_BUTTON:
        data->state = BattlePartyMenu_WaitForButton(data);
        break;
    case BATTLE_PARTY_STATE_ITEM_EFFECT:
        data->state = ov08_0221CA90(data);
        break;
    case BATTLE_PARTY_STATE_ALL_PP_EFFECT:
        data->state = ov08_0221CC38(data);
        break;
    case BATTLE_PARTY_STATE_FADE_OUT:
        data->state = BattlePartyMenu_FadeOut(data);
        break;
    case BATTLE_PARTY_STATE_EXIT:
        if (BattlePartyMenu_Exit(task, data) == TRUE) {
            return;
        }
        break;
    }

    ov08_0222145C(data);
    SpriteSystem_DrawSprites(data->spriteManager);
    ov08_022220FC(data);
}
