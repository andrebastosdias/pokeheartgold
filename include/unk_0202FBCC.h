#ifndef POKEHEARTGOLD_UNK_0202FBCC_H
#define POKEHEARTGOLD_UNK_0202FBCC_H

#include "constants/battle.h"

#include "heap.h"
#include "save.h"

struct UnkStruct_0202FBCC {
    int unk0;
    u8 filler_004[0x1F8];
    int linkPriority[BATTLER_MAX];
    u8 filler_20C[0x2C];
    u8 recordedInputs[BATTLER_MAX][1024];
    u8 filler_1238[0xB18];
};

extern struct UnkStruct_0202FBCC *_021D2AF8;

u32 sub_0202FBCC(void);
void sub_0202FBD4(struct UnkStruct_0202FBCC *record);
void sub_0202FBF0(SaveData *save, enum HeapID heapID, int *out);
void sub_0202FC24(void);
BOOL sub_0202FC48(void);
void sub_02030260(int battlerId, u32 offset, u8 data);
u8 sub_0203027C(int battlerId, u32 offset);
void sub_0203049C(int netId, int priority);

#endif // POKEHEARTGOLD_UNK_0202FBCC_H
