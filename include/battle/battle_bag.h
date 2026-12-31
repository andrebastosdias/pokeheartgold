#ifndef POKEHEARTGOLD_BATTLE_BAG_H
#define POKEHEARTGOLD_BATTLE_BAG_H

#include "battle/battle.h"

#include "message_printer.h"

enum BattleBagState {
    BATTLE_BAG_STATE_ERASE_MESSAGE = 8,
    BATTLE_BAG_STATE_WAIT_PRINTER = 9,
    BATTLE_BAG_STATE_FADE_OUT = 13,
};

typedef struct BattleBagArgs {
    BattleSystem *battleSystem;
    PlayerProfile *playerProfile;
    Bag *bag;
    enum HeapID heapId;
    int battler;
    BOOL tutorial;
    int embargoTurns;
    u16 itemId;
    u8 pocket;
    u8 lastUsedPocket;
    u16 lastUsedItem;
    u8 hasTwoOpponents;
    u8 semiInvulnerable;
    u8 substitute;
    u8 keyPressed;
    u8 done;
    u8 position[5];
    u8 scroll[5];
} BattleBagArgs;

typedef struct BattleBagData {
    BattleBagArgs *args;
    BgConfig *bgConfig;
    PaletteData *palette;
    MessagePrinter *messagePrinter;
    MsgData *msgData;
    MessageFormat *msgFormat;
    String *message;
    u8 unk1C[0x114A - 0x1C];
    u8 state;
    u8 nextState;
    u8 screen;
    u8 pocket;
    u8 unk114E[0x115C - 0x114E];
} BattleBagData;

u8 BattleBag_TryUseItem(BattleBagData *data);
int BattleBag_GetActivePartySlot(BattleBagData *data);
void BattleBag_ConsumeItem(BattleSystem *battleSystem, u16 itemId, u16 pocket, enum HeapID heapId);
void ov08_02223B20(BattleBagData *data);

#endif
