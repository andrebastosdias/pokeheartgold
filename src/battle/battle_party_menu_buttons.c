#include "constants/global_fieldmap.h"
#include "constants/sndseq.h"

#include "battle/battle_party_menu.h"

#include "list_menu_items.h"
#include "system.h"
#include "unk_02005D10.h"

static BOOL BattlePartyMenuInput_CheckButtonMode(BattlePartyMenuInput *input) {
    if (input->buttonMode == TRUE) {
        return TRUE;
    }

    // The first button press only shows the cursor.
    if (gSystem.newKeys & (PAD_BUTTON_A | PAD_BUTTON_B | PAD_KEY_UP | PAD_KEY_DOWN | PAD_KEY_LEFT | PAD_KEY_RIGHT)) {
        input->buttonMode = TRUE;
        ov12_0226BAFC(input->cursor, input->boxes[input->selection].left, input->boxes[input->selection].width, input->boxes[input->selection].top, input->boxes[input->selection].height);
        PlaySE(SEQ_SE_DP_SELECT);
    }

    return FALSE;
}

static BOOL BattlePartyMenuInput_HasReturnLink(const DpadMenuBox *box, u32 direction) {
    switch (direction) {
    case DIR_NORTH:
        if (box->buttonDown & 0x80) {
            return TRUE;
        }
        break;
    case DIR_SOUTH:
        if (box->buttonUp & 0x80) {
            return TRUE;
        }
        break;
    case DIR_WEST:
        if (box->buttonRight & 0x80) {
            return TRUE;
        }
        break;
    case DIR_EAST:
        if (box->buttonLeft & 0x80) {
            return TRUE;
        }
        break;
    }

    return FALSE;
}

int BattlePartyMenuInput_ReadButtons(BattlePartyMenuInput *input) {
    u8 selection;
    u8 direction;

    if (!BattlePartyMenuInput_CheckButtonMode(input)) {
        return LIST_NOTHING_CHOSEN;
    }

    if (gSystem.newKeys & PAD_KEY_UP) {
        selection = DpadMenuBox_GetNeighborInDirection(input->boxes, NULL, NULL, NULL, NULL, input->selection, DIR_NORTH);
        direction = DIR_NORTH;
    } else if (gSystem.newKeys & PAD_KEY_DOWN) {
        selection = DpadMenuBox_GetNeighborInDirection(input->boxes, NULL, NULL, NULL, NULL, input->selection, DIR_SOUTH);
        direction = DIR_SOUTH;
    } else if (gSystem.newKeys & PAD_KEY_LEFT) {
        selection = DpadMenuBox_GetNeighborInDirection(input->boxes, NULL, NULL, NULL, NULL, input->selection, DIR_WEST);
        direction = DIR_WEST;
    } else if (gSystem.newKeys & PAD_KEY_RIGHT) {
        selection = DpadMenuBox_GetNeighborInDirection(input->boxes, NULL, NULL, NULL, NULL, input->selection, DIR_EAST);
        direction = DIR_EAST;
    } else {
        selection = 0xFF;
    }

    if (selection != 0xFF) {
        u8 directMove = TRUE;

        // A marked edge returns to the previous box when available.
        if (selection & 0x80) {
            if (input->returnSelection != 0xFF) {
                selection = input->returnSelection;
            } else {
                selection ^= 0x80;
            }
        }

        while (TRUE) {
            if (input->enabledMask & (1u << selection)) {
                break;
            }
            directMove = FALSE;
            u8 next = DpadMenuBox_GetNeighborInDirection(input->boxes, NULL, NULL, NULL, NULL, selection, direction) & 0x7F;
            if (next == selection || next == input->selection) {
                selection = input->selection;
                break;
            }
            selection = next;
        }

        if (input->selection != selection) {
            u8 left, top, right, bottom;
            DpadMenuBox_GetPosition(&input->boxes[selection], &left, &top);
            DpadMenuBox_GetDimensions(&input->boxes[selection], &right, &bottom);

            if (BattlePartyMenuInput_HasReturnLink(&input->boxes[selection], direction) == TRUE && directMove) {
                input->returnSelection = input->selection;
            } else {
                input->returnSelection = 0xFF;
            }
            input->selection = selection;
            ov12_0226BAFC(input->cursor, left, right, top, bottom);
            PlaySE(SEQ_SE_DP_SELECT);
        }

        return LIST_NOTHING_CHOSEN;
    }

    if (gSystem.newKeys & PAD_BUTTON_A) {
        return input->selection;
    } else if (gSystem.newKeys & PAD_BUTTON_B) {
        PlaySE(SEQ_SE_DP_DECIDE);
        return LIST_CANCEL;
    }

    return LIST_NOTHING_CHOSEN;
}
