#include "constants/game_stats.h"

#include "battle/battle_022378C0.h"
#include "battle/battle_link.h"
#include "battle/battle_system.h"
#include "msgdata/msg.naix"
#include "msgdata/msg/msg_0197.h"

#include "gf_gfx_planes.h"
#include "overlay_05.h"
#include "poke_overlay.h"
#include "render_window.h"
#include "screen_fade.h"
#include "system.h"
#include "text.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"
#include "unk_02037C94.h"
#include "unk_0203A3B0.h"

FS_EXTERN_OVERLAY(OVY_5);

#define LINK_EXCHANGE_TIMEOUT 1800

enum BattleExchangeState {
    EXCHANGE_INIT,
    EXCHANGE_WAIT_FADE_IN,
    EXCHANGE_SYNC,
    EXCHANGE_WAIT_SYNC,
    EXCHANGE_SEND_PRIORITY,
    EXCHANGE_WAIT_PRIORITY,
    EXCHANGE_PREPARE_PROFILE,
    EXCHANGE_SEND_PROFILE,
    EXCHANGE_WAIT_PROFILE,
    EXCHANGE_PREPARE_TRAINER,
    EXCHANGE_SEND_TRAINER,
    EXCHANGE_WAIT_TRAINER,
    EXCHANGE_PREPARE_PARTY,
    EXCHANGE_SEND_PARTY,
    EXCHANGE_WAIT_PARTY,
    EXCHANGE_PREPARE_CHATOT,
    EXCHANGE_SEND_CHATOT,
    EXCHANGE_WAIT_CHATOT,
    EXCHANGE_PREPARE_PAL_PAD,
    EXCHANGE_SEND_PAL_PAD,
    EXCHANGE_WAIT_PAL_PAD,
    EXCHANGE_PREPARE_TRAINER_1,
    EXCHANGE_SEND_TRAINER_1,
    EXCHANGE_WAIT_TRAINER_1,
    EXCHANGE_PREPARE_TRAINER_3,
    EXCHANGE_SEND_TRAINER_3,
    EXCHANGE_WAIT_TRAINER_3,
    EXCHANGE_PREPARE_PARTY_1,
    EXCHANGE_SEND_PARTY_1,
    EXCHANGE_WAIT_PARTY_1,
    EXCHANGE_PREPARE_PARTY_3,
    EXCHANGE_SEND_PARTY_3,
    EXCHANGE_WAIT_PARTY_3,
    EXCHANGE_FINISH,
};

extern const GraphicsBanks sLinkExchangeBanks;
extern const GraphicsModes sLinkExchangeModes;
extern const BgTemplate sLinkExchangeBg;

void ov12_022399D4(OverlayManager *man, BattleSetup *setup) {
    BattleLinkSetup *link = OverlayManager_CreateAndGetData(man, sizeof(BattleLinkSetup), HEAP_ID_BATTLE);
    link->setup = setup;
    link->received = 0;
    link->state = EXCHANGE_INIT;
    link->timeout = 0;

    link->palette = PaletteData_Init(HEAP_ID_BATTLE);
    PaletteData_SetAutoTransparent(link->palette, TRUE);
    PaletteData_AllocBuffers(link->palette, PLTTBUF_MAIN_BG, HW_BG_PLTT_SIZE, HEAP_ID_BATTLE);
    PaletteData_FillPaletteInBuffer(link->palette, PLTTBUF_MAIN_BG, PLTTSEL_BOTH, RGB_BLACK, 0, 256);
    link->bgConfig = BgConfig_Alloc(HEAP_ID_BATTLE);
    link->windows = AllocWindows(HEAP_ID_BATTLE, 1);
    sub_02074EC4(link);

    GfGfx_DisableEngineAPlanes();
    GraphicsBanks banks = sLinkExchangeBanks;
    GfGfx_SetBanks(&banks);
    MI_CpuClear32((void *)HW_BG_VRAM, HW_BG_VRAM_SIZE);
    MI_CpuClear32((void *)HW_DB_BG_VRAM, HW_DB_BG_VRAM_SIZE);
    MI_CpuClear32((void *)HW_OBJ_VRAM, HW_OBJ_VRAM_SIZE);
    MI_CpuClear32((void *)HW_DB_OBJ_VRAM, HW_DB_OBJ_VRAM_SIZE);
    MI_CpuClear16((void *)HW_BG_PLTT, HW_BG_PLTT_SIZE);

    GraphicsModes modes = sLinkExchangeModes;
    SetBothScreensModesAndDisable(&modes);
    BgTemplate bg = sLinkExchangeBg;
    InitBgFromTemplate(link->bgConfig, GF_BG_LYR_MAIN_1, &bg, GF_BG_TYPE_TEXT);
    BgClearTilemapBufferAndCommit(link->bgConfig, GF_BG_LYR_MAIN_1);

    int frame = Options_GetFrame(setup->options);
    ReplaceTransparentTiles(link->bgConfig, GF_BG_LYR_MAIN_1, 1, 10, frame, HEAP_ID_BATTLE);
    PaletteData_LoadNarc(link->palette, NARC_graphic_font, 8, HEAP_ID_BATTLE, PLTTBUF_MAIN_BG, 0x20, 0xB0);
    PaletteData_LoadNarc(link->palette, NARC_graphic_gs_winframe, GetMessageBoxPaletteNARCMember(frame), HEAP_ID_BATTLE, PLTTBUF_MAIN_BG, 0x20, 0xA0);
    PaletteData_FillPaletteInBuffer(link->palette, PLTTBUF_MAIN_BG, PLTTSEL_TRANSPARENT, RGB_BLACK, 0, 256);
    GfGfx_BothDispOn();
    GfGfx_EngineATogglePlanes(GX_PLANEMASK_OBJ, GF_PLANE_TOGGLE_ON);
    GX_SetDispSelect(GX_DISP_SELECT_MAIN_SUB);

    AddWindowParameterized(link->bgConfig, link->windows, GF_BG_LYR_MAIN_1, 2, 19, 27, 4, 11, 31);
    FillWindowPixelBuffer(link->windows, 0xFF);
    Window_DrawMessageBoxWithScrollCursor(link->windows, FALSE, 1, 10);
    MsgData *msgData = NewMsgDataFromNarc(MSGDATA_LOAD_LAZY, NARC_msgdata_msg, msg_0197, HEAP_ID_BATTLE);
    String *message = String_New(256, HEAP_ID_BATTLE);
    ReadMsgDataIntoString(msgData, msg_0197_00923, message);
    AddTextPrinterParameterized(link->windows, FONT_MESSAGE, message, 0, 0, 0, NULL);
    String_Delete(message);
    DestroyMsgData(msgData);

    Main_SetVBlankIntrCB(ov12_022397E4, link);
    PaletteData_BeginPaletteFade(link->palette, PLTTBUF_MAIN_BG_F | PLTTBUF_MAIN_OBJ_F, 0xFFFF, 0, 16, 0, RGB_BLACK);
    link->waitingIcon = WaitingIcon_New(link->windows, 1);
    ov12_0223A7A0();
}

BOOL ov12_02239C28(OverlayManager *man) {
    BattleLinkSetup *link = OverlayManager_GetData(man);
    sub_020399FC(HEAP_ID_BATTLE, link->bgConfig);
    BOOL done = FALSE;

    switch (link->state) {
    case EXCHANGE_INIT:
        SetMasterBrightnessNeutral(PM_LCD_TOP);
        sub_02037930(TRUE);
        link->state++;
        break;
    case EXCHANGE_WAIT_FADE_IN:
        if (PaletteData_GetSelectedBuffersBitmask(link->palette) == 0) {
            link->state++;
        }
        break;
    case EXCHANGE_SYNC:
        sub_02037AC0(LINK_SYNC_START);
        link->state++;
        break;
    case EXCHANGE_WAIT_SYNC:
        if (sub_02037B38(LINK_SYNC_START)) {
            sub_02037AC0(LINK_SYNC_PRIORITY);
            link->timeout = 0;
            link->state++;
        } else if (++link->timeout > LINK_EXCHANGE_TIMEOUT) {
            sub_02039AD8(1);
        }
        break;
    case EXCHANGE_SEND_PRIORITY:
        if (sub_02075074(link, 320) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_PROFILE:
        if (sub_020750E0(link) == TRUE) {
            sub_02037AC0(LINK_SYNC_PROFILE);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_PROFILE:
        if (sub_02075108(link) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_TRAINER:
        if (sub_0207514C(link) == TRUE) {
            sub_02037AC0(LINK_SYNC_TRAINER);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_TRAINER:
        if (sub_02075178(link) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_PARTY:
        if (sub_020751B8(link) == TRUE) {
            sub_02037AC0(LINK_SYNC_PARTY);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_PARTY:
        if (sub_020751DC(link) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_CHATOT:
        if (sub_02075220(link) == TRUE) {
            sub_02037AC0(LINK_SYNC_CHATOT);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_CHATOT:
        if (sub_02075248(link) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_PAL_PAD:
        if (sub_0207527C(link) == TRUE) {
            sub_02037AC0(LINK_SYNC_PAL_PAD);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_PAL_PAD:
        if (sub_020752D8(link) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_TRAINER_1:
        // Peer 0 sends both opposing trainers and their parties in Link Frontier
        if (!(link->setup->battleType & BATTLE_TYPE_FRONTIER)) {
            link->state = EXCHANGE_FINISH;
            break;
        }
        if (sub_0203769C() != 0) {
            sub_02037AC0(LINK_SYNC_TRAINER_1);
            link->state++;
        } else if (sub_0207531C(link, BATTLER_ENEMY) == TRUE) {
            sub_02037AC0(LINK_SYNC_TRAINER_1);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_TRAINER_1:
        link->received = 1;
        if (sub_0203769C() != 0) {
            if (sub_02037B38(LINK_SYNC_TRAINER_1) == TRUE) {
                link->state++;
            }
        } else if (sub_02075350(link, BATTLER_ENEMY, LINK_SYNC_TRAINER_1) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_TRAINER_3:
        if (sub_0203769C() != 0) {
            sub_02037AC0(LINK_SYNC_TRAINER_3);
            link->state++;
        } else if (sub_0207531C(link, BATTLER_ENEMY2) == TRUE) {
            sub_02037AC0(LINK_SYNC_TRAINER_3);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_TRAINER_3:
        link->received = 1;
        if (sub_0203769C() != 0) {
            if (sub_02037B38(LINK_SYNC_TRAINER_3) == TRUE) {
                link->state++;
            }
        } else if (sub_02075350(link, BATTLER_ENEMY2, LINK_SYNC_TRAINER_3) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_PARTY_1:
        if (sub_0203769C() != 0) {
            sub_02037AC0(LINK_SYNC_PARTY_1);
            link->state++;
        } else if (sub_020753A8(link, BATTLER_ENEMY) == TRUE) {
            sub_02037AC0(LINK_SYNC_PARTY_1);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_PARTY_1:
        link->received = 1;
        if (sub_0203769C() != 0) {
            if (sub_02037B38(LINK_SYNC_PARTY_1) == TRUE) {
                link->state++;
            }
        } else if (sub_020753D4(link, BATTLER_ENEMY, LINK_SYNC_PARTY_1) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_PREPARE_PARTY_3:
        if (sub_0203769C() != 0) {
            sub_02037AC0(LINK_SYNC_PARTY_3);
            link->state++;
        } else if (sub_020753A8(link, BATTLER_ENEMY2) == TRUE) {
            sub_02037AC0(LINK_SYNC_PARTY_3);
            link->state++;
        }
        break;
    case EXCHANGE_SEND_PARTY_3:
        link->received = 1;
        if (sub_0203769C() != 0) {
            if (sub_02037B38(LINK_SYNC_PARTY_3) == TRUE) {
                link->state++;
            }
        } else if (sub_020753D4(link, BATTLER_ENEMY2, LINK_SYNC_PARTY_3) == TRUE) {
            link->state++;
        }
        break;
    case EXCHANGE_WAIT_PRIORITY:
    case EXCHANGE_WAIT_PROFILE:
    case EXCHANGE_WAIT_TRAINER:
    case EXCHANGE_WAIT_PARTY:
    case EXCHANGE_WAIT_CHATOT:
    case EXCHANGE_WAIT_PAL_PAD:
    case EXCHANGE_WAIT_TRAINER_1:
    case EXCHANGE_WAIT_TRAINER_3:
    case EXCHANGE_WAIT_PARTY_1:
    case EXCHANGE_WAIT_PARTY_3:
        if (link->received == sub_02037454()) {
            if (link->state == EXCHANGE_WAIT_PAL_PAD) {
                for (int i = 0; i < BATTLER_MAX; i++) {
                    Heap_Free(link->palPad[i]);
                }
            }
            link->received = 0;
            link->timeout = 0;
            link->state++;
            if (link->state == EXCHANGE_FINISH) {
                PaletteData_BeginPaletteFade(link->palette, PLTTBUF_MAIN_BG_F | PLTTBUF_MAIN_OBJ_F, 0xFFFF, 0, 0, 16, RGB_BLACK);
            }
        } else if (++link->timeout > LINK_EXCHANGE_TIMEOUT) {
            sub_02039AD8(1);
        }
        break;
    case EXCHANGE_FINISH:
        if (PaletteData_GetSelectedBuffersBitmask(link->palette) == 0) {
            done = TRUE;
            WaitingIcon_Destroy(link->waitingIcon);
            sub_02037930(FALSE);
        }
        break;
    }

    return done;
}

void ov12_0223A088(OverlayManager *man) {
    BattleLinkSetup *link = OverlayManager_GetData(man);
    Main_SetVBlankIntrCB(NULL, NULL);
    sub_0200FBF4(PM_LCD_TOP, RGB_BLACK);
    PaletteData_FreeBuffers(link->palette, PLTTBUF_MAIN_BG);
    PaletteData_Free(link->palette);
    WindowArray_Delete(link->windows, 1);
    GfGfx_EngineATogglePlanes(GX_PLANEMASK_BG1, GF_PLANE_TOGGLE_OFF);
    FreeBgTilemapBuffer(link->bgConfig, GF_BG_LYR_MAIN_1);
    Heap_Free(link->bgConfig);
    Heap_Free(link);
}

static inline void AllocLinkScreen(BattleSystem *battleSystem) {
    battleSystem->linkScreen = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleLinkScreen));
    MI_CpuClearFast(battleSystem->linkScreen, sizeof(BattleLinkScreen));
}

BOOL ov12_0223A0D4(OverlayManager *man) {
    BattleSystem *battleSystem = OverlayManager_CreateAndGetData(man, sizeof(BattleSystem), HEAP_ID_BATTLE);
    BattleSetup *setup = OverlayManager_GetArgs(man);

    MI_CpuClearFast(battleSystem, sizeof(BattleSystem));
    ov12_02238A68(battleSystem, setup);
    if (!(battleSystem->battleType & BATTLE_TYPE_LINK)
        || (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING)
        || (battleSystem->battleType & BATTLE_TYPE_FRONTIER)) {
        sub_0203A914();
        return FALSE;
    }

    HandleLoadOverlay(FS_OVERLAY_ID(OVY_5), OVY_LOAD_ASYNC);
    if (!(battleSystem->battleType & BATTLE_TYPE_MULTI)) {
        return FALSE;
    }

    AllocLinkScreen(battleSystem);
    u8 localId = sub_0203769C();
    // The partner screen puts the two parties in slots 0 and 2
    switch (sub_020378AC(localId)) {
    case 0:
    case 3:
        battleSystem->linkScreen->party[0] = battleSystem->trainerParty[localId];
        battleSystem->linkScreen->party[2] = battleSystem->trainerParty[BattleSystem_GetBattlerIdPartner(battleSystem, localId)];
        break;
    case 1:
    case 2:
        battleSystem->linkScreen->party[0] = battleSystem->trainerParty[BattleSystem_GetBattlerIdPartner(battleSystem, localId)];
        battleSystem->linkScreen->party[2] = battleSystem->trainerParty[localId];
        break;
    }
    battleSystem->linkScreen->heapId = HEAP_ID_BATTLE;
    battleSystem->linkScreen->type = LINK_SCREEN_PARTNER;
    switch (sub_020378AC(localId)) {
    case 0:
    case 3:
        battleSystem->linkScreen->layout = 0;
        break;
    case 1:
    case 2:
        battleSystem->linkScreen->layout = 1;
        break;
    }

    ov05_0221BA00(battleSystem->linkScreen);
    return TRUE;
}

static inline BOOL FinishLinkScreen(BattleSystem *battleSystem) {
    if (battleSystem->linkScreen->done) {
        for (int i = 0; i < BATTLER_MAX; i++) {
            if (battleSystem->linkScreen->name[i] != NULL) {
                Heap_Free(battleSystem->linkScreen->name[i]);
            }
        }
        Heap_Free(battleSystem->linkScreen);
        return TRUE;
    }
    return FALSE;
}

BOOL ov12_0223A218(OverlayManager *man) {
    return FinishLinkScreen(OverlayManager_GetData(man));
}

BOOL ov12_0223A260(OverlayManager *man) {
    BattleSystem *battleSystem = OverlayManager_GetData(man);
    OverlayManager_GetArgs(man);

    if (!(battleSystem->battleType & BATTLE_TYPE_LINK)
        || (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING)
        || (battleSystem->battleType & BATTLE_TYPE_FRONTIER)) {
        sub_0203A914();
        return FALSE;
    }

    u8 localId = sub_0203769C();
    AllocLinkScreen(battleSystem);
    if (battleSystem->battleType & BATTLE_TYPE_MULTI) {
        for (int i = 0; i < BATTLER_MAX; i++) {
            battleSystem->linkScreen->party[sub_020378AC(i)] = battleSystem->trainerParty[i];
            battleSystem->linkScreen->name[sub_020378AC(i)] = PlayerProfile_GetPlayerName_NewString(battleSystem->playerProfile[i], HEAP_ID_BATTLE);
        }
        battleSystem->linkScreen->heapId = HEAP_ID_BATTLE;
        battleSystem->linkScreen->type = LINK_SCREEN_VERSUS;
        battleSystem->linkScreen->layout = 1;
    } else {
        battleSystem->linkScreen->party[sub_020378AC(localId)] = battleSystem->trainerParty[localId];
        battleSystem->linkScreen->party[sub_020378AC(localId ^ 1)] = battleSystem->trainerParty[localId ^ 1];
        battleSystem->linkScreen->name[sub_020378AC(localId)] = PlayerProfile_GetPlayerName_NewString(battleSystem->playerProfile[localId], HEAP_ID_BATTLE);
        battleSystem->linkScreen->name[sub_020378AC(localId ^ 1)] = PlayerProfile_GetPlayerName_NewString(battleSystem->playerProfile[localId ^ 1], HEAP_ID_BATTLE);
        battleSystem->linkScreen->heapId = HEAP_ID_BATTLE;
        battleSystem->linkScreen->type = LINK_SCREEN_VERSUS;
        battleSystem->linkScreen->layout = 0;
    }

    ov05_0221BA00(battleSystem->linkScreen);
    return TRUE;
}

BOOL ov12_0223A3A8(OverlayManager *man) {
    return FinishLinkScreen(OverlayManager_GetData(man));
}

static inline void InitLinkResultScreen(BattleLinkScreen *screen, BattleSetup *setup, int layout) {
    screen->heapId = HEAP_ID_BATTLE;
    screen->type = LINK_SCREEN_RESULT;
    screen->layout = layout;
    if (setup->winFlag != BATTLE_OUTCOME_PLAYER_FLED) {
        screen->result = setup->winFlag;
    } else {
        screen->result = BATTLE_OUTCOME_DRAW;
    }
}

BOOL ov12_0223A3F0(OverlayManager *man) {
    BattleSetup *setup = OverlayManager_GetArgs(man);
    if (!(setup->battleType & BATTLE_TYPE_LINK)
        || (setup->battleSpecial & BATTLE_SPECIAL_RECORDING)
        || (setup->battleType & BATTLE_TYPE_FRONTIER)) {
        return FALSE;
    }

    u8 localId = sub_0203769C();
    HandleLoadOverlay(FS_OVERLAY_ID(OVY_5), OVY_LOAD_ASYNC);
    BattleLinkScreen *screen = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleLinkScreen));
    setup->linkScreen = screen;
    MI_CpuClearFast(screen, sizeof(BattleLinkScreen));
    screen->setup = setup;

    switch (setup->winFlag) {
    case BATTLE_OUTCOME_WIN:
        if (!sub_02039998()) {
            GameStats_Inc(setup->gameStats, GAME_STAT_LOCAL_LINK_BATTLE_WINS);
        } else {
            GameStats_Inc(setup->gameStats, GAME_STAT_WIFI_BATTLE_WINS);
        }
        break;
    case BATTLE_OUTCOME_LOSE:
        if (!sub_02039998()) {
            GameStats_Inc(setup->gameStats, GAME_STAT_LOCAL_LINK_BATTLE_LOSSES);
        } else {
            GameStats_Inc(setup->gameStats, GAME_STAT_WIFI_BATTLE_LOSSES);
        }
        break;
    case BATTLE_OUTCOME_DRAW:
    case BATTLE_OUTCOME_PLAYER_FLED:
        if (!sub_02039998()) {
            GameStats_Inc(setup->gameStats, GAME_STAT_LOCAL_LINK_BATTLE_DRAWS);
        } else {
            GameStats_Inc(setup->gameStats, GAME_STAT_WIFI_BATTLE_DRAWS);
        }
        break;
    }

    if (setup->battleType & BATTLE_TYPE_MULTI) {
        for (int i = 0; i < BATTLER_MAX; i++) {
            screen->party[sub_020378AC(i)] = setup->party[i];
            screen->name[sub_020378AC(i)] = PlayerProfile_GetPlayerName_NewString(setup->profile[i], HEAP_ID_BATTLE);
        }
        InitLinkResultScreen(screen, setup, 1);
    } else {
        screen->party[sub_020378AC(localId)] = setup->party[localId];
        screen->party[sub_020378AC(localId ^ 1)] = setup->party[localId ^ 1];
        screen->name[sub_020378AC(localId)] = PlayerProfile_GetPlayerName_NewString(setup->profile[localId], HEAP_ID_BATTLE);
        screen->name[sub_020378AC(localId ^ 1)] = PlayerProfile_GetPlayerName_NewString(setup->profile[localId ^ 1], HEAP_ID_BATTLE);
        InitLinkResultScreen(screen, setup, 0);
    }
    screen->unk2C = setup->unk1B2;

    ov05_0221BA00(screen);
    return TRUE;
}

BOOL ov12_0223A5E4(OverlayManager *man) {
    BattleSetup *setup = OverlayManager_GetArgs(man);
    BattleLinkScreen *screen = setup->linkScreen;

    if (screen->done) {
        for (int i = 0; i < BATTLER_MAX; i++) {
            if (screen->name[i] != NULL) {
                Heap_Free(screen->name[i]);
            }
        }
        Heap_Free(screen);
        return TRUE;
    }
    return FALSE;
}
