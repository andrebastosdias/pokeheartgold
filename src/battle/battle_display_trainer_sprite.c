#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

ManagedSprite *ov12_02261B2C(BattleSystem *battleSystem, int position, int trainerClass, int battlerType, BOOL useAlternate, s16 x, s16 y) {
    SpriteSystem *spriteSystem = BattleSystem_GetSpriteSystem(battleSystem);
    SpriteManager *manager = BattleSystem_GetSpriteManager(battleSystem);
    PaletteData *palette = BattleSystem_GetPaletteData(battleSystem);
    int facing = position & BATTLER_TYPE_IS_ENEMY ? MON_PIC_FACING_FRONT : MON_PIC_FACING_BACK;

    return sub_02070C24(spriteSystem, manager, palette, x, y, trainerClass, facing, useAlternate, battlerType, HEAP_ID_BATTLE);
}
