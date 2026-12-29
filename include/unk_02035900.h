#ifndef POKEHEARTGOLD_UNK_02035900_H
#define POKEHEARTGOLD_UNK_02035900_H

#include "global.h"

#include "sys_task.h"
#include "unk_02033AE0.h"
#include "unk_02037C94.h"

#define LINK_FRAME_CONTINUATION 1
#define LINK_FRAME_EMPTY        2
#define LINK_HOST_FRAME_TYPE    11
#define LINK_FRAME_NO_DATA      0x0E
#define LINK_FRAME_DISCONNECTED 0xFF
#define LINK_INPUT_ENABLED      0x8000

typedef struct LinkReceiveState {
    int received;
    u8 *destination;
    u16 size;
    u8 command;
} LinkReceiveState;

typedef struct LinkCommState {
    u8 sendFrames[2][64];
    u8 hostFrames[2][192];
    u8 filler_200[0x294];
    u8 *receiveData;
    LinkBuffer sendBuffer;
    LinkBuffer hostBuffer;
    LinkBuffer relayBuffers[8];
    u8 filler_510[0xC];
    LinkBuffer peerBuffers[8];
    u8 filler_57C[4];
    LinkPacketQueue sendQueue;
    LinkPacketQueue hostQueue;
    LinkReceiveState peerReceive[8];
    LinkReceiveState hostReceive;
    MATHRandContext32 inputRng;
    u16 peerDirectionKeys[8];
    u8 peerMoveSpeed[8];
    u16 inputKeys;
    u8 suppressInput;
    u8 moveSpeed;
    u8 directionMode;
    s8 randomDirectionTimer;
    u16 randomDirectionKeys;
    int limitPendingFrames;
    int pendingHostFrames;
    int pendingPeerFrames[8];
    u8 filler_68C[8];
    u16 connectedMask;
    u8 peerFrameCount[8];
    u8 waitForPeerStart[8];
    u8 seats[4];
    u8 sendSequence;
    u8 filler_6AB[2];
    u8 route;
    u8 filler_6AE;
    u8 sendIndex;
    u8 hostIndex;
    u8 directionTimer;
    u8 waitForHostStart;
    u8 filler_6B3;
    u8 sendContinuation;
    u8 hostContinuation;
    u8 wifiReady;
    u8 unk6B7;
    u8 error;
    u8 skipUpdate;
    u8 skipReceive;
    u8 sendSkipInterval;
    u8 updateCounter;
    u8 filler_6BD[3];
} LinkCommState;

typedef struct LinkComm {
    u8 relayReady;
    volatile u8 vblankSendPending;
    u8 filler_2[2];
    void *allocation;
    LinkCommState *state;
} LinkComm;

// Local sends start at 0 and 2. Completion advances 1 or 3 to the next even state.
#define LINK_SEND_IDLE 4

typedef struct LinkSendState {
    volatile u8 host;
    volatile u8 send;
} LinkSendState;

extern LinkSendState _0210F900;
extern LinkComm _021D4140;

void sub_02035E9C(void);
void sub_02035F4C(void);
void sub_020360EC(SysTask *task, void *data);
BOOL sub_02036144(void);
void sub_02036298(void);
BOOL sub_02036438(int index);
void sub_02036508(void);
BOOL sub_02036630(void);
void sub_0203667C(void);
BOOL sub_020373B4(u16 netId);
void sub_020367A8(u16 netId, const u8 *data, u16 size);
void sub_020367B0(u16 netId, const u8 *data, u16 size);
void sub_02036904(u16 netId, const u8 *data, u16 size);
void sub_0203690C(u16 netId, const u8 *data, u16 size);
void sub_020369CC(u16 netId, const u8 *data, u16 size);
void sub_02036ABC(BOOL success);
void sub_02036AD8(void);
void sub_02036BE4(void);
int sub_02036D14(const u8 *data, int netId);
int sub_02036DA0(u8 *data);
BOOL sub_02036E60(u8 *data);
void sub_02036F30(u8 *data);
BOOL sub_02036FA8(void);
BOOL sub_02036FD8(int command, void *data, int size);
BOOL sub_02037030(int command, void *data, int size);
BOOL sub_02037088(int command, void *data, int size);
BOOL sub_02037108(int command, void *data, int size);
BOOL sub_02037184(int command, void *data);
int sub_02037190(void);
void sub_020372E4(void);
void sub_02037334(void);
int sub_02037454(void);
BOOL sub_02037474(void);
void sub_020374E4(void);
void sub_02037504(void);
int sub_0203751C(void);
u16 sub_0203769C(void);
void sub_020378E4(int a0);
void sub_02037930(BOOL enabled);
BOOL sub_020376D4(int command, void *data);
BOOL sub_020376E0(int command, void *data);
BOOL sub_020376EC(int command);
int sub_0203772C(u16 mode);
int sub_0203774C(u32 mode);
int sub_0203775C(u32 mode);
void sub_02037894(int seat, int netId);
int sub_020378AC(int netId);
void sub_020380F4(void);
void sub_02038104(void);
int sub_02037824(int arg0);
BOOL sub_02037880(void);
void sub_0203622C(void);
void sub_0203786C(int ready);
void sub_02035FD8(void);
int sub_02035ED8(int arg0, int arg1, int arg2, int arg3);
void sub_02037974(void);
void sub_02037988(void);
BOOL sub_02037700(void);
int sub_02035FF0(void);
void sub_02035FE4(void);
int sub_02035F14(int arg0, int arg1, int arg2);
int sub_020360E4(int arg0);
int sub_020376F8(void);
void sub_0203624C(void);
void sub_02036024(void);
void sub_02036274(void);
void sub_0203778C(MATHRandContext32 *arg0);
BOOL sub_02037958(void);

#endif // POKEHEARTGOLD_UNK_02035900_H
