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

BOOL sub_02032B84(int mode, const u8 *bssid, u16 channel);
BOOL sub_02032C1C(void (*callback)(WMBssDesc *), const u8 *bssid, u16 channel);
BOOL sub_02032E24(void);
void sub_02033240(void *data, u16 size);
u16 sub_02033250(void);
int sub_02033298(void);
int sub_020332AC(void);
BOOL sub_020332C0(void);
u16 sub_02033468(void);
BOOL sub_02033668(int mode, u16 tgid, u16 channel, u32 maxEntry, u16 beaconPeriod, BOOL entryFlag);
BOOL sub_0203373C(int mode, const WMBssDesc *parent);
void sub_020337D0(void (*callback)(u16, const u8 *, u16), int port);
BOOL sub_02033800(const u8 *data, u16 size, int port, void (*callback)(BOOL success));
void sub_02033858(void);
BOOL sub_020338D0(void);
u16 sub_020338F4(void);
void sub_02033908(int arg0);
BOOL sub_02033920(void);
BOOL sub_0203393C(void);
BOOL sub_02033958(void);
int sub_02033974(void);
BOOL sub_02033990(void);
void sub_020339B4(void *data, int size, u32 ggid, int tgid);
void sub_02033A0C(int arg0);
void sub_02033A68(void);
void sub_02033A7C(void *arg0);
void sub_02033A90(void (*callback)(int netId));
void sub_02033AA4(int arg0);
u8 sub_02033AB8(void);
void sub_02033ACC(int arg0);

#endif // POKEHEARTGOLD_UNK_02032844_H
