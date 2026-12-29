#ifndef POKEHEARTGOLD_BATTLE_CONTROLLER_OPPONENT_H
#define POKEHEARTGOLD_BATTLE_CONTROLLER_OPPONENT_H

#include "battle/battle.h"
#include "battle/battle_message_structs.h"

typedef struct BattlerInit {
    u8 id;
    u8 type;
} BattlerInit;

int Move_CalcVariableDamageType(BattleSystem *battleSystem, BattleContext *ctx, Pokemon *mon, int move);
OpponentData *ov12_02258D74(BattleSystem *battleSystem, BattlerInit *init);
int BattleAI_PostKOSwitchIn(BattleSystem *battleSystem, int battler);
void ov12_02260EA4(BattleSystem *battleSystem, OpponentData *opponentData);
u8 ov12_02261258(OpponentData *opponentData);
void *ov12_02261270(OpponentData *opponentData);
u32 ov12_02261264(OpponentData *opponentData);
BattleHpBar *OpponentData_GetHpBar(OpponentData *opponentData);
BattleCursorPosition *OpponentData_GetCursorPosition(OpponentData *opponentData);
void OpponentData_ResetCursorPosition(OpponentData *opponentData);
void ov12_02261294(OpponentData *opponentData, s32);
void ov12_02261390(BattleSystem *battleSystem, OpponentData *opponentData, ReturnMsgMessage *message, BattleMessage *msg);
void ov12_02261464(BattleSystem *battleSystem, OpponentData *opponentData, SendOutMsgMessage *message, BattleMessage *msg);
void ov12_02261544(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg);
void ov12_022615F0(BattleSystem *battleSystem, OpponentData *opponentData, LeadMonMsgMessage *message, BattleMessage *msg);
void ov12_02261928(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg);
void ov12_022619E4(BattleSystem *battleSystem, OpponentData *opponentData, EscapeMsgMessage *escape, BattleMessage *msg);
void ov12_02261AD4(BattleSystem *battleSystem, OpponentData *opponentData, BattleMessage *msg);

#endif
