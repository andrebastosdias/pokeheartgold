#ifndef POKEHEARTGOLD_UNK_02033AE0_H
#define POKEHEARTGOLD_UNK_02033AE0_H

#include "global.h"

#define LINK_COMMAND_BASE         22
#define LINK_PACKET_PADDING       0xEE
#define LINK_PACKET_VARIABLE_SIZE 0xFFFF

typedef struct LinkBuffer {
    u8 *data;
    s16 read;
    volatile s16 write;
    volatile s16 pendingWrite;
    s16 capacity;
} LinkBuffer;

typedef struct LinkPacket {
    u8 *data;
    struct LinkPacket *prev;
    struct LinkPacket *next;
    u16 size;
    u8 command;
    u8 headerSent : 1;
    u8 buffered : 1;
} LinkPacket;

typedef struct LinkPacketList {
    LinkPacket *head;
    LinkPacket *tail;
} LinkPacketList;

typedef struct LinkPacketQueue {
    LinkPacketList primary;
    LinkPacketList secondary;
    LinkPacket *partial;
    LinkBuffer *buffer;
    LinkPacket *entries;
    int count;
} LinkPacketQueue;

typedef struct LinkFrame {
    u8 *data;
    int remaining;
} LinkFrame;

typedef struct LinkPacketHandler {
    void (*receive)(int, int, void *, void *);
    u32 (*size)(void);
    void *(*destination)(int, void *, int);
} LinkPacketHandler;

typedef struct LinkPacketRegistry {
    const LinkPacketHandler *handlers;
    int count;
    void *context;
    u8 ready[8];
    u8 cleared;
} LinkPacketRegistry;

extern LinkPacketRegistry *_021D412C;
extern const LinkPacketHandler _020F6980[LINK_COMMAND_BASE];

void sub_02033AE0(LinkBuffer *buffer, u8 *data, int capacity);
void sub_02033AF0(LinkBuffer *buffer, const u8 *src, int size, int arg3);
int sub_02033B4C(LinkBuffer *buffer, u8 *dest, int size);
u8 sub_02033B68(LinkBuffer *buffer);
int sub_02033BC4(LinkBuffer *buffer);
int sub_02033BE4(LinkBuffer *buffer);
void sub_02033C28(LinkBuffer *buffer);
LinkPacket *sub_02033C30(LinkPacketQueue *queue);
BOOL sub_02033C50(LinkPacketQueue *queue);
BOOL sub_02033DF0(LinkPacketQueue *queue, int command, void *data, int size, BOOL arg4, BOOL buffered);
BOOL sub_02033ECC(LinkPacketQueue *queue, LinkFrame *frame, BOOL allowSplit);
void sub_02033F44(LinkPacketQueue *queue, int count, LinkBuffer *buffer);
void sub_02033F70(LinkPacketQueue *queue);
void sub_02033F90(LinkPacketQueue *queue);
BOOL sub_02033F9C(LinkPacketQueue *queue, int command);
s32 sub_02033FC4(u16 mode);
s32 sub_02033FF0(u16 mode);
BOOL sub_0203401C(int mode);
BOOL sub_02034044(int mode);
BOOL sub_02034084(int mode);
BOOL sub_02034098(int mode);
BOOL sub_020340C4(int mode);
void sub_0203410C(const LinkPacketHandler *handlers, int count, void *context);
void sub_02034154(void);
void sub_02034170(int netId, int command, int size, void *data);
int sub_020341DC(int command);
BOOL sub_02034244(int command);
void *sub_02034280(int command, int netId, int size);
u32 sub_020342B8(void);
u32 sub_020342C0(void);
u32 sub_020342C4(void);
u32 sub_020342C8(void);
void sub_020342CC(int netId, int size, void *data, void *context);
void sub_02034310(int netId, int size, void *data, void *context);
void sub_02034338(int netId, int size, void *data, void *context);
u32 sub_02057A08(void);

#endif // POKEHEARTGOLD_UNK_02033AE0_H
