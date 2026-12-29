#include "heap.h"
#include "unk_02033AE0.h"
#include "unk_02034354.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

LinkPacketRegistry *_021D412C;

const LinkPacketHandler _020F6980[LINK_COMMAND_BASE] = {
    { NULL,         sub_020342C0, NULL },
    { NULL,         sub_020342C0, NULL },
    { sub_0203776C, sub_020342C0, NULL },
    { sub_020345D0, sub_02034520, NULL },
    { sub_0203453C, sub_02034520, NULL },
    { sub_02034524, sub_020342C0, NULL },
    { sub_02038B3C, sub_02038C18, NULL },
    { sub_02038B9C, sub_02038C18, NULL },
    { NULL,         NULL,         NULL },
    { NULL,         NULL,         NULL },
    { sub_02037618, sub_020342C4, NULL },
    { sub_02037640, sub_020342C4, NULL },
    { sub_02037668, sub_020342C4, NULL },
    { sub_020342CC, sub_020342C0, NULL },
    { sub_02034310, sub_020342C0, NULL },
    { sub_02034338, sub_020342C0, NULL },
    { sub_02037A24, sub_020342C4, NULL },
    { sub_02037AAC, sub_020342C4, NULL },
    { sub_02037A98, sub_020342C8, NULL },
    { sub_02037B6C, sub_02037B88, NULL },
    { sub_02037C68, sub_02037C94, NULL },
    { sub_02039220, sub_020342C0, NULL },
};

void sub_0203410C(const LinkPacketHandler *handlers, int count, void *context) {
    if (_021D412C == NULL) {
        _021D412C = Heap_Alloc(HEAP_ID_15, sizeof(LinkPacketRegistry));
    }

    _021D412C->handlers = handlers;
    _021D412C->count = count;
    _021D412C->context = context;
    for (int i = 0; i < 8; i++) {
        _021D412C->ready[i] = FALSE;
    }
    _021D412C->cleared = FALSE;
}

void sub_02034154(void) {
    if (_021D412C != NULL) {
        Heap_Free(_021D412C);
        _021D412C = NULL;
    }
}

void sub_02034170(int netId, int command, int size, void *data) {
    void (*receive)(int, int, void *, void *);

    if (command < LINK_COMMAND_BASE) {
        receive = _020F6980[command].receive;
    } else {
        GF_ASSERT(_021D412C != NULL);
        // Both lookups use a strict greater-than check in the original.
        if (command > _021D412C->count + LINK_COMMAND_BASE) {
            sub_02037974();
            return;
        }
        receive = _021D412C->handlers[command - LINK_COMMAND_BASE].receive;
    }

    if (receive != NULL) {
        if (_021D412C != NULL) {
            receive(netId, size, data, _021D412C->context);
        } else {
            receive(netId, size, data, NULL);
        }
    }
}

int sub_020341DC(int command) {
    u32 (*size)(void);
    int length = 0;

    if (command < LINK_COMMAND_BASE) {
        size = _020F6980[command].size;
    } else {
        GF_ASSERT(_021D412C != NULL);
        if (_021D412C == NULL) {
            sub_02037974();
            return 0;
        }
        if (command > _021D412C->count + LINK_COMMAND_BASE) {
            GF_ASSERT(FALSE);
            sub_02037974();
            return 0;
        }
        size = _021D412C->handlers[command - LINK_COMMAND_BASE].size;
    }

    if (size != NULL) {
        length = size();
    }
    return length;
}

BOOL sub_02034244(int command) {
    if (command < LINK_COMMAND_BASE) {
        return _020F6980[command].destination != NULL;
    }
    return _021D412C->handlers[command - LINK_COMMAND_BASE].destination != NULL;
}

void *sub_02034280(int command, int netId, int size) {
    if (command < LINK_COMMAND_BASE) {
        return _020F6980[command].destination(netId, NULL, size);
    }
    return _021D412C->handlers[command - LINK_COMMAND_BASE].destination(netId, _021D412C->context, size);
}

u32 sub_020342B8(void) {
    return LINK_PACKET_VARIABLE_SIZE;
}

u32 sub_020342C0(void) {
    return 0;
}

u32 sub_020342C4(void) {
    return 1;
}

u32 sub_020342C8(void) {
    return 2;
}

void sub_020342CC(int netId, int size, void *data, void *context) {
    if (sub_0203769C() == 0) {
        _021D412C->ready[netId] = TRUE;
        for (int i = 0; i < 8; i++) {
            if (sub_020373B4(i) && !_021D412C->ready[i]) {
                return;
            }
        }
        sub_02037108(14, NULL, 0);
    }
}

void sub_02034310(int netId, int size, void *data, void *context) {
    _021D412C->handlers = NULL;
    _021D412C->count = 0;
    _021D412C->context = NULL;
    _021D412C->cleared = TRUE;
    sub_020376E0(15, data);
}

void sub_02034338(int netId, int size, void *data, void *context) {
    if (sub_0203769C() == 0) {
        _021D412C->ready[netId] = FALSE;
    }
}
