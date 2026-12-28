#include "global.h"

#include "constants/sndseq.h"

#include "battle/battle_022378C0.h"
#include "battle/battle_controller_opponent.h"
#include "battle/battle_link.h"
#include "battle/battle_system.h"

#include "gf_gfx_planes.h"
#include "math_util.h"
#include "overlay_06.h"
#include "particle_system.h"
#include "poke_overlay.h"
#include "unk_02005D10.h"
#include "unk_02026E30.h"
#include "unk_02037C94.h"
#include "unk_0208805C.h"
#include "vram_transfer_manager.h"

FS_EXTERN_OVERLAY(OVY_18);

extern const GraphicsBanks ov12_0226C0D0;
extern const GraphicsBanks ov12_0226C0F8;

void ov12_02239664(void);

GF3DVramMan *ov12_02239644(void) {
    return GF_3DVramMan_Create(HEAP_ID_BATTLE, GF_3D_TEXALLOC_LNK, 2, GF_3D_PLTTALLOC_LNK, 2, ov12_02239664);
}

void ov12_02239664(void) {
    GfGfx_EngineATogglePlanes(GX_PLANEMASK_BG0, GF_PLANE_TOGGLE_ON);
    G2_SetBG0Priority(1);
    G3X_SetShading(GX_SHADING_TOON);
    G3X_AntiAlias(TRUE);
    G3X_AlphaTest(FALSE, 0);
    G3X_AlphaBlend(TRUE);
    G3X_EdgeMarking(FALSE);
    G3X_SetFog(FALSE, GX_FOGBLEND_COLOR_ALPHA, GX_FOGSLOPE_0x8000, 0);
    G3X_SetClearColor(RGB_BLACK, 0, 0x7FFF, 63, FALSE);
    G3_ViewPort(0, 0, 255, 191);
}

void ov12_022396E8(GF3DVramMan *vramMan) {
    GF_3DVramMan_Delete(vramMan);
}

void ov12_022396F0(void) {
    NNSGfdTexKey texKey = NNS_GfdAllocTexVram(0x8000, FALSE, 0);
    NNSGfdPlttKey plttKey = NNS_GfdAllocPlttVram(0xC0, FALSE, 0);

    GF_ASSERT(texKey != NNS_GFD_ALLOC_ERROR_TEXKEY);
    GF_ASSERT(plttKey != NNS_GFD_ALLOC_ERROR_PLTTKEY);

    ParticleSystem_ZeroAll();
}

void ov12_02239730(void *data) {
    BattleSystem *battleSystem = data;

    if (battleSystem->unk240F_0) {
        battleSystem->unk240F_0 = 0;
        G2_BlendNone();
        G2S_BlendNone();
    }

    if (battleSystem->unk240F_1) {
        battleSystem->unk240F_1 = 0;
        GraphicsBanks banks = ov12_0226C0D0;
        GfGfx_SetBanks(&banks);
    }

    if (battleSystem->unk240E_F) {
        battleSystem->unk240E_F = 0;
        GraphicsBanks banks = ov12_0226C0F8;
        GfGfx_SetBanks(&banks);
    }

    PokepicManager_HandleLoadImgAndOrPltt(battleSystem->pokepicManager);
    GF_RunVramTransferTasks();
    SpriteSystem_TransferOam();
    PaletteData_PushTransparentBuffers(battleSystem->palette);
    DoScheduledBgGpuUpdates(battleSystem->bgConfig);
    OS_SetIrqCheckFlag(OS_IE_V_BLANK);
}

void ov12_022397E4(void *data) {
    BattleLinkSetup *link = data;

    PaletteData_PushTransparentBuffers(link->palette);
    GF_RunVramTransferTasks();
    DoScheduledBgGpuUpdates(link->bgConfig);
    OS_SetIrqCheckFlag(OS_IE_V_BLANK);
}

void ov12_02239810(SysTask *task, void *data) {
    BattleSystem *battleSystem = data;

    sub_020399FC(HEAP_ID_BATTLE, battleSystem->bgConfig);
    if (battleSystem->renderMode == 0 || battleSystem->renderMode == 3) {
        if (battleSystem->renderMode == 0) {
            ov06_0221BAF0();
        }

        PokepicManager_DrawAll(battleSystem->pokepicManager);
        SpriteSystem_DrawSprites(battleSystem->gfxHandler);
        SpriteSystem_UpdateTransfer();
        RequestSwap3DBuffers(GX_SORTMODE_MANUAL, GX_BUFFERMODE_Z);
    }
}

void ov12_02239854(SysTask *task, void *data) {
    BattleSystem *battleSystem = data;
    int maxBattlers = BattleSystem_GetMaxBattlers(battleSystem);
    int lowHpMask = 0;
    int flag = BattleSystem_GetCriticalHpMusicFlag(battleSystem);

    if (BattleSystem_GetBattleType(battleSystem) & (BATTLE_TYPE_SAFARI | BATTLE_TYPE_PAL_PARK)) {
        return;
    }

    if (flag & 2) {
        if (flag & 1) {
            StopSE(SEQ_SE_DP_HINSI, 0);
            BattleSystem_SetCriticalHpMusicFlag(battleSystem, 2);
        }
        return;
    }

    for (int i = 0; i < maxBattlers; i++) {
        OpponentData *opponent = BattleSystem_GetOpponentData(battleSystem, i);

        if ((ov12_02261264(opponent) == BATTLER_CONTROLLER_LOCAL && !(BattleSystem_GetBattleSpecial(battleSystem) & BATTLE_SPECIAL_RECORDING))
            || (!BattleSystem_GetBattlerSide(battleSystem, i) && (BattleSystem_GetBattleSpecial(battleSystem) & BATTLE_SPECIAL_RECORDING))) {
            BattleHpBar *bar = OpponentData_GetHpBar(opponent);

            if (bar != NULL && CalculateHpBarColor(bar->hp, bar->maxHp, 48) == 1) {
                lowHpMask |= MaskOfFlagNo(i);
            }
        }
    }

    if (lowHpMask && !BattleSystem_GetCriticalHpMusicFlag(battleSystem)) {
        PlaySE(SEQ_SE_DP_HINSI);
        BattleSystem_SetCriticalHpMusicFlag(battleSystem, 1);
        BattleSystem_SetCriticalHpMusicDelay(battleSystem, 4);
    } else if (!lowHpMask && BattleSystem_GetCriticalHpMusicFlag(battleSystem)) {
        StopSE(SEQ_SE_DP_HINSI, 0);
        BattleSystem_SetCriticalHpMusicFlag(battleSystem, 0);
    }

    if (BattleSystem_GetCriticalHpMusicFlag(battleSystem)) {
        u8 delay = BattleSystem_GetCriticalHpMusicDelay(battleSystem);
        if (!IsSEPlaying(SEQ_SE_DP_HINSI)) {
            if (delay - 1 == 0) {
                PlaySE(SEQ_SE_DP_HINSI);
                BattleSystem_SetCriticalHpMusicDelay(battleSystem, 4);
            } else {
                BattleSystem_SetCriticalHpMusicDelay(battleSystem, delay - 1);
            }
        }
    }
}

void ov12_0223998C(SysTask *task, void *data) {
    BattleSystem *battleSystem = data;

    battleSystem->unk2438 += 3;
    BgSetPosTextAndCommit(battleSystem->bgConfig, GF_BG_LYR_MAIN_1, BG_POS_OP_SET_Y, battleSystem->unk2438);
    if (battleSystem->unk2438 == 0) {
        SysTask_Destroy(task);
    }
}

void ov12_022399BC(void) {
    if (!sub_02039998()) {
        HandleLoadOverlay(FS_OVERLAY_ID(OVY_18), OVY_LOAD_ASYNC);
    }
}
