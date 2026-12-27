#ifndef POKEHEARTGOLD_UNK_020379A0_H
#define POKEHEARTGOLD_UNK_020379A0_H

#include "heap.h"

enum {
    LINK_SYNC_REQUEST = 16,
    LINK_SYNC_COMPLETE,
    LINK_SYNC_PEER,
};

typedef struct LinkSync {
    u8 filler_000[0x10];
    u8 peerSync[8];
    u8 filler_018[0x248];
    u8 retryComplete;
    u8 completed;
    u8 requested;
    u8 pending;
} LinkSync;

extern LinkSync *_021D414C;

void sub_020379A0(enum HeapID heapID);
void sub_020379F8(void);
BOOL sub_02037A10(void);
void sub_02037A24(int netId, int size, void *data, void *context);
void sub_02037A98(int netId, int size, void *data, void *context);
void sub_02037AAC(int netId, int size, void *data, void *context);
void sub_02037AC0(u8 syncId);
void sub_02037ADC(void);
BOOL sub_02037B38(u8 syncId);
u8 sub_02037B5C(int netId);
void sub_02037B8C(u32 arg0, u8 arg1);
s32 sub_02037BA0(s32 arg0, s32 arg1);
void sub_02037BC8(void);
void sub_02037BEC(void);
u32 sub_02037C0C(u32 a0, s16 *a1);
u16 *sub_02037C44(s32 a0);

#endif // POKEHEARTGOLD_UNK_020379A0_H
