#include "unk_02033AE0.h"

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
