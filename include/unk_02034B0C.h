#ifndef POKEHEARTGOLD_UNK_02034B0C_H
#define POKEHEARTGOLD_UNK_02034B0C_H

#include "player_data.h"
#include "save_link_ruleset.h"

typedef struct LinkGameInfo {
    u32 trainerId;
    u8 mode;
    u8 subMode;
    u8 playerCount;
    u8 unk_07;
    union {
        struct {
            u8 message[8];
            u8 profile[32];
            u8 ruleset[32];
            u8 filler_50[4];
            u8 unk_54;
        } player;
        u8 data[84];
    } payload;
} LinkGameInfo;

enum {
    LINK_LOCAL_ACTIVE,
    LINK_LOCAL_STOP_AND_FREE,
    LINK_LOCAL_STOP_AND_KEEP,
    LINK_LOCAL_STOPPED,
};

typedef struct LinkLocalState {
    u8 data[84];
    WMBssDesc scanResult;
    WMBssDesc parents[16];
    u8 macAddress[8][6];
    u16 scanTimers[16];
    void *wirelessAllocation;
    u8 message[8];
    u32 unk_D70;
    u8 scanChanged;
    PlayerProfile *profile;
    LinkBattleRuleset *ruleset;
    u32 ggid;
    void *gameInfoAllocation;
    LinkGameInfo *gameInfo;
    u16 measuredChannel;
    u16 initialMask;
    u8 channel;
    u8 channelTimer;
    u8 shutdown;
    u8 portRegistered;
    u8 resetStep;
    u8 error : 1;
    u8 checkPeerLoss : 1;
    u8 errorIfHostAlone : 1;
    u8 renewTgid : 1;
    u8 shutdownRequested : 1;
    u8 entryFlag : 1;
    u8 scanPending : 1;
} LinkLocalState;

typedef struct LinkLocalDriver {
    u16 tgid;
    int unk_4;
    LinkLocalState *state;
} LinkLocalDriver;

extern LinkLocalDriver _021D4134;

void sub_02034B0C(PlayerProfile *playerProfile, int arg1);
BOOL sub_02034BE4(void);
BOOL sub_02034BF8(const u8 *a, const u8 *b, int size);
void sub_02034C20(WMBssDesc *parent);
void sub_02034C94(void);
void sub_02034D8C(void);
BOOL sub_02034DB8(void);
void sub_02034DE0(void);
void sub_02034DF0(int mode);
void sub_02034E2C(void);
BOOL sub_02034EF0(BOOL allocate, int renewTgid, int entryFlag);
BOOL sub_02034F64(BOOL allocate, int clearScan);
int sub_02034FE8(void);
BOOL sub_0203507C(void);
void sub_020350A8(int stop);
void sub_020350D4(void);
int sub_0203511C();
u32 sub_02035150(u32 index);
u8 sub_02035184();
void sub_02035198();
int sub_020351AC(int arg0);
void sub_020351DC(u16 cursorPos, PlayerProfile *profile);
BOOL sub_02035218(int index);
void sub_0203528C(void);
void sub_020352D8(void);
void sub_020355C8(u16 connectedMask);
BOOL sub_02035630(void);
BOOL sub_02035650(void);
int sub_02035664(void);
int sub_0203567C(void);
BOOL sub_0203569C(void);
void sub_020356C0(u32 arg0);
void sub_020356EC(int arg0);
u16 sub_02035724(u16 mode);
PlayerProfile *sub_02035784(void);
void sub_020357C4(const u8 *macAddress, int netId);
BOOL sub_020357FC(void);
void sub_0203581C(void);
int sub_020358B0(void);

#endif // POKEHEARTGOLD_UNK_02034B0C_H
