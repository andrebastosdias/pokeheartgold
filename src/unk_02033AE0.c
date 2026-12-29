#include "unk_02033AE0.h"

#include "constants/comm_type.h"

#include "heap.h"
#include "unk_02035900.h"

static int sub_02033B78(LinkBuffer *buffer, u8 *dest, int size);
static int sub_02033BF4(LinkBuffer *buffer);
static int sub_02033C14(LinkBuffer *buffer, int index);

void sub_02033AE0(LinkBuffer *buffer, u8 *data, int capacity) {
    buffer->data = data;
    buffer->capacity = capacity;
    buffer->read = 0;
    buffer->write = 0;
    buffer->pendingWrite = 0;
}

void sub_02033AF0(LinkBuffer *buffer, const u8 *src, int size, int arg3) {
    if (sub_02033BF4(buffer) <= size) {
        sub_02037974();
        return;
    }

    int i;
    int offset = 0;
    for (i = buffer->pendingWrite; i < buffer->pendingWrite + size; i++) {
        GF_ASSERT(src != NULL);
        buffer->data[sub_02033C14(buffer, i)] = src[offset];
        offset++;
    }
    buffer->pendingWrite = sub_02033C14(buffer, i);
}

int sub_02033B4C(LinkBuffer *buffer, u8 *dest, int size) {
    int count = sub_02033B78(buffer, dest, size);
    buffer->read = sub_02033C14(buffer, buffer->read + count);
    return count;
}

u8 sub_02033B68(LinkBuffer *buffer) {
    u8 data;
    sub_02033B4C(buffer, &data, 1);
    return data;
}

static int sub_02033B78(LinkBuffer *buffer, u8 *dest, int size) {
    int count = 0;
    for (int i = buffer->read; i < buffer->read + size; i++) {
        if (buffer->write == sub_02033C14(buffer, i)) {
            return count;
        }
        dest[count++] = buffer->data[sub_02033C14(buffer, i)];
    }
    return count;
}

int sub_02033BC4(LinkBuffer *buffer) {
    if (buffer->read > buffer->write) {
        return buffer->capacity + buffer->write - buffer->read;
    }
    return buffer->write - buffer->read;
}

int sub_02033BE4(LinkBuffer *buffer) {
    return buffer->capacity - sub_02033BC4(buffer);
}

static int sub_02033BF4(LinkBuffer *buffer) {
    if (buffer->read > buffer->pendingWrite) {
        return buffer->read - buffer->pendingWrite;
    }
    return buffer->capacity - (buffer->pendingWrite - buffer->read);
}

static int sub_02033C14(LinkBuffer *buffer, int index) {
    return index % buffer->capacity;
}

void sub_02033C28(LinkBuffer *buffer) {
    buffer->write = buffer->pendingWrite;
}

LinkPacket *sub_02033C30(LinkPacketQueue *queue) {
    LinkPacket *packet = queue->entries;
    for (int i = 0; i < queue->count; i++, packet++) {
        if (packet->command == 0) {
            return packet;
        }
    }
    return NULL;
}

BOOL sub_02033C50(LinkPacketQueue *queue) {
    LinkPacket *packet = queue->entries;
    for (int i = 0; i < queue->count; i++, packet++) {
        if (packet->command != 0) {
            return FALSE;
        }
    }
    return TRUE;
}

static BOOL sub_02033C70(LinkPacketList *list) {
    if (list->head != NULL) {
        if (list->head->next != NULL) {
            list->head = list->head->next;
            list->head->prev = NULL;
        } else {
            list->head = NULL;
            list->tail = NULL;
        }
        return TRUE;
    }
    return FALSE;
}

static BOOL sub_02033C94(LinkFrame *frame, u8 data) {
    *frame->data = data;
    frame->data++;
    frame->remaining--;
    return frame->remaining == 0;
}

static BOOL sub_02033CB0(LinkPacket *packet, LinkFrame *frame) {
    int length = sub_020341DC(packet->command);
    if (length == LINK_PACKET_VARIABLE_SIZE) {
        if (frame->remaining < 3) {
            packet->headerSent = FALSE;
            return TRUE;
        }
    } else if (frame->remaining < 1) {
        packet->headerSent = FALSE;
        return TRUE;
    }

    sub_02033C94(frame, packet->command);
    if (length == LINK_PACKET_VARIABLE_SIZE) {
        sub_02033C94(frame, packet->size >> 8);
        sub_02033C94(frame, packet->size);
    } else {
        packet->size = length;
    }
    packet->headerSent = TRUE;
    return FALSE;
}

static BOOL sub_02033D28(LinkPacket *packet, LinkFrame *frame, LinkBuffer *buffer, BOOL allowSplit) {
    int headerSize = sub_020341DC(packet->command) == LINK_PACKET_VARIABLE_SIZE ? 3 : 1;
    if (frame->remaining < packet->size + headerSize && !allowSplit) {
        return FALSE;
    }
    if (packet->headerSent != TRUE && sub_02033CB0(packet, frame)) {
        return FALSE;
    }
    if (frame->remaining < packet->size) {
        if (packet->buffered) {
            sub_02033B4C(buffer, frame->data, frame->remaining);
        } else {
            for (int i = 0; i < frame->remaining; i++) {
                frame->data[i] = packet->data[i];
            }
        }
        packet->data += frame->remaining;
        packet->size -= frame->remaining;
        frame->remaining = -1;
        return TRUE;
    }

    if (packet->buffered) {
        sub_02033B4C(buffer, frame->data, packet->size);
    } else {
        MI_CpuCopy8(packet->data, frame->data, packet->size);
    }
    frame->data += packet->size;
    frame->remaining -= packet->size;
    return TRUE;
}

BOOL sub_02033DF0(LinkPacketQueue *queue, int command, void *data, int size, BOOL arg4, BOOL buffered) {
    LinkPacket *packet = sub_02033C30(queue);
    if (packet == NULL) {
        return FALSE;
    }

    GF_ASSERT(size < 0xFFFE);
    int length = sub_020341DC(command);
    if (length == LINK_PACKET_VARIABLE_SIZE) {
        length = size;
    }
    if (buffered) {
        if (length + 3 >= sub_02033BE4(queue->buffer)) {
            return FALSE;
        }
        sub_02033AF0(queue->buffer, data, length, 0x109);
        sub_02033C28(queue->buffer);
        packet->buffered = TRUE;
    }

    packet->size = length;
    packet->command = command;
    packet->data = data;
    if (queue->primary.tail == NULL) {
        queue->primary.head = queue->primary.tail = packet;
    } else {
        queue->primary.tail->next = packet;
        packet->prev = queue->primary.tail;
        queue->primary.tail = packet;
    }
    return TRUE;
}

static LinkPacket *sub_02033E88(LinkPacketQueue *queue) {
    if (queue->partial != NULL) {
        return queue->partial;
    }
    if (queue->primary.head != NULL) {
        return queue->primary.head;
    }
    if (queue->secondary.head != NULL) {
        return queue->secondary.head;
    }
    return NULL;
}

static void sub_02033EA8(LinkPacketQueue *queue) {
    if (queue->partial != NULL) {
        queue->partial = NULL;
        return;
    }
    if (!sub_02033C70(&queue->primary)) {
        sub_02033C70(&queue->secondary);
    }
}

BOOL sub_02033ECC(LinkPacketQueue *queue, LinkFrame *frame, BOOL allowSplit) {
    // The first packet can always span frames. The caller decides for subsequent packets.
    BOOL split = TRUE;
    while (frame->remaining > 0) {
        LinkPacket *packet = sub_02033E88(queue);
        if (packet == NULL) {
            break;
        }
        sub_02033EA8(queue);
        if (!sub_02033D28(packet, frame, queue->buffer, split)) {
            queue->partial = packet;
            break;
        }
        if (frame->remaining == -1) {
            queue->partial = packet;
            return FALSE;
        }
        MI_CpuFill8(packet, 0, sizeof(LinkPacket));
        split = allowSplit;
    }

    for (int i = 0; i < frame->remaining; i++) {
        *frame->data = LINK_PACKET_PADDING;
        frame->data++;
    }
    return TRUE;
}

void sub_02033F44(LinkPacketQueue *queue, int count, LinkBuffer *buffer) {
    MI_CpuFill8(queue, 0, sizeof(LinkPacketQueue));
    queue->entries = Heap_Alloc(HEAP_ID_15, count * sizeof(LinkPacket));
    MI_CpuFill8(queue->entries, 0, count * sizeof(LinkPacket));
    queue->count = count;
    queue->buffer = buffer;
}

void sub_02033F70(LinkPacketQueue *queue) {
    MI_CpuFill8(queue->entries, 0, queue->count * sizeof(LinkPacket));
    queue->primary.head = NULL;
    queue->primary.tail = NULL;
    queue->secondary.head = NULL;
    queue->secondary.tail = NULL;
    queue->partial = NULL;
}

void sub_02033F90(LinkPacketQueue *queue) {
    Heap_Free(queue->entries);
}

BOOL sub_02033F9C(LinkPacketQueue *queue, int command) {
    int i;
    LinkPacket *packet = queue->entries;
    for (i = 0; i < queue->count; i++, packet++) {
        if (packet->command == command) {
            return TRUE;
        }
    }
    return FALSE;
}

s32 sub_02033FC4(u16 mode) {
    u8 maxPeers[NUM_COMM_TYPES] = {
        [COMM_TYPE_TRADE] = 1,
        [COMM_TYPE_SINGLE_BATTLE] = 1,
        [COMM_TYPE_DOUBLE_BATTLE] = 1,
        [COMM_TYPE_MIX_BATTLE] = 1,
        [COMM_TYPE_MULTI_BATTLE_1] = 3,
        [COMM_TYPE_MULTI_BATTLE_2] = 3,
        [COMM_TYPE_6] = 3,
        [COMM_TYPE_MIX_RECORDS] = 4,
        [COMM_TYPE_8] = 3,
        [COMM_TYPE_UNION] = 4,
        [COMM_TYPE_10] = 7,
        [COMM_TYPE_11] = 3,
        [COMM_TYPE_12] = 7,
        [COMM_TYPE_13] = 4,
        [COMM_TYPE_14] = 1,
        [COMM_TYPE_MYSTERY_GIFT] = 4,
        [COMM_TYPE_BATTLE_TOWER] = 1,
        [COMM_TYPE_PARTY] = 1,
        [COMM_TYPE_UNION_APP] = 4,
        [COMM_TYPE_SINGLE_BATTLE_WIFI] = 1,
        [20] = 1,
        [21] = 1,
        [22] = 1,
        [COMM_TYPE_LOGIN_WIFI] = 3,
        [COMM_TYPE_24] = 0,
        [COMM_TYPE_25] = 0,
        [COMM_TYPE_SPIN_TRADE] = 4,
        [COMM_TYPE_BATTLE_FACTORY_LV50] = 1,
        [COMM_TYPE_BATTLE_FACTORY_OPEN] = 1,
        [COMM_TYPE_29] = 2,
        [COMM_TYPE_BATTLE_HALL] = 1,
        [COMM_TYPE_BATTLE_CASTLE] = 1,
        [COMM_TYPE_BATTLE_ARCADE] = 1,
        [COMM_TYPE_WIFI_PLAZA] = 3,
        [COMM_TYPE_FRONTIER_WIFI] = 1,
        [COMM_TYPE_CLUB_WIFI] = 3,
        [COMM_TYPE_EMAIL_WIFI] = 0,
        [COMM_TYPE_FLAT_BATTLE_1] = 1,
        [COMM_TYPE_FLAT_BATTLE_2] = 1,
        [COMM_TYPE_SAFARI_ZONE] = 1,
        [COMM_TYPE_POKEATHLON] = 3,
    };
    GF_ASSERT(mode < NUM_COMM_TYPES);
    return maxPeers[mode];
}

s32 sub_02033FF0(u16 mode) {
    u8 minPeers[NUM_COMM_TYPES] = {
        [COMM_TYPE_TRADE] = 1,
        [COMM_TYPE_SINGLE_BATTLE] = 1,
        [COMM_TYPE_DOUBLE_BATTLE] = 1,
        [COMM_TYPE_MIX_BATTLE] = 1,
        [COMM_TYPE_MULTI_BATTLE_1] = 3,
        [COMM_TYPE_MULTI_BATTLE_2] = 3,
        [COMM_TYPE_6] = 1,
        [COMM_TYPE_MIX_RECORDS] = 1,
        [COMM_TYPE_8] = 1,
        [COMM_TYPE_UNION] = 1,
        [COMM_TYPE_10] = 1,
        [COMM_TYPE_11] = 1,
        [COMM_TYPE_12] = 1,
        [COMM_TYPE_13] = 1,
        [COMM_TYPE_14] = 1,
        [COMM_TYPE_MYSTERY_GIFT] = 1,
        [COMM_TYPE_BATTLE_TOWER] = 1,
        [COMM_TYPE_PARTY] = 1,
        [COMM_TYPE_UNION_APP] = 1,
        [COMM_TYPE_SINGLE_BATTLE_WIFI] = 1,
        [20] = 1,
        [21] = 1,
        [22] = 1,
        [COMM_TYPE_LOGIN_WIFI] = 1,
        [COMM_TYPE_24] = 0,
        [COMM_TYPE_25] = 0,
        [COMM_TYPE_SPIN_TRADE] = 1,
        [COMM_TYPE_BATTLE_FACTORY_LV50] = 1,
        [COMM_TYPE_BATTLE_FACTORY_OPEN] = 1,
        [COMM_TYPE_29] = 1,
        [COMM_TYPE_BATTLE_HALL] = 1,
        [COMM_TYPE_BATTLE_CASTLE] = 1,
        [COMM_TYPE_BATTLE_ARCADE] = 1,
        [COMM_TYPE_WIFI_PLAZA] = 1,
        [COMM_TYPE_FRONTIER_WIFI] = 1,
        [COMM_TYPE_CLUB_WIFI] = 1,
        [COMM_TYPE_EMAIL_WIFI] = 0,
        [COMM_TYPE_FLAT_BATTLE_1] = 1,
        [COMM_TYPE_FLAT_BATTLE_2] = 1,
        [COMM_TYPE_SAFARI_ZONE] = 1,
        [COMM_TYPE_POKEATHLON] = 1,
    };
    GF_ASSERT(mode < NUM_COMM_TYPES);
    return minPeers[mode];
}

BOOL sub_0203401C(int mode) {
    switch (mode) {
    case COMM_TYPE_MIX_RECORDS:
    case COMM_TYPE_UNION:
    case COMM_TYPE_13:
    case COMM_TYPE_UNION_APP:
    case COMM_TYPE_SPIN_TRADE:
        return TRUE;
    default:
        return FALSE;
    }
}
