#include "battle/battle_controller_opponent.h"

BattleCursorPosition *OpponentData_GetCursorPosition(OpponentData *opponentData) {
    return &opponentData->cursorPosition;
}

void OpponentData_ResetCursorPosition(OpponentData *opponentData) {
    MI_CpuFill8(&opponentData->cursorPosition, 0, sizeof(opponentData->cursorPosition));
}
