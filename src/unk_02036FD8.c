#include "unk_02032844.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

BOOL sub_02036FD8(int command, void *data, int size) {
    if (!sub_020373B4(sub_0203769C())) {
        return FALSE;
    }
    if (sub_02033DF0(&_021D4140.state->sendQueue, command, data, size, TRUE, FALSE)) {
        return TRUE;
    }
    if (sub_0203993C() == 10) {
        sub_02037974();
    }
    return FALSE;
}

BOOL sub_02037030(int command, void *data, int size) {
    if (!sub_020373B4(sub_0203769C())) {
        return FALSE;
    }
    if (sub_02033DF0(&_021D4140.state->sendQueue, command, data, size, TRUE, TRUE)) {
        return TRUE;
    }
    if (sub_0203993C() == 10) {
        sub_02037974();
    }
    return FALSE;
}

BOOL sub_02037088(int command, void *data, int size) {
    if (sub_0203769C() != 0) {
        GF_ASSERT(FALSE);
        return FALSE;
    }
    if (!sub_020373B4(0)) {
        return FALSE;
    }
    if (sub_02035FF0() == 1) {
        return sub_02036FD8(command, data, size);
    }
    if (sub_02033DF0(&_021D4140.state->hostQueue, command, data, size, TRUE, FALSE)) {
        return TRUE;
    }
    if (sub_0203993C() == 10) {
        sub_02037974();
    }
    return FALSE;
}

BOOL sub_02037108(int command, void *data, int size) {
    if (sub_0203769C() != 0) {
        sub_02037974();
        return FALSE;
    }
    if (!sub_020373B4(0)) {
        return FALSE;
    }
    if (sub_02035FF0() == 1) {
        return sub_02037030(command, data, size);
    }
    if (sub_02033DF0(&_021D4140.state->hostQueue, command, data, size, TRUE, TRUE)) {
        return TRUE;
    }
    if (sub_0203993C() == 10) {
        sub_02037974();
    }
    return FALSE;
}

BOOL sub_02037184(int command, void *data) {
    return sub_02037108(command, data, 0);
}

int sub_02037190(void) {
    return sub_02033BE4(&_021D4140.state->sendBuffer);
}

static void sub_020371A8(int netId, int command, int size, void *data, LinkReceiveState *receive) {
    sub_02034170(netId, command, size, data);
    receive->command = LINK_PACKET_PADDING;
    receive->size = LINK_PACKET_VARIABLE_SIZE;
    receive->destination = NULL;
    receive->received = 0;
}

static void sub_020371C4(LinkBuffer *buffer, int netId, u8 *data, LinkReceiveState *receive) {
    while (sub_02033BC4(buffer) != 0) {
        int command = receive->command;
        if (command == LINK_PACKET_PADDING) {
            command = sub_02033B68(buffer);
            if (command == LINK_PACKET_PADDING) {
                continue;
            }
        }

        int start = buffer->read;
        receive->command = command;
        int size = receive->size;
        if (size == LINK_PACKET_VARIABLE_SIZE) {
            size = sub_020341DC(command);
            if (_021D4140.state->error) {
                return;
            }
            if (size == LINK_PACKET_VARIABLE_SIZE) {
                // The original checks for one byte before reading both length bytes.
                if (sub_02033BC4(buffer) < 1) {
                    buffer->read = start;
                    return;
                }
                size = sub_02033B68(buffer) << 8;
                size += sub_02033B68(buffer);
                start = buffer->read;
            }
            receive->size = size;
        }

        if (sub_02034244(command)) {
            if (receive->destination == NULL) {
                receive->destination = sub_02034280(command, netId, receive->size);
            }
            int count = sub_02033B4C(buffer, data, size - receive->received);
            if (receive->destination != NULL) {
                MI_CpuCopy8(data, receive->destination + receive->received, count);
            }
            receive->received += count;
            if (receive->received >= size) {
                sub_020371A8(netId, command, size, receive->destination, receive);
                if (command == LINK_SYNC_COMPLETE) {
                    break;
                }
            }
        } else if (sub_02033BC4(buffer) >= size) {
            sub_02033B4C(buffer, data, size);
            sub_020371A8(netId, command, size, data, receive);
            if (command == LINK_SYNC_COMPLETE) {
                break;
            }
        } else {
            buffer->read = start;
            return;
        }
    }
}

void sub_020372E4(void) {
    if (_021D4140.state == NULL || _021D4140.state->skipReceive) {
        return;
    }
    sub_02033C28(&_021D4140.state->hostBuffer);
    if (sub_02033BC4(&_021D4140.state->hostBuffer) > 0) {
        sub_020371C4(&_021D4140.state->hostBuffer, 0, _021D4140.state->receiveData, &_021D4140.state->hostReceive);
    }
}

void sub_02037334(void) {
    if (_021D4140.state == NULL || _021D4140.state->skipReceive) {
        return;
    }
    int count = sub_02033FC4(sub_0203993C()) + 1;
    for (int i = 0; i < count; i++) {
        sub_02033C28(&_021D4140.state->peerBuffers[i]);
        if (sub_02033BC4(&_021D4140.state->peerBuffers[i]) > 0) {
            sub_020371C4(&_021D4140.state->peerBuffers[i], i, _021D4140.state->receiveData, &_021D4140.state->peerReceive[i]);
        }
    }
}

BOOL sub_020373B4(u16 netId) {
    if (_021D4140.state == NULL) {
        return FALSE;
    }

    if (sub_02034044(sub_0203993C())) {
        if (_021D4140.state->wifiReady) {
            u16 mask = DWC_GetAIDBitmap();
            if (mask & (1 << netId)) {
                return TRUE;
            }
        }
        return FALSE;
    }

    if (!sub_02037474()) {
        return FALSE;
    }
    if (sub_02033298() != 4) {
        return FALSE;
    }
    if (netId == sub_0203769C()) {
        return TRUE;
    }
    if (sub_0203769C() == 0) {
        if (sub_02033250() & (1 << netId)) {
            return TRUE;
        }
    } else if (_021D4140.state->connectedMask & (1 << netId)) {
        return TRUE;
    }

    return FALSE;
}

int sub_02037454(void) {
    int count = 0;
    for (int i = 0; i < 8; i++) {
        if (sub_020373B4(i)) {
            count++;
        }
    }
    return count;
}

BOOL sub_02037474(void) {
    if (_021D4140.state != NULL && sub_02034044(sub_0203993C())) {
        return TRUE;
    }
    return sub_02035650();
}
