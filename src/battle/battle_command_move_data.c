#include "battle/battle_command.h"

const u8 sTrumpCardPowerTable[] = { 200, 80, 60, 50, 40 };

ATTRIBUTE_ALIGN(4)
const u16 sProtectSuccessChance[] = { 0xFFFF, 0x7FFF, 0x3FFF, 0x1FFF };

// Upper bound in 64ths of maximum HP and the corresponding power.
const u8 sFlailDamageTable[][2] = {
    { 1,  200 },
    { 5,  150 },
    { 12, 100 },
    { 21, 80  },
    { 42, 40  },
    { 64, 20  },
};
