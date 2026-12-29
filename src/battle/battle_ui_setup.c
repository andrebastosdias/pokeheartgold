#include "global.h"

#include "constants/battle_menu.h"

#include "battle/battle_022378C0.h"
#include "battle/battle_input.h"
#include "battle/battle_system.h"
#include "msgdata/msg.naix"

#include "filesystem_files_def.h"
#include "message_printer.h"
#include "overlay_07.h"
#include "render_window.h"
#include "system.h"
#include "touch_pad.h"
#include "unk_020163E0.h"
#include "unk_02016EDC.h"
#include "unk_02026E84.h"
#include "vram_transfer_manager.h"

extern const OamManagerParam sBattleOamManager;
extern const OamCharTransferParam sBattleCharTransfer;
extern const SpriteResourceCountsListUnion sBattleSpriteCounts;
extern const u32 sBattleBackgroundColors[][3];

void ov12_02237F18(OverlayManager *man) {
    BattleSystem *battleSystem = OverlayManager_GetData(man);
    BattleSetup *setup = OverlayManager_GetArgs(man);

    MI_CpuClear16(GetMainBgPlttAddr(), sub_02026E8C());
    MI_CpuClear16(GetSubBgPlttAddr(), sub_02026E9C());
    battleSystem->vramMan = ov12_02239644();
    HBlankInterruptDisable();
    FontID_Alloc(FONT_UNK_4, HEAP_ID_BATTLE);
    battleSystem->hpNumPrinter = (BattleNumberPrinter *)MessagePrinter_New(14, 2, 15, HEAP_ID_BATTLE);
    battleSystem->levelNumPrinter = battleSystem->hpNumPrinter;

    battleSystem->palette = PaletteData_Init(HEAP_ID_BATTLE);
    PaletteData_SetAutoTransparent(battleSystem->palette, TRUE);
    PaletteData_AllocBuffers(battleSystem->palette, PLTTBUF_MAIN_BG, HW_BG_PLTT_SIZE, HEAP_ID_BATTLE);
    PaletteData_AllocBuffers(battleSystem->palette, PLTTBUF_SUB_BG, HW_BG_PLTT_SIZE, HEAP_ID_BATTLE);
    PaletteData_AllocBuffers(battleSystem->palette, PLTTBUF_MAIN_OBJ, 0x1C0, HEAP_ID_BATTLE);
    PaletteData_AllocBuffers(battleSystem->palette, PLTTBUF_SUB_OBJ, HW_OBJ_PLTT_SIZE, HEAP_ID_BATTLE);
    battleSystem->bgConfig = BgConfig_Alloc(HEAP_ID_BATTLE);
    battleSystem->window = AllocWindows(HEAP_ID_BATTLE, 3);

    for (int i = 0; i < BATTLER_MAX; i++) {
        battleSystem->unk1D0[i].unk0 = Heap_Alloc(HEAP_ID_BATTLE, 0xC80);
    }
    GF_CreateVramTransferManager(64, HEAP_ID_BATTLE);

    NARC *bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
    NARC *objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
    battleSystem->battleInput = BattleInput_NewInit(bgNarc, objNarc, battleSystem, BattleSystem_GetTrainerGender(battleSystem, ov12_0223BFC0(battleSystem)), battleSystem->unk1C0);
    NARC_Delete(bgNarc);
    NARC_Delete(objNarc);

    ov12_022387AC(battleSystem, battleSystem->bgConfig);
    AddWindowParameterized(battleSystem->bgConfig, battleSystem->window, GF_BG_LYR_MAIN_1, 2, 19, 27, 4, 11, 31);
    FillWindowPixelBuffer(battleSystem->window, 0xFF);
    Window_DrawMessageBoxWithScrollCursor(battleSystem->window, FALSE, 1, 10);

    battleSystem->spriteRenderer = SpriteSystem_Alloc(HEAP_ID_BATTLE);
    SpriteSystem_Init(battleSystem->spriteRenderer, &sBattleOamManager, &sBattleCharTransfer, 32);
    G2dRenderer_SetObjCharTransferReservedRegion(NNS_G2D_VRAM_TYPE_2DMAIN, GX_OBJVRAMMODE_CHAR_1D_64K);
    G2dRenderer_SetPlttTransferReservedRegion(NNS_G2D_VRAM_TYPE_2DMAIN);
    battleSystem->gfxHandler = SpriteManager_New(battleSystem->spriteRenderer);
    SpriteSystem_InitSprites(battleSystem->spriteRenderer, battleSystem->gfxHandler, 128);
    SpriteSystem_InitManagerWithCapacities(battleSystem->spriteRenderer, battleSystem->gfxHandler, &sBattleSpriteCounts);
    G2dRenderer_SetSubSurfaceCoords(SpriteSystem_GetRenderer(battleSystem->spriteRenderer), 0, FX32_CONST(272));

    BattleInput_LoadDefaultResources(battleSystem->battleInput);
    bgNarc = NARC_New(NARC_a_0_0_7, HEAP_ID_BATTLE);
    objNarc = NARC_New(NARC_a_0_0_8, HEAP_ID_BATTLE);
    BattleInput_ChangeMenu(bgNarc, objNarc, battleSystem->battleInput, BATTLE_MENU_0, TRUE, NULL);
    BattleInput_LoadBallGaugeResources(objNarc, battleSystem->battleInput);
    NARC_Delete(bgNarc);
    NARC_Delete(objNarc);

    battleSystem->pokepicManager = PokepicManager_Create(HEAP_ID_BATTLE);
    PokepicManager_SetPlttBaseAddrAndSize(battleSystem->pokepicManager, 0, 0xC0);
    BattleSystem_HpBar_Init(battleSystem);
    ov12_022396F0();
    battleSystem->unk8C = ov07_0221BEDC(HEAP_ID_BATTLE);
    ov12_022389B8(battleSystem);

    EnableTouchPad();
    InitializeTouchPad(4);
    battleSystem->msgData = NewMsgDataFromNarc(MSGDATA_LOAD_LAZY, NARC_msgdata_msg, msg_0197, HEAP_ID_BATTLE);
    battleSystem->attackMsgData = NewMsgDataFromNarc(MSGDATA_LOAD_LAZY, NARC_msgdata_msg, msg_0003_EVERYWHERE, HEAP_ID_BATTLE);
    battleSystem->msgFormat = MessageFormat_New(HEAP_ID_BATTLE);
    battleSystem->msgBuffer = String_New(320, HEAP_ID_BATTLE);

    MI_CpuCopy16(PaletteData_GetUnfadedBuf(battleSystem->palette, PLTTBUF_MAIN_BG), battleSystem->unk2228, sizeof(battleSystem->unk2228));
    MI_CpuCopy16(PaletteData_GetUnfadedBuf(battleSystem->palette, PLTTBUF_MAIN_OBJ), battleSystem->unk2308, sizeof(battleSystem->unk2308));

    int colorIndex = ov12_0223B52C(battleSystem);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_MAIN_BG, PLTTSEL_BOTH, sBattleBackgroundColors[battleSystem->backgroundId][colorIndex], 0, 0x70);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_MAIN_BG, PLTTSEL_BOTH, sBattleBackgroundColors[battleSystem->backgroundId][colorIndex], 0xC0, 0x100);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_MAIN_OBJ, PLTTSEL_BOTH, sBattleBackgroundColors[battleSystem->backgroundId][colorIndex], 0, 0xDF);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_MAIN_BG, PLTTSEL_TRANSPARENT, RGB_BLACK, 0xA0, 0xC0);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_SUB_BG, PLTTSEL_TRANSPARENT, RGB_BLACK, 0, 0xFF);
    PaletteData_FillPaletteInBuffer(battleSystem->palette, PLTTBUF_SUB_OBJ, PLTTSEL_TRANSPARENT, 0xFFFF, 0, 0xFF);

    battleSystem->msgIcon = sub_020163E0(battleSystem->palette, PM_LCD_TOP, 11, HEAP_ID_BATTLE);
    sub_0201649C(battleSystem->msgIcon, 1);
    battleSystem->unk1C = SysTask_CreateOnMainQueue(ov12_02239810, battleSystem, 60000);
    battleSystem->unk20 = SysTask_CreateOnMainQueue(ov12_02239854, battleSystem, 50000);
    battleSystem->unk24 = SysTask_CreateOnVBlankQueue(ov12_0223998C, battleSystem, 1200);
    battleSystem->unk2438 = -51;

    ov12_0223A620(battleSystem);
    BagCursor_Battle_Init(BattleSystem_GetBagCursor(battleSystem));
    battleSystem->unk1C8 = sub_02016EDC(HEAP_ID_BATTLE, BATTLER_MAX, 0);
    battleSystem->unk1CC = (u32 *)sub_02020654(BATTLER_MAX, HEAP_ID_BATTLE);

    if (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING) {
        for (int i = 0; i < BATTLER_MAX; i++) {
            battleSystem->chatotVoiceParam[i] = setup->chatotVoiceParam[i];
        }
    }
}
