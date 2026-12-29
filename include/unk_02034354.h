#ifndef POKEHEARTGOLD_UNK_02034354_H
#define POKEHEARTGOLD_UNK_02034354_H

#include <dwc.h>

#include "player_data.h"
#include "save_link_ruleset.h"

typedef struct LinkPlayerPacket {
    LinkBattleRuleset ruleset;
    PlayerProfile profile;
    DWCFriendData friendData;
    u16 groupName[8];
    u8 macAddress[6];
    u8 netId;
    u8 country;
    u8 region;
    u8 unk_65;
} LinkPlayerPacket;

typedef struct LinkPlayerInfo {
    PlayerProfile *profile;
    const LinkBattleRuleset *ruleset;
    SaveData *saveData;
    LinkPlayerPacket players[8];
    PlayerProfile *profiles[8];
    u16 counters[8][3];
    u8 status[8];
    u8 complete;
    u8 pending;
    u8 lastNetId;
} LinkPlayerInfo;

extern LinkPlayerInfo *_021D4130;

void sub_02034354(SaveData *saveData, const LinkBattleRuleset *ruleset);
void sub_020343E4(void);
BOOL sub_02034420(void);
void sub_02034434(void);
u32 sub_02034520(void);
void sub_02034524(int netId, int size, void *data, void *context);
void sub_0203453C(int netId, int size, void *data, void *context);
void sub_020345D0(int netId, int size, void *data, void *context);
BOOL sub_02034638(void);
int sub_020346D4(void);
void sub_020346E8(int netId);
int sub_02034714(int arg0);
int sub_02034730(int arg0);
int sub_02034750(int arg0);
void sub_0203476C(int arg0);
int sub_02034780(void);
int sub_020347A0(void);
BOOL sub_020347CC(void);
PlayerProfile *sub_02034818(u32 a0);
DWCFriendData *sub_0203484C(int a0);
u8 sub_02034870(int arg0);
u16 *sub_02034884(int a0);
int sub_020348A8(int a0);
int sub_020348CC(int a0);
s32 sub_020348F0();
void sub_02034A20(SaveData *saveData);
void sub_02034AC0(SaveData *saveData, int a1);

#endif // POKEHEARTGOLD_UNK_02034354_H
