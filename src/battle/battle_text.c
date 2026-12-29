#include "battle/battle_022378C0.h"

#include "render_text.h"

void ov12_0223A620(BattleSystem *battleSystem) {
    if ((battleSystem->battleType & (BATTLE_TYPE_LINK | BATTLE_TYPE_TUTORIAL)) || (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING)) {
        TextFlags_SetAutoScrollParam(AUTO_SCROLL_ENABLE);
        TextFlags_SetCanABSpeedUpPrint(TRUE);
        TextFlags_SetCanTouchSpeedUpPrint(FALSE);
    } else {
        TextFlags_SetAutoScrollParam(AUTO_SCROLL_ENABLE | AUTO_SCROLL_SPEEDUP);
        TextFlags_SetCanABSpeedUpPrint(TRUE);
        TextFlags_SetCanTouchSpeedUpPrint(TRUE);
    }
}
