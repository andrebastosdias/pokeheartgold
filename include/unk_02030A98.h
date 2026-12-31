#ifndef POKEHEARTGOLD_UNK_02030A98_H
#define POKEHEARTGOLD_UNK_02030A98_H

#include "save.h"
#include "save_frontier.h"

struct UnkStruct_02030A98 {
    u8 filler_000[0xBA0];
}; // size = 0xBA0

void sub_02030AA4(u32, u32, u8, u8 *);
int sub_02030C5C(SaveData *);
int sub_02030CA0(int, int, u8, int, int);
int sub_02030AE8(SaveData *);
void sub_02030C6C(u32, u32, u32, u32, u8 *);
void sub_02030CBC(void *save);
void *sub_02030CC8(SaveData *saveData);
u32 sub_02030D84(void *save, u32 field, u8 index, u32 a3, u32 a4);
u32 sub_02030E08(SaveData *saveData);
void sub_02030E18(u32, u32, u32, u32, u8 *);
u32 sub_02030E58(u32, u32, u8, u32, u32);
void sub_02030B04(SaveData *);
u8 BattleHall_GetTypeRank(int index, const u8 *ranks);
void sub_02030E7C(void *save);
void *sub_02030E88(SaveData *saveData);
u32 sub_02030F34(void *save, u32 field, u8 index, u32 a3, u32 a4);
void *sub_02030FA0(SaveData *saveData);
void sub_02030FB0(void *, u32, u32, u32, u8 *);
u32 sub_02030FE4(void *, u32, u8, u32, u32);
FrontierSave *Save_Frontier_GetStatic(SaveData *saveData);
void Save_Frontier_Load(SaveData *saveData);
u16 FrontierSave_GetStat(FrontierSave *, int, int);
void Save_Frontier_Commit(SaveData *saveData);
u32 sub_02031108(FrontierSave *, int, int, u16);
u32 sub_02031228(FrontierSave *save, int stat, int index, u16 value);
void sub_0203126C(FrontierSave *a0, u32 a1, u32 a2, u16 a3);
u32 *sub_020312C4(SaveData *saveData, u32 a1, u32 *out);
u32 sub_020312E0(SaveData *saveData, u32 *a1, u32 a2, u32 a3);
u32 sub_02030E98(void *save);
void sub_02031188(void);

#endif // POKEHEARTGOLD_UNK_02030A98_H
