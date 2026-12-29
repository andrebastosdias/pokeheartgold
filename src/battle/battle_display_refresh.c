#include "constants/sndseq.h"

#include "battle/battle_controller.h"
#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

#include "sound.h"
#include "unk_02005D10.h"

void ov12_0225B3A0(BattleSystem *battleSystem, OpponentData *opponentData, MoveAnimation *move) {
    BattleSpriteData data;
    ov12_02261CA8(battleSystem, move, &data, opponentData->battlerId);
    ov07_02234A20(&data, HEAP_ID_BATTLE);
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, move->command);
}

void ov12_0225B3D4(BattleSystem *battleSystem, OpponentData *opponentData, MoveHitSoundMessage *message) {
    int pan = opponentData->battlerType & BATTLER_TYPE_IS_ENEMY ? 117 : -117;
    switch (message->effectiveness) {
    case 0:
        sub_0200602C(SEQ_SE_DP_KOUKA_M, pan);
        break;
    case 2:
        sub_0200602C(SEQ_SE_DP_KOUKA_H, pan);
        break;
    case 1:
        sub_0200602C(SEQ_SE_DP_KOUKA_L, pan);
        break;
    }
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
}

void ov12_0225B434(BattleSystem *battleSystem, OpponentData *opponentData, MusicPlayMessage *message) {
    PlayBGM(message->bgmID);
    BattleController_EmitClearCommand(battleSystem, opponentData->battlerId, message->command);
}
