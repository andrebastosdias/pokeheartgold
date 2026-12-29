#include "constants/comm_type.h"

#include "unk_02032844.h"
#include "unk_02033AE0.h"
#include "unk_02034354.h"
#include "unk_02034B0C.h"
#include "unk_02037C94.h"

static int sub_02035610(void);

BOOL sub_02035218(int index) {
    if (sub_02033298() == 2) {
        sub_02032E24();
        return FALSE;
    }
    if (sub_02033298() == 1) {
        int mode = sub_0203993C();
        _021D4134.state->channel = _021D4134.state->parents[index].channel;
        if (sub_0203401C(mode)) {
            sub_02032B84(1, _021D4134.state->parents[index].bssid, 0);
        } else {
            sub_0203373C(1, &_021D4134.state->parents[index]);
        }
        return TRUE;
    }
    return FALSE;
}

void sub_0203528C(void) {
    sub_02034C94();
    for (int i = 0; i < 16; i++) {
        // The original checks the timer twice before decrementing.
        if (_021D4134.state->scanTimers[i] != 0) {
            if (_021D4134.state->scanTimers[i] > 0) {
                _021D4134.state->scanTimers[i]--;
                if (_021D4134.state->scanTimers[i] == 0) {
                    _021D4134.state->scanChanged = TRUE;
                }
            }
        }
    }
}

void sub_020352D8(void) {
    int mode = sub_0203993C();
    PlayerProfile *profile = sub_02035784();

    if (mode != COMM_TYPE_MYSTERY_GIFT) {
        LinkGameInfo *info = _021D4134.state->gameInfo;
        GF_ASSERT((int)LinkBattleRuleset_sizeof() <= 32);
        GF_ASSERT(PlayerProfile_sizeof() == 32);
        MI_CpuCopy8(profile, info->payload.player.profile, PlayerProfile_sizeof());
        MI_CpuCopy8(_021D4134.state->ruleset, info->payload.player.ruleset, LinkBattleRuleset_sizeof());
        info->trainerId = PlayerProfile_GetTrainerID(profile);
        info->mode = sub_0203993C();
        info->subMode = sub_02039954();
        MI_CpuCopy8(_021D4134.state->message, info->payload.player.message, 8);
        info->payload.player.unk_54 = sub_02033AB8();
    } else {
        LinkGameInfo *info = _021D4134.state->gameInfo;
        info->trainerId = PlayerProfile_GetTrainerID(profile);
        info->mode = sub_0203993C();
        info->subMode = sub_02039954();
        MI_CpuCopy8(_021D4134.state->data, info->payload.data, sizeof(info->payload.data));
    }
    DC_FlushRange(_021D4134.state->gameInfo, sizeof(LinkGameInfo));
    sub_02033240(_021D4134.state->gameInfo, sizeof(LinkGameInfo));
}

static void sub_020353B8(void) {
    LinkGameInfo *info = _021D4134.state->gameInfo;
    if (info->playerCount != sub_02035610()) {
        info->playerCount = sub_02035610();
        DC_FlushRange(_021D4134.state->gameInfo, sizeof(LinkGameInfo));
        sub_02033240(_021D4134.state->gameInfo, sizeof(LinkGameInfo));
        sub_020339B4(_021D4134.state->gameInfo, sizeof(LinkGameInfo), _021D4134.state->ggid, _021D4134.tgid);
    }
}

static void sub_0203540C(u16 connectedMask) {
    u32 status = sub_02033298();
    BOOL disconnected = sub_020347CC();
    sub_020353B8();

    if (sub_020338F4() == 0 && sub_0203567C() == 0 && _021D4134.state->errorIfHostAlone) {
        _021D4134.state->error = TRUE;
    }
    if (_021D4134.state->initialMask == 0xFFFF) {
        _021D4134.state->initialMask = connectedMask;
    }
    if (_021D4134.state->checkPeerLoss) {
        // Compare the numeric masks, even when the number of peers is unchanged.
        if (_021D4134.state->initialMask > connectedMask) {
            _021D4134.state->error = TRUE;
        }
        if (disconnected) {
            _021D4134.state->error = TRUE;
        }
    }
    if (sub_020332AC() == 25) {
        sub_020399DC(0);
    }

    switch (status) {
    case 0:
        if (_021D4134.state->shutdown == LINK_LOCAL_STOP_AND_FREE) {
            sub_020350D4();
        } else if (_021D4134.state->shutdown == LINK_LOCAL_STOP_AND_KEEP) {
            _021D4134.state->shutdown = LINK_LOCAL_STOPPED;
        }
        break;
    case 1:
        if (_021D4134.state->shutdown == LINK_LOCAL_STOP_AND_FREE && sub_020338D0()) {
            return;
        }
        if (_021D4134.state->shutdown == LINK_LOCAL_STOP_AND_KEEP && sub_020338D0()) {
            return;
        }
        break;
    case 8:
    case 9:
        if (_021D4134.state != NULL) {
            _021D4134.state->error = TRUE;
        }
        break;
    case 7: {
        u16 channel = sub_02033468();
        if (_021D4134.state->channelTimer == 0) {
            _021D4134.state->measuredChannel = channel;
            _021D4134.state->channelTimer = 5;
        } else {
            _021D4134.state->channelTimer--;
        }
        channel = _021D4134.state->measuredChannel;
        if (_021D4134.state->renewTgid) {
            _021D4134.tgid = WM_GetNextTgid();
        }
        sub_020352D8();
        int maxEntry = sub_02033FC4(sub_0203993C());
        sub_02033668(0, _021D4134.tgid, channel, maxEntry, sub_02035724(sub_0203993C()), _021D4134.state->entryFlag);
        _021D4134.state->channel = channel;
        break;
    }
    }
}

void sub_020355C8(u16 connectedMask) {
    if (_021D4134.state != NULL) {
        sub_0203540C(connectedMask);
    }
}

static BOOL sub_020355DC(u16 netId) {
    if (_021D4134.state == NULL) {
        return FALSE;
    }
    if (sub_02033298() != 4) {
        return FALSE;
    }
    BOOL connected = (sub_02033250() & (1 << netId)) != 0;
    return connected;
}

static int sub_02035610(void) {
    int count = 0;
    for (int i = 0; i < 8; i++) {
        if (sub_020355DC(i)) {
            count++;
        }
    }
    return count;
}

BOOL sub_02035630(void) {
    if (_021D4134.state != NULL && _021D4134.state->shutdown == LINK_LOCAL_STOPPED) {
        return TRUE;
    }
    return FALSE;
}
