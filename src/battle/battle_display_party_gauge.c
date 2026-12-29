#include "battle/battle_display.h"
#include "battle/battle_display_tasks.h"

static inline void StartPartyGaugeTask(BattleSystem *battleSystem, OpponentData *opponentData, PartyGaugeData *message, BOOL show, BOOL switching) {
    BattlePartyGaugeTask *data = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattlePartyGaugeTask));
    data->state = 0;
    data->battleSystem = battleSystem;
    data->command = message->command;
    data->battler = opponentData->battlerId;
    data->battlerType = opponentData->battlerType;
    if (show) {
        for (int i = 0; i < PARTY_SIZE; i++) {
            data->status[i] = message->status[i];
        }
    }
    data->switching = switching;
    SysTask_CreateOnMainQueue(show ? ov12_02260BA0 : ov12_02260C58, data, 0);
}

void ov12_0225B0A0(BattleSystem *battleSystem, OpponentData *opponentData, PartyGaugeData *message) {
    StartPartyGaugeTask(battleSystem, opponentData, message, TRUE, FALSE);
}

void ov12_0225B0E8(BattleSystem *battleSystem, OpponentData *opponentData, PartyGaugeData *message) {
    StartPartyGaugeTask(battleSystem, opponentData, message, FALSE, FALSE);
}

void ov12_0225B120(BattleSystem *battleSystem, OpponentData *opponentData, PartyGaugeData *message) {
    StartPartyGaugeTask(battleSystem, opponentData, message, TRUE, TRUE);
}

void ov12_0225B16C(BattleSystem *battleSystem, OpponentData *opponentData, PartyGaugeData *message) {
    StartPartyGaugeTask(battleSystem, opponentData, message, FALSE, TRUE);
}
