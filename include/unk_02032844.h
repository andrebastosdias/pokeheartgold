#ifndef POKEHEARTGOLD_UNK_02032844_H
#define POKEHEARTGOLD_UNK_02032844_H

#include "global.h"

typedef void (*LinkPortSendCallback)(BOOL success);
typedef void (*LinkPortRecvCallback)(u16 netId, const u8 *data, u16 size);

typedef struct LinkWirelessState {
    WMParentParam parentParam;
    u8 filler_040[0xF00];
    u8 mpSendBuffer[0xE0];
    u8 filler_1020[0x200];
    WMBssDesc parent;
    WMScanParam scanParam;
    void (*scanCallback)(WMBssDesc *parent);
    u32 mpSendBufferSize;
    u32 mpRecvBufferSize;
    u16 scanChannel;
    u16 connectAfterScan;
    int status;
    int mode;
    LinkPortRecvCallback receive;
    u32 unk_131C;
    u8 filler_1320[8];
    void (*onJoin)(int netId);
    u16 localId;
    u16 connectedMask;
    int errorCode;
    u8 playerLimit;
    u8 unk_1335;
    u8 filler_1336[2];
    u32 channelSeed;
    u16 selectedChannel;
    u16 minBusyRatio;
    u16 channelMask;
    u8 unk_1342;
    u8 filler_1343[2];
    u8 beaconsSent;
} LinkWirelessState;

typedef struct LinkWireless {
    u8 filler_0[4];
    LinkWirelessState *state;
} LinkWireless;

extern u8 _0210F8FC[];
extern LinkWireless _021D4124;

void sub_02032844(int status);
void sub_02032858(int error);
BOOL sub_02032874(void);
void sub_020328A4(void *arg);
BOOL sub_02032B0C(void);
void sub_02032B30(void *arg);
BOOL sub_02032B84(int mode, const u8 *bssid, u16 channel);
BOOL sub_02032C1C(void (*callback)(WMBssDesc *), const u8 *bssid, u16 channel);
BOOL sub_02032C84(void);
void sub_02032D4C(void *arg);
BOOL sub_02032E24(void);
BOOL sub_02032E9C(void);
void sub_02032F0C(void *arg);
BOOL sub_02033080(void);
void sub_020330A4(void *arg);
BOOL sub_02033108(void);
BOOL sub_0203314C(const u8 *data, u16 size, int port, LinkPortSendCallback callback);
void sub_020331CC(void *arg);
void sub_02033214(void *arg);
void sub_02033234(u32 ggid);
void sub_02033240(void *data, u16 size);
u16 sub_02033250(void);
int sub_02033298(void);
int sub_020332AC(void);
BOOL sub_020332C0(void);
u16 sub_0203335C(u16 channel);
void sub_020333D8(void *arg);
WMErrCode sub_02033454(WMCallbackFunc callback, u16 channel);
u16 sub_02033468(void);
s16 sub_02033494(u16 channelMask);
BOOL sub_02033528(void *work, int mode);
BOOL sub_020335D4(int mode);
void sub_02033664(void *arg);
BOOL sub_02033668(int mode, u16 tgid, u16 channel, u32 maxEntry, u16 beaconPeriod, BOOL entryFlag);
BOOL sub_0203373C(int mode, const WMBssDesc *parent);
void sub_020337D0(LinkPortRecvCallback callback, int port);
BOOL sub_02033800(const u8 *data, u16 size, int port, LinkPortSendCallback callback);
void sub_02033830(void);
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
