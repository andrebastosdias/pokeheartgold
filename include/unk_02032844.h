#ifndef POKEHEARTGOLD_UNK_02032844_H
#define POKEHEARTGOLD_UNK_02032844_H

#include "global.h"

typedef struct LinkWirelessState {
    u8 filler_000[0x1310];
    int status;
    u8 filler_1314[0x18];
    u16 localId;
    u16 connectedMask;
} LinkWirelessState;

typedef struct LinkWireless {
    u8 filler_0[4];
    LinkWirelessState *state;
} LinkWireless;

extern LinkWireless _021D4124;

u16 sub_02033250(void);
int sub_02033298(void);
BOOL sub_02033800(const u8 *data, u16 size, int port, void (*callback)(BOOL success));
u16 sub_020338F4(void);
int sub_02033974(void);
void sub_02033A7C(void *arg0);
void sub_02033A90(void (*callback)(int netId));
void sub_02033ACC(int arg0);
void sub_02033908(int arg0);
void sub_02033AA4(int arg0);
void sub_02033A0C(int arg0);

#endif // POKEHEARTGOLD_UNK_02032844_H
