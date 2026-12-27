#include "battle/battle_022378C0.h"
#include "battle/battle_link.h"

#include "gf_gfx_planes.h"
#include "render_window.h"
#include "screen_fade.h"
#include "system.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"
#include "unk_02037C94.h"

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
