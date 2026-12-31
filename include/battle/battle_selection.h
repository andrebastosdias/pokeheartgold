#ifndef POKEHEARTGOLD_BATTLE_SELECTION_H
#define POKEHEARTGOLD_BATTLE_SELECTION_H

#include "battle/battle.h"
#include "battle/battle_setup.h"

typedef struct BattleCommandTask {
    BattleSystem *battleSystem;
    BattleHpBar *hpBar;
    u8 command;
    u8 battler;
    u8 state;
    u8 substate;
    int selection;
    u8 ballStatus[2][PARTY_SIZE];
    u8 expPercents[PARTY_SIZE];
    u8 unk22;
    u8 partySlot;
    u16 moves[MAX_MON_MOVES];
    u8 curPP[MAX_MON_MOVES];
    u8 maxPP[MAX_MON_MOVES];
    u8 battlerType;
    u8 printer;
    s16 curHP;
    u16 maxHP;
    u8 ballStatusBattler;
    u8 switchingOrCanPickCommandMask;
} BattleCommandTask;

typedef struct BattleMoveTask {
    BattleSystem *battleSystem;
    BattleHpBar *hpBar;
    int selection;
    u16 moves[MAX_MON_MOVES];
    u8 ppCur[MAX_MON_MOVES];
    u8 ppMax[MAX_MON_MOVES];
    u8 command;
    u8 battler;
    u8 battlerType;
    u8 partySlot;
    u8 state;
    u16 invalidMoves;
} BattleMoveTask;

typedef struct BattleTargetTask {
    BattleSystem *battleSystem;
    BattleHpBar *hpBar;
    int selection;
    u8 command;
    u8 battler;
    u8 battlerType;
    u8 state;
    TargetPokemon targetMon[BATTLER_MAX];
    u16 range;
    u8 shouldHidePanel;
} BattleTargetTask;

typedef struct BattlePartyMenu {
    Party *party;
    void *unk04;
    BattleSystem *battleSystem;
    enum HeapID heapId;
    u8 unk10;
    u8 slot;
    u8 doublesSelection;
    u8 unk13;
    u8 activeSlot;
    u8 partnerSlot;
    u8 unk16[2];
    int embargoTurns[2];
    u16 hpRestored;
    u16 item;
    union {
        u16 switchBlocked;
        u16 newMove;
    };
    int battler;
    u8 partyOrder[PARTY_SIZE];
    u8 keyPressed;
    u8 itemPocket;
    u8 moveSlot;
    u8 listMode;
    u8 done;
} BattlePartyMenu;

typedef struct BattleBagMenu {
    void *unk00;
    BattlePartyMenu *partyMenu;
    u32 unk08;
    u8 partySlots[BATTLER_MAX];
    u8 unk10[0x24];
} BattleBagMenu;

typedef struct BattleBagTask {
    BattleSystem *battleSystem;
    struct BattleBagArgs *bagArgs;
    BattleBagMenu *menu;
    u8 command;
    u8 battler;
    u8 state;
    u8 battlerType;
    u32 unk10;
    u8 hasTwoOpponents;
    u8 semiInvulnerable;
    u8 substitute;
    u8 keyPressed;
    u8 partyOrder[BATTLER_MAX][PARTY_SIZE];
    u8 embargoTurns[BATTLER_MAX];
} BattleBagTask;

typedef struct BattlePartyTask {
    BattleSystem *battleSystem;
    BattlePartyMenu *menu;
    u8 command;
    u8 battler;
    u8 state;
    u8 listMode;
    u8 selectedPartySlot[BATTLER_MAX];
    int switchBlocked;
    u16 unk14;
    u8 doublesSelection;
    u8 keyPressed;
    u8 battlersSwitchingMask;
    u8 padding[3];
    u8 partyOrder[BATTLER_MAX][PARTY_SIZE];
} BattlePartyTask;

typedef struct BattleYesNoTask {
    BattleSystem *battleSystem;
    BattleHpBar *hpBar;
    int selection;
    u8 command;
    u8 battler;
    u8 state;
    u8 yesNoType;
    int promptMsg;
    int nickname;
    u16 move;
    u16 printer;
} BattleYesNoTask;

// Local input
void ov12_0225DAD4(SysTask *task, void *data);
void ov12_0225E250(SysTask *task, void *data);
void ov12_0225E568(SysTask *task, void *data);
void ov12_0225E830(SysTask *task, void *data);
void ov12_0225F4E0(SysTask *task, void *data);
void ov12_0225FA44(SysTask *task, void *data);

// AI input
void ov12_0225E104(SysTask *task, void *data);
void ov12_0225E404(SysTask *task, void *data);
void ov12_0225E6FC(SysTask *task, void *data);
void BattleSelection_ReplyAIItem(SysTask *task, void *data);
void ov12_0225F8AC(SysTask *task, void *data);
void ov12_0225FC80(SysTask *task, void *data);

// Remote input
void ov12_0225E134(SysTask *task, void *data);
void ov12_0225E4CC(SysTask *task, void *data);
void ov12_0225E740(SysTask *task, void *data);
void ov12_0225F3FC(SysTask *task, void *data);
void ov12_0225F960(SysTask *task, void *data);
void ov12_0225FCA0(SysTask *task, void *data);

// Recorded input
void ov12_0225E1FC(SysTask *task, void *data);
void ov12_0225E4EC(SysTask *task, void *data);
void ov12_0225E760(SysTask *task, void *data);
void ov12_0225F434(SysTask *task, void *data);
void ov12_0225F980(SysTask *task, void *data);
void ov12_0225FCC0(SysTask *task, void *data);

// Pal Park and Safari Zone
extern const u8 sSafariEscapeRateStages[13][2];
void BattleSelection_SafariCommand(SysTask *task, void *data);
void BattleSelection_PalParkCommand(SysTask *task, void *data);

void ov12_02261EB8(BattleSystem *battleSystem);
void ov12_02261ED4(BattleSystem *battleSystem);

#endif
