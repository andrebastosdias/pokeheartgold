#include "battle/battle_022378C0.h"

#include "battle/battle_controller.h"
#include "battle/battle_controller_player.h"
#include "battle/battle_io_command.h"
#include "battle/battle_system.h"
#include "battle/overlay_12_0224E4FC.h"
#include "battle/overlay_12_0226BEC4.h"

#include "math_util.h"
#include "message_printer.h"
#include "particle_system.h"
#include "poke_overlay.h"
#include "render_text.h"
#include "screen_fade.h"
#include "touch_pad.h"
#include "unk_02005D10.h"
#include "unk_020163E0.h"
#include "unk_02016EDC.h"
#include "unk_02037C94.h"
#include "vram_transfer_manager.h"

FS_EXTERN_OVERLAY(OVY_6);
FS_EXTERN_OVERLAY(OVY_7);
FS_EXTERN_OVERLAY(OVY_18);

void sub_020302A4(BattleSetup *setup);
BOOL ov07_0221BFE0(u32 *data);
void ov12_022396E8(u32 *data);

enum {
    CTX_TOTAL_TURNS = 3,
    CTX_LEVEL_UP_MONS = 4,
    CTX_TOTAL_TIMES_FAINTED = 6,
    CTX_TOTAL_DAMAGE = 7,
};

static inline void RunLocalBattleStep(BattleSystem *battleSystem) {
    if (battleSystem->isBattleController) {
        battleSystem->battleEnded = BattleContext_Main(battleSystem, battleSystem->ctx);
        BattleSystem_TryRecvMessage(battleSystem, 1);
    }
    for (int i = 0; i < battleSystem->maxBattlers; i++) {
        BattleSystem_ExecuteBattlerCommand(battleSystem, battleSystem->opponentData[i]);
        BattleSystem_TryRecvMessage(battleSystem, 0);
    }
}

BOOL ov12_02238358(OverlayManager *man) {
    BattleSystem *battleSystem = OverlayManager_GetData(man);

    if ((battleSystem->battleType & BATTLE_TYPE_LINK) && !(battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING)) {
        // The Link callback sub_02075534 sets battleEnded on every peer.
        if (battleSystem->isBattleController) {
            BattleContext_Main(battleSystem, battleSystem->ctx);
        }
        for (int i = 0; i < battleSystem->maxBattlers; i++) {
            BattleSystem_ExecuteBattlerCommand(battleSystem, battleSystem->opponentData[i]);
        }
    } else {
        // Local battles and playback can advance twice in a frame.
        RunLocalBattleStep(battleSystem);
        if (!battleSystem->battleEnded) {
            RunLocalBattleStep(battleSystem);
        }
    }

    return battleSystem->battleEnded;
}

void ov12_0223843C(OverlayManager *man) {
    BattleSystem *battleSystem = OverlayManager_GetData(man);
    BattleSetup *setup = OverlayManager_GetArgs(man);
    int i;
    u16 color;

    setup->battleSeed = battleSystem->randTemp;
    setup->battleSpecial = battleSystem->battleSpecial;
    if (!(battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING)) {
        sub_020302A4(setup);
    }

    if (battleSystem->trainerAIOverlayLoaded) {
        ov12_02237ED0(battleSystem, 0);
    }

    if (setup->battleType & (BATTLE_TYPE_NO_EXP | BATTLE_TYPE_CAN_LOSE)) {
        color = RGB_BLACK;
    } else if (battleSystem->battleOutcomeFlag == BATTLE_RESULT_LOSE || battleSystem->battleOutcomeFlag == BATTLE_RESULT_DRAW) {
        color = RGB_WHITE;
    } else {
        color = RGB_BLACK;
    }
    sub_0200FBF4(PM_LCD_TOP, color);
    sub_0200FBF4(PM_LCD_BOTTOM, color);
    BattleSystem_TryChangeForm(battleSystem);
    if (battleSystem->battleOutcomeFlag != BATTLE_RESULT_CAPTURED_MON) {
        ov12_0223B870(battleSystem, Party_GetMonByIndex(battleSystem->trainerParty[BATTLER_ENEMY], 0));
    }

    for (i = 0; i < BATTLER_MAX; i++) {
        Party_Copy(battleSystem->trainerParty[i], setup->party[i]);
        Heap_Free(battleSystem->trainerParty[i]);
        PlayerProfile_Copy(battleSystem->playerProfile[i], setup->profile[i]);
        Heap_Free(battleSystem->playerProfile[i]);
    }

    sub_020164C4(battleSystem->msgIcon);
    Save_Bag_Copy(battleSystem->bag, setup->bag);
    Heap_Free(battleSystem->bag);
    Pokedex_Copy(battleSystem->pokedex, setup->pokedex);
    Heap_Free(battleSystem->pokedex);

    setup->storagePC = battleSystem->storage;
    setup->bagCursor = battleSystem->bagCursor;
    setup->unk1B8 = battleSystem->unk1C0;
    setup->unk_128 = battleSystem->unk98;
    setup->unk_134 = (struct UnkStruct_02067A60 *)battleSystem->unk9C;
    setup->safariBalls = battleSystem->safariBallCnt;

    // Strip the two transient escape flags before returning the result.
    setup->winFlag = battleSystem->battleOutcomeFlag & 0x3F;
    setup->unk_170 = battleSystem->unk243C;
    setup->levelUpFlag = ov12_022581D4(battleSystem, battleSystem->ctx, CTX_LEVEL_UP_MONS, 0);

    // The counters use raw battler IDs 0 and 2 even when Link roles are reversed.
    setup->unk138.totalTurns += ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_TURNS, 0);
    setup->unk138.totalTimesFainted +=
        ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_TIMES_FAINTED, BATTLER_PLAYER)
        + ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_TIMES_FAINTED, BATTLER_PLAYER2);
    setup->unk138.totalDamage +=
        ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_DAMAGE, BATTLER_PLAYER)
        + ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_DAMAGE, BATTLER_PLAYER2);
    setup->unk1B4 = ov12_022581D4(battleSystem, battleSystem->ctx, CTX_TOTAL_TURNS, 0);
    setup->recordingPaused = battleSystem->isRecordingPaused;

    for (i = 0; i < BATTLER_MAX; i++) {
        Heap_Free(battleSystem->unk1D0[i].unk0);
    }
    Heap_Free(battleSystem->msgBuffer);
    PaletteData_FreeBuffers(battleSystem->palette, PLTTBUF_MAIN_BG);
    PaletteData_FreeBuffers(battleSystem->palette, PLTTBUF_SUB_BG);
    PaletteData_FreeBuffers(battleSystem->palette, PLTTBUF_MAIN_OBJ);
    PaletteData_FreeBuffers(battleSystem->palette, PLTTBUF_SUB_OBJ);
    PaletteData_Free(battleSystem->palette);
    DestroyMsgData(battleSystem->msgData);
    DestroyMsgData((MsgData *)battleSystem->unk10);
    MessageFormat_Delete(battleSystem->msgFormat);
    sub_02016F2C(battleSystem->unk1C8);
    ParticleSystem_FreeAll();
    ov07_0221BFE0(battleSystem->unk8C);
    BattleContext_Delete(battleSystem->ctx);
    for (i = 0; i < battleSystem->maxBattlers; i++) {
        OpponentData_Delete(battleSystem, battleSystem->opponentData[i], battleSystem->renderMode);
    }
    PokepicManager_Delete(battleSystem->pokepicManager);
    if (battleSystem->renderMode != 2) {
        ov12_02237B6C(battleSystem);
    }

    TextFlags_SetCanABSpeedUpPrint(FALSE);
    TextFlags_SetAutoScrollParam(0);
    TextFlags_SetCanTouchSpeedUpPrint(FALSE);
    WindowArray_Delete(battleSystem->window, 3);
    Heap_Free(battleSystem->bgConfig);
    Heap_Free(battleSystem->unk220);
    Heap_Free(battleSystem->unk224);
    MessagePrinter_Delete((MessagePrinter *)battleSystem->hpNumPrinter);
    SysTask_Destroy(battleSystem->unk1C);
    SysTask_Destroy(battleSystem->unk20);
    DisableTouchPad();
    ov12_022396E8(battleSystem->unk0);
    SetLCRNGSeed(battleSystem->savedLCRNGSeed);

    if (BattleSystem_GetCriticalHpMusicFlag(battleSystem)) {
        StopSE(SEQ_SE_DP_HINSI, 0);
    }
    sub_0202067C((NNSG2dCellTransferState *)battleSystem->unk1CC);
    if (BattleSystem_IsRecordingPaused(battleSystem)) {
        Sound_SetMasterVolume(127);
    }
    if (battleSystem->playbackTask) {
        ov12_0226BEF0(battleSystem->playbackTask);
    }

    Heap_Free(battleSystem);
    UnloadOverlayByID(FS_OVERLAY_ID(OVY_6));
    UnloadOverlayByID(FS_OVERLAY_ID(OVY_7));
    if (!sub_02039998()) {
        UnloadOverlayByID(FS_OVERLAY_ID(OVY_18));
    }
}
