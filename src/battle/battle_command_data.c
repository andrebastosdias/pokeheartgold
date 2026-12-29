#include "constants/moves.h"

#include "battle/battle_command.h"

// Maximum weight and power. The last row selects the handler's default power.
const u16 sLowKickDamageTable[][2] = {
    { 100,    20     },
    { 250,    40     },
    { 500,    60     },
    { 1000,   80     },
    { 2000,   100    },
    { 0xFFFF, 0xFFFF },
};

const BattleCommandData sBattleCommandData = {
    .naturePowerMoves = {
                         [TERRAIN_PLAIN] = MOVE_EARTHQUAKE,
                         [TERRAIN_SAND] = MOVE_EARTHQUAKE,
                         [TERRAIN_GRASS] = MOVE_SEED_BOMB,
                         [TERRAIN_PUDDLE] = MOVE_SEED_BOMB,
                         [TERRAIN_MOUNTAIN] = MOVE_ROCK_SLIDE,
                         [TERRAIN_CAVE] = MOVE_ROCK_SLIDE,
                         [TERRAIN_SNOW] = MOVE_BLIZZARD,
                         [TERRAIN_WATER] = MOVE_HYDRO_PUMP,
                         [TERRAIN_ICE] = MOVE_ICE_BEAM,
                         [TERRAIN_BUILDING] = MOVE_TRI_ATTACK,
                         [TERRAIN_GREAT_MARSH] = MOVE_MUD_BOMB,
                         [TERRAIN_UNKNOWN] = MOVE_AIR_SLASH,
                         [TERRAIN_OTHERS] = MOVE_TRI_ATTACK,
                         },
    // Numerator and denominator.
    .safariCatchRateStages = {
                         { 10, 40 },
                         { 10, 35 },
                         { 10, 30 },
                         { 10, 25 },
                         { 10, 20 },
                         { 10, 15 },
                         { 10, 10 },
                         { 15, 10 },
                         { 20, 10 },
                         { 25, 10 },
                         { 30, 10 },
                         { 35, 10 },
                         { 40, 10 },
                         },
};
