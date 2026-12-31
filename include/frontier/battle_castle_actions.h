#ifndef POKEHEARTGOLD_BATTLE_CASTLE_ACTIONS_H
#define POKEHEARTGOLD_BATTLE_CASTLE_ACTIONS_H

#include "global.h"

#include "bg_window.h"
#include "message_format.h"
#include "options.h"
#include "party.h"

#define CASTLE_NO_CHOICE 0xFF

#define CASTLE_ACTION_RECOVER_HP   1
#define CASTLE_ACTION_RECOVER_PP   2
#define CASTLE_ACTION_RECOVER_BOTH 3
#define CASTLE_ACTION_GIVE_BERRY   6
#define CASTLE_ACTION_GIVE_ITEM    7

#define CASTLE_LEVEL_NORMAL  0
#define CASTLE_LEVEL_RAISED  1
#define CASTLE_LEVEL_LOWERED 2

typedef struct CastleChoicePacket {
    u16 command;
    u16 slot;
    u16 resolvedSlot;
    u16 unk6;
    u16 parameter;
    u16 action;
    u16 unkC[14];
} CastleChoicePacket;

typedef struct CastlePlayerActions {
    u8 unk0[9];
    u8 type;
    u8 printerId;
    u8 unkB[2];
    u8 cursor;
    u8 unkE;
    u8 receivedCount;
    u16 itemId;
    u8 resolvedSlot;
    u8 action;
    u8 monCount;
    u8 slotCount;
    u8 unk16[0xE];
    MessageFormat *messageFormat;
    u8 unk28[0x88];
    Window messageWindow;
    u8 unkC0[0x448];
    Options *options;
    SaveData *saveData;
    u8 unk510[0x23C];
    struct CastleSprite *heldItemIcons[4];
    u8 unk75C[0x48];
    Party *party;
    u8 unk7A8[4];
    CastleChoicePacket packet;
    u8 unk7D4[0x29];
    u8 partnerSlot;
    u8 unk7FE[0x6E];
} CastlePlayerActions;

typedef struct CastleOpponentActions {
    u8 unk0[9];
    u8 type;
    u8 printerId;
    u8 unkB[2];
    u8 cursor;
    u8 unkE[3];
    u8 resolvedSlot;
    u8 adjustment;
    u8 action;
    u8 monCount;
    u8 slotCount;
    u8 unk16;
    u8 receivedCount;
    u8 unk18[0x58];
    Window levelWindow;
    Window hpWindow;
    u8 unk90[0x30];
    Window messageWindow;
    u8 unkD0[0x1E8];
    Options *options;
    u8 unk2BC[0x294];
    u8 *levelAdjustments;
    u8 unk554[8];
    Party *party;
    u8 unk560[4];
    CastleChoicePacket packet;
    u8 unk58C[0x29];
    u8 partnerSlot;
    u8 unk5B6[0x5E];
} CastleOpponentActions;

typedef struct CastleHeldItemTable {
    u16 items[27];
    u16 costs[27];
} CastleHeldItemTable;

extern const CastleHeldItemTable gBattleCastleHeldItems;
extern const u16 gBattleCastleBerries[32];
extern const u16 gBattleCastleRecoveryMessages[3];

u16 BattleCastle_GetHeldItemId(CastlePlayerActions *ctx, u16 index, u8 action);
BOOL BattleCastle_HasNonMaxPP(Pokemon *mon);
void BattleCastle_PreparePlayerChoice(CastlePlayerActions *ctx, u16 command, u8 slot);
void BattleCastle_ReceivePlayerChoice(int netId, int size, void *data, void *context);
void BattleCastle_UseRecoveryItem(Pokemon *mon, u16 itemId);
void BattleCastle_RecoverMon(CastlePlayerActions *ctx, u8 slot, u8 action);
void BattleCastle_GiveHeldItem(CastlePlayerActions *ctx, u8 slot, u16 itemId);
void BattleCastle_PrepareOpponentChoice(CastleOpponentActions *ctx, u16 command, u8 slot);
void BattleCastle_ReceiveOpponentChoice(int netId, int size, void *data, void *context);
void BattleCastle_ToggleOpponentLevel(CastleOpponentActions *ctx, u8 slot, u8 adjustment);
u8 BattleCastle_GetPartySlot(u8 slotCount, u8 resolvedSlot);

u8 ov83_0223FD14(CastlePlayerActions *ctx, u16 message, u8 speed);
void ov83_02240C60(CastlePlayerActions *ctx, u32 field, BoxPokemon *mon);
void ov83_02241E18(CastlePlayerActions *ctx);
void ov83_022421E0(CastlePlayerActions *ctx, int param);
u8 ov83_022448AC(CastleOpponentActions *ctx, u16 message, u8 speed);
void ov83_022448E4(CastleOpponentActions *ctx, Window *window);
void ov83_022449D4(CastleOpponentActions *ctx, Window *window);
void ov83_02244AB0(CastleOpponentActions *ctx, u32 field, BoxPokemon *mon);
void ov83_02245D48(CastleOpponentActions *ctx);
void ov83_02246114(CastleOpponentActions *ctx, int param);
void ov83_0224755C(struct CastleSprite *sprite, BOOL visible);
u8 ov83_02247768(u8 monCount, u8 slot);
u8 ov83_0224777C(SaveData *saveData, u8 type, u8 index);
void ov83_02247944(Window *window, u32 frame);

#endif // POKEHEARTGOLD_BATTLE_CASTLE_ACTIONS_H
