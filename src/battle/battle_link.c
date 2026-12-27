#include "battle/battle_link.h"

#include "battle/battle_controller.h"
#include "battle/battle_system.h"

#include "string_util.h"
#include "unk_0202FBCC.h"
#include "unk_02033AE0.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

enum {
    LINK_BATTLE_END = 22,
    LINK_BATTLE_COMMAND,
    LINK_BATTLE_PRIORITY,
    LINK_BATTLE_PROFILE,
    LINK_BATTLE_TRAINER,
    LINK_BATTLE_PARTY,
    LINK_BATTLE_CHATOT,
    LINK_BATTLE_TRAINER_1,
    LINK_BATTLE_TRAINER_3,
    LINK_BATTLE_PARTY_1,
    LINK_BATTLE_PARTY_3,
    LINK_BATTLE_PAL_PAD,
};

#define LINK_SEND_CAPACITY 264
#define LINK_VOICE_SIZE    1000
#define LINK_TASK_STOP     0xFF

typedef struct BattleLinkTask {
    BattleSystem *battleSystem;
    u8 state;
} BattleLinkTask;

typedef struct BattleLinkHandler {
    void (*receive)(int, int, void *, void *);
    u32 (*size)(void);
    void *(*destination)(int, void *);
} BattleLinkHandler;

static u32 sub_02074ED8(void);
static u32 sub_02074EDC(void);
static u32 sub_02074EE4(void);
static u32 sub_02074EEC(void);
static u32 sub_02074EF4(void);
static void *sub_02074EF8(int netId, void *data);
static void *sub_02074F18(int netId, void *data);
static void *sub_02074F38(int netId, void *data);
static void *sub_02074F54(int netId, void *data);
static void *sub_02074F74(int netId, void *data);
static void *sub_02074F7C(int netId, void *data);
static void *sub_02074F84(int netId, void *data);
static void *sub_02074F8C(int netId, void *data);
static void *sub_02074F94(int netId, void *data);
static void sub_02075028(int netId, int size, void *message, void *data);
static void sub_020750B4(int netId, int size, void *message, void *data);
static void sub_0207513C(int netId, int size, void *message, void *data);
static void sub_020751A8(int netId, int size, void *message, void *data);
static void sub_02075210(int netId, int size, void *message, void *data);
static void sub_0207530C(int netId, int size, void *message, void *data);
static void sub_02075398(int netId, int size, void *message, void *data);
static void sub_02075424(int netId, int size, void *message, void *data);
static void sub_02075434(SysTask *task, void *data);
static void sub_020754C0(SysTask *task, void *data);
static void sub_02075534(int netId, int size, void *message, void *data);
static void sub_02075554(PlayerProfile *profile, SavePalPad *entries, SavePalPad *out);
static void sub_020755B4(int netId, int size, void *message, void *data);
static u32 sub_020755E4(void);

// The exchange uses BattleLinkSetup until the live battle installs its BattleSystem.
static const BattleLinkHandler sBattleLinkHandlers[] = {
    { sub_02075534, sub_020342B8, NULL         }, // End battle
    { sub_02075028, sub_020342B8, NULL         }, // Controller message
    { sub_020750B4, sub_02074ED8, NULL         }, // Controller priority
    { sub_0207513C, sub_02074EDC, sub_02074EF8 }, // Profile
    { sub_020751A8, sub_02074EF4, sub_02074F18 }, // Trainer
    { sub_02075210, sub_02074EE4, sub_02074F38 }, // Party
    { sub_0207530C, sub_02074EEC, sub_02074F54 }, // Chatot
    { sub_02075398, sub_02074EF4, sub_02074F74 }, // Frontier trainer 1
    { sub_02075398, sub_02074EF4, sub_02074F7C }, // Frontier trainer 3
    { sub_02075424, sub_02074EE4, sub_02074F84 }, // Frontier party 1
    { sub_02075424, sub_02074EE4, sub_02074F8C }, // Frontier party 3
    { sub_020755B4, sub_020755E4, sub_02074F94 }, // Pal Pad
};

void sub_02074E5C(BattleSystem *battleSystem) {
    if (BattleSystem_GetBattleSpecial(battleSystem) & BATTLE_SPECIAL_RECORDING) {
        return;
    }

    BattleLinkTask *send = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleLinkTask));
    BattleLinkTask *receive = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleLinkTask));

    sub_0203410C(sBattleLinkHandlers, NELEMS(sBattleLinkHandlers), battleSystem);
    send->battleSystem = battleSystem;
    send->state = 0;
    receive->battleSystem = battleSystem;
    receive->state = 0;

    ov12_0223BBFC(battleSystem, &send->state);
    ov12_0223BC08(battleSystem, &receive->state);
    SysTask_CreateOnMainQueue(sub_02075434, send, 0);
    SysTask_CreateOnMainQueue(sub_020754C0, receive, 0);
}

void sub_02074EC4(BattleLinkSetup *link) {
    sub_0203410C(sBattleLinkHandlers, NELEMS(sBattleLinkHandlers), link);
}

static u32 sub_02074ED8(void) {
    return sizeof(int);
}

static u32 sub_02074EDC(void) {
    return PlayerProfile_sizeof();
}

static u32 sub_02074EE4(void) {
    return PartyCore_sizeof();
}

static u32 sub_02074EEC(void) {
    // The packet starts at the validity flag and carries 1000 bytes in total.
    return LINK_VOICE_SIZE;
}

static u32 sub_02074EF4(void) {
    return sizeof(Trainer);
}

static void *sub_02074EF8(int netId, void *data) {
    BattleSetup *setup = ((BattleLinkSetup *)data)->setup;
    if (setup->battleType & BATTLE_TYPE_FRONTIER) {
        return setup->profile[netId * 2];
    }
    return setup->profile[netId];
}

static void *sub_02074F18(int netId, void *data) {
    BattleSetup *setup = ((BattleLinkSetup *)data)->setup;
    if (setup->battleType & BATTLE_TYPE_FRONTIER) {
        return &setup->trainer[netId * 2];
    }
    return &setup->trainer[netId];
}

static void *sub_02074F38(int netId, void *data) {
    BattleSetup *setup = ((BattleLinkSetup *)data)->setup;
    if (setup->battleType & BATTLE_TYPE_FRONTIER) {
        return setup->party[netId * 2];
    }
    return setup->party[netId];
}

static void *sub_02074F54(int netId, void *data) {
    BattleSetup *setup = ((BattleLinkSetup *)data)->setup;
    if (setup->battleType & BATTLE_TYPE_FRONTIER) {
        return setup->chatot[netId * 2];
    }
    return setup->chatot[netId];
}

static void *sub_02074F74(int netId, void *data) {
    BattleLinkSetup *link = data;
    return &link->setup->trainer[BATTLER_ENEMY];
}

static void *sub_02074F7C(int netId, void *data) {
    BattleLinkSetup *link = data;
    return &link->setup->trainer[BATTLER_ENEMY2];
}

static void *sub_02074F84(int netId, void *data) {
    BattleLinkSetup *link = data;
    return link->setup->party[BATTLER_ENEMY];
}

static void *sub_02074F8C(int netId, void *data) {
    BattleLinkSetup *link = data;
    return link->setup->party[BATTLER_ENEMY2];
}

static void *sub_02074F94(int netId, void *data) {
    BattleLinkSetup *link = data;
    return link->palPad[netId];
}

void sub_02074F9C(BattleSystem *battleSystem, int recipient, int battler, void *message, u8 size) {
    int i;
    u8 *src;
    BattleMessageInfo *info = Heap_Alloc(HEAP_ID_BATTLE, sizeof(BattleMessageInfo));
    u8 *dest = BattleSystem_GetServerMessage(battleSystem);
    u16 *writeIndex = BattleSystem_GetServerWriteIndex(battleSystem);
    u16 *endIndex = BattleSystem_GetServerEndIndex(battleSystem);

    // Keep each packet contiguous and leave one byte free at the end.
    if (*writeIndex + sizeof(BattleMessageInfo) + size + 1 > sizeof(battleSystem->sendBuffer)) {
        *endIndex = *writeIndex;
        *writeIndex = 0;
    }

    info->recipient = recipient;
    info->battler = battler;
    info->size = size;

    src = (u8 *)info;
    for (i = 0; i < sizeof(BattleMessageInfo); i++) {
        dest[*writeIndex] = src[i];
        (*writeIndex)++;
    }

    src = message;
    for (i = 0; i < size; i++) {
        dest[*writeIndex] = src[i];
        (*writeIndex)++;
    }

    Heap_Free(info);
}

static void sub_02075028(int netId, int size, void *message, void *data) {
    BattleSystem *battleSystem = data;
    u8 *dest = BattleSystem_GetClientMessage(battleSystem);
    u16 *writeIndex = BattleSystem_GetClientWriteIndex(battleSystem);
    u16 *endIndex = BattleSystem_GetClientEndIndex(battleSystem);

    if (*writeIndex + size + 1 > (int)sizeof(battleSystem->recvBuffer)) {
        *endIndex = *writeIndex;
        *writeIndex = 0;
    }

    u8 *src = message;
    for (int i = 0; i < size; i++) {
        dest[*writeIndex] = src[i];
        (*writeIndex)++;
    }
}

BOOL sub_02075074(BattleLinkSetup *link, int priority) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_PRIORITY) == FALSE) {
        return FALSE;
    }
    return sub_02037030(LINK_BATTLE_PRIORITY, &priority, sizeof(priority));
}

static void sub_020750B4(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->setup->linkPriority[netId] = *(int *)message;
    sub_0203049C(netId, link->setup->linkPriority[netId]);
    link->received++;
}

BOOL sub_020750E0(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    PlayerProfile_Copy(link->setup->profile[BATTLER_PLAYER], &link->send.profile);
    return TRUE;
}

BOOL sub_02075108(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_PROFILE) == FALSE) {
        return FALSE;
    }
    return sub_02036FD8(LINK_BATTLE_PROFILE, &link->send, PlayerProfile_sizeof());
}

static void sub_0207513C(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

BOOL sub_0207514C(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    link->send.trainer = link->setup->trainer[BATTLER_PLAYER];
    return TRUE;
}

BOOL sub_02075178(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_TRAINER) == FALSE) {
        return FALSE;
    }
    return sub_02036FD8(LINK_BATTLE_TRAINER, &link->send, sizeof(Trainer));
}

static void sub_020751A8(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

BOOL sub_020751B8(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    Party_Copy(link->setup->party[BATTLER_PLAYER], &link->send.party);
    return TRUE;
}

BOOL sub_020751DC(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_PARTY) == FALSE) {
        return FALSE;
    }
    return sub_02036FD8(LINK_BATTLE_PARTY, &link->send, PartyCore_sizeof());
}

static void sub_02075210(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

BOOL sub_02075220(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    Chatot_Copy(&link->send.chatot, link->setup->chatot[BATTLER_PLAYER]);
    return TRUE;
}

BOOL sub_02075248(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_CHATOT) == FALSE) {
        return FALSE;
    }
    return sub_02036FD8(LINK_BATTLE_CHATOT, &link->send, LINK_VOICE_SIZE);
}

BOOL sub_0207527C(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    BattleSetup *setup = link->setup;
    PlayerProfile *profile;
    if (setup->battleType & BATTLE_TYPE_FRONTIER) {
        profile = setup->profile[sub_0203769C() * 2];
    } else {
        profile = setup->profile[sub_0203769C()];
    }
    sub_02075554(profile, setup->palPad, &link->send.palPad);
    for (int i = 0; i < BATTLER_MAX; i++) {
        link->palPad[i] = Heap_Alloc(HEAP_ID_BATTLE, sizeof(SavePalPad));
    }
    return TRUE;
}

BOOL sub_020752D8(BattleLinkSetup *link) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(LINK_SYNC_PAL_PAD) == FALSE) {
        return FALSE;
    }
    // The original passes the same length as the Chatot packet here.
    return sub_02036FD8(LINK_BATTLE_PAL_PAD, &link->send, 1000);
}

static void sub_0207530C(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

BOOL sub_0207531C(BattleLinkSetup *link, int battler) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    link->send.trainer = link->setup->trainer[battler];
    return TRUE;
}

BOOL sub_02075350(BattleLinkSetup *link, int battler, int syncId) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(syncId) == FALSE) {
        return FALSE;
    }

    if (battler == BATTLER_ENEMY) {
        return sub_02036FD8(LINK_BATTLE_TRAINER_1, &link->send, sizeof(Trainer));
    }
    return sub_02036FD8(LINK_BATTLE_TRAINER_3, &link->send, sizeof(Trainer));
}

static void sub_02075398(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

BOOL sub_020753A8(BattleLinkSetup *link, int battler) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }

    Party_Copy(link->setup->party[battler], &link->send.party);
    return TRUE;
}

BOOL sub_020753D4(BattleLinkSetup *link, int battler, int syncId) {
    if (sub_02037190() != LINK_SEND_CAPACITY) {
        return FALSE;
    }
    if (sub_02037B38(syncId) == FALSE) {
        return FALSE;
    }

    if (battler == BATTLER_ENEMY) {
        return sub_02036FD8(LINK_BATTLE_PARTY_1, &link->send, PartyCore_sizeof());
    }
    return sub_02036FD8(LINK_BATTLE_PARTY_3, &link->send, PartyCore_sizeof());
}

static void sub_02075424(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    link->received++;
}

static void sub_02075434(SysTask *task, void *data) {
    BattleLinkTask *send = data;
    u8 *src = BattleSystem_GetServerMessage(send->battleSystem);
    u16 *readIndex = BattleSystem_GetServerReadIndex(send->battleSystem);
    u16 *writeIndex = BattleSystem_GetServerWriteIndex(send->battleSystem);
    u16 *endIndex = BattleSystem_GetServerEndIndex(send->battleSystem);
    int size;

    switch (send->state) {
    case 0:
        if (sub_02037190() != LINK_SEND_CAPACITY || *readIndex == *writeIndex) {
            break;
        }
        if (*readIndex == *endIndex) {
            *readIndex = 0;
            *endIndex = 0;
        }

        size = sizeof(BattleMessageInfo) + (src[*readIndex + 2] | (src[*readIndex + 3] << 8));
        if (sub_02037030(LINK_BATTLE_COMMAND, &src[*readIndex], size) == TRUE) {
            *readIndex += size;
        }
        break;
    case LINK_TASK_STOP:
    default:
        Heap_Free(send);
        SysTask_Destroy(task);
        break;
    }
}

static void sub_020754C0(SysTask *task, void *data) {
    BattleLinkTask *receive = data;
    u8 *src = BattleSystem_GetClientMessage(receive->battleSystem);
    u16 *readIndex = BattleSystem_GetClientReadIndex(receive->battleSystem);
    u16 *writeIndex = BattleSystem_GetClientWriteIndex(receive->battleSystem);
    u16 *endIndex = BattleSystem_GetClientEndIndex(receive->battleSystem);
    int size;

    switch (receive->state) {
    case 0:
        if (*readIndex == *writeIndex) {
            break;
        }
        if (*readIndex == *endIndex) {
            *readIndex = 0;
            *endIndex = 0;
        }

        if (BattleController_RecvCommMessage(receive->battleSystem, &src[*readIndex]) == TRUE) {
            size = sizeof(BattleMessageInfo) + (src[*readIndex + 2] | (src[*readIndex + 3] << 8));
            *readIndex += size;
        }
        break;
    case LINK_TASK_STOP:
    default:
        Heap_Free(receive);
        SysTask_Destroy(task);
        break;
    }
}

static void sub_02075534(int netId, int size, void *message, void *data) {
    BattleSystem *battleSystem = data;
    ov12_0223BC14(battleSystem, LINK_TASK_STOP);
    ov12_0223BC20(battleSystem, LINK_TASK_STOP);
    ov12_0223BC2C(battleSystem, TRUE);
}

static void sub_02075554(PlayerProfile *profile, SavePalPad *entries, SavePalPad *out) {
    CopyU16StringArray(out->name, PlayerProfile_GetNamePtr(profile));
    out->otid = PlayerProfile_GetTrainerID(profile);
    out->filler_14[0] = PlayerProfile_GetLanguage(profile);
    out->filler_14[1] = PlayerProfile_GetVersion(profile);
    out->filler_14[2] = PlayerProfile_GetTrainerGender(profile);

    for (int i = 0; i < NUM_PALPAD_ENTRIES; i++) {
        out->unk_18[i] = entries[i].otid;
        out->unk_58[i] = entries[i].filler_14[1];
        out->unk_68[i] = entries[i].filler_14[0];
        out->filler_78[i] = entries[i].filler_14[2];
    }
}

static void sub_020755B4(int netId, int size, void *message, void *data) {
    BattleLinkSetup *link = data;
    if (netId != sub_0203769C()) {
        SavePalPad_Merge(link->setup->palPad, message, 1, HEAP_ID_BATTLE);
    }
    link->received++;
}

static u32 sub_020755E4(void) {
    return sizeof(SavePalPad);
}
