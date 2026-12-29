#include "battle/battle_party_menu.h"

u8 BattlePartyMenuInput_GetButtonMode(BattlePartyMenuInput *input) {
    return input->buttonMode;
}

void BattlePartyMenuInput_SetButtonMode(BattlePartyMenuInput *input, u8 buttonMode) {
    input->buttonMode = buttonMode;
}

void BattlePartyMenuInput_SetCursor(BattlePartyMenuInput *input, BattleCursor *cursor) {
    input->cursor = cursor;
}

void BattlePartyMenuInput_SetSelection(BattlePartyMenuInput *input, u8 selection) {
    input->selection = selection;
    if (input->buttonMode == TRUE) {
        ov12_0226BAFC(input->cursor, input->boxes[input->selection].left, input->boxes[input->selection].width, input->boxes[input->selection].top, input->boxes[input->selection].height);
    }
}

void BattlePartyMenuInput_ResetSelection(BattlePartyMenuInput *input) {
    input->selection = 0;
    input->returnSelection = 0xFF;
}

void BattlePartyMenuInput_SetLayout(BattlePartyMenuInput *input, const DpadMenuBox *boxes) {
    BattlePartyMenuInput_ResetSelection(input);
    input->boxes = boxes;
    input->enabledMask = 0xFFFFFFFF;
    if (input->buttonMode == TRUE) {
        ov12_0226BAFC(input->cursor, input->boxes[0].left, input->boxes[0].width, input->boxes[0].top, input->boxes[0].height);
    }
}
