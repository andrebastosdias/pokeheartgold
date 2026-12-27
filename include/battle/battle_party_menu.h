#ifndef POKEHEARTGOLD_BATTLE_PARTY_MENU_H
#define POKEHEARTGOLD_BATTLE_PARTY_MENU_H

#include "battle/battle_selection.h"

typedef struct BattlePartyMenuMon {
    Pokemon *mon;
    u8 unk04[0xC];
    u16 hp;
    u8 unk12[5];
    u8 gender : 3;
    u8 statusIcon : 4;
    u8 isEgg : 1;
    u8 unk18[0x38];
} BattlePartyMenuMon;

typedef struct BattlePartyMenuData {
    BattlePartyMenu *menu;
    BattlePartyMenuMon mons[PARTY_SIZE];
    u8 unk1E4[0x1FA8 - 0x1E4];
    MsgData *msgData;
    MessageFormat *msgFormat;
    String *message;
    u8 unk1FB4[0x2076 - 0x1FB4];
    u8 initialSlot;
    u8 unk2077[0x208F - 0x2077];
    u8 battlerType;
} BattlePartyMenuData;

void ov08_0221BE20(BattlePartyMenu *menu);
BOOL BattlePartyMenu_CheckSwitch(BattlePartyMenuData *data);
u8 BattlePartyMenu_IsEgg(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsInterleaved(BattlePartyMenuData *data);
BOOL BattlePartyMenu_IsPartnerSlot(BattlePartyMenuData *data, int slot);

#endif
