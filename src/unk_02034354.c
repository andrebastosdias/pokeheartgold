#include "unk_02034354.h"

#include "friend_group.h"
#include "heap.h"
#include "save_wifi_history.h"
#include "unk_0202C034.h"
#include "unk_02034B0C.h"
#include "unk_02035900.h"

enum {
    LINK_PLAYER_INFO = 3,
    LINK_PLAYER_RELAY,
    LINK_PLAYER_COMPLETE,
};

LinkPlayerInfo *_021D4130;

void sub_02034354(SaveData *saveData, const LinkBattleRuleset *ruleset) {
    PlayerProfile *profile = Save_PlayerData_GetProfile(saveData);
    if (_021D4130 == NULL) {
        _021D4130 = Heap_Alloc(HEAP_ID_15, sizeof(LinkPlayerInfo));
        MI_CpuFill8(_021D4130, 0, sizeof(LinkPlayerInfo));
        for (int i = 0; i < 8; i++) {
            _021D4130->profiles[i] = &_021D4130->players[i].profile;
            sub_020346E8(i);
        }
        _021D4130->complete = FALSE;
        _021D4130->pending = FALSE;
        _021D4130->lastNetId = 0;
        _021D4130->saveData = saveData;
        _021D4130->ruleset = ruleset;
        PlayerProfile_Copy(profile, _021D4130->profiles[0]);
    }
}

void sub_020343E4(void) {
    if (_021D4130 != NULL) {
        for (int i = 0; i < 8; i++) {
            _021D4130->profiles[i] = NULL;
        }
        if (_021D4130 != NULL) {
            Heap_Free(_021D4130);
        }
        _021D4130 = NULL;
    }
}

BOOL sub_02034420(void) {
    return _021D4130 != NULL;
}

void sub_02034434(void) {
    int netId = sub_0203769C();
    SAV_FRIEND_GRP *group = Save_FriendGroup_Get(_021D4130->saveData);
    WiFiList *list = sub_0202C6F4(_021D4130->saveData);
    SaveWiFiHistory *history = Save_WiFiHistory_Get(_021D4130->saveData);
    PlayerProfile *profile = _021D4130->profile;
    if (profile == NULL) {
        profile = Save_PlayerData_GetProfile(_021D4130->saveData);
    }
    PlayerProfile_Copy(profile, _021D4130->profiles[netId]);
    OS_GetMacAddress(_021D4130->players[netId].macAddress);
    MI_CpuCopy8(sub_0202C7E0(group, 1, 0), _021D4130->players[netId].groupName, sizeof(_021D4130->players[netId].groupName));
    _021D4130->players[netId].country = WifiHistory_GetPlayerCountry(history);
    _021D4130->players[netId].region = WiFiHistory_GetPlayerRegion(history);
    _021D4130->players[netId].unk_65 = 0;
    DWC_CreateExchangeToken(sub_0202C08C(list), &_021D4130->players[netId].friendData);
    MI_CpuFill8(&_021D4130->players[netId].ruleset, 0, sizeof(LinkBattleRuleset));
    if (_021D4130->ruleset != NULL) {
        LinkBattleRuleset_Copy(_021D4130->ruleset, &_021D4130->players[netId].ruleset);
    }
    sub_02037030(LINK_PLAYER_INFO, &_021D4130->players[netId], sizeof(LinkPlayerPacket));
}

u32 sub_02034520(void) {
    return sizeof(LinkPlayerPacket);
}

void sub_02034524(int netId, int size, void *data, void *context) {
    if (_021D4130 != NULL) {
        _021D4130->complete = TRUE;
    }
}

void sub_0203453C(int netId, int size, void *data, void *context) {
    if (_021D4130 == NULL || !sub_020373B4(netId)) {
        return;
    }

    // The sender relays records for other players.
    LinkPlayerPacket *packet = data;
    MI_CpuCopy8(packet, &_021D4130->players[packet->netId], sizeof(LinkPlayerPacket));
    _021D4130->lastNetId = packet->netId;
    if (PlayerProfile_IsNameEmpty(_021D4130->profiles[_021D4130->lastNetId]) == TRUE) {
        return;
    }
    if (_021D4130->status[_021D4130->lastNetId] < 2) {
        _021D4130->status[_021D4130->lastNetId] = 1;
        if (_021D4130->lastNetId == sub_0203769C()) {
            _021D4130->status[_021D4130->lastNetId] = 3;
        }
    }
}

void sub_020345D0(int netId, int size, void *data, void *context) {
    if (_021D4130 != NULL) {
        MI_CpuCopy8(data, &_021D4130->players[netId], sizeof(LinkPlayerPacket));
        sub_020357C4(_021D4130->players[netId].macAddress, netId);
        _021D4130->status[netId] = 1;
        if (netId == sub_0203769C()) {
            _021D4130->status[netId] = 3;
        } else {
            _021D4130->pending = TRUE;
        }
    }
}

BOOL sub_02034638(void) {
    if (!_021D4130->pending) {
        return FALSE;
    }
    if (sub_0203769C() != 0) {
        return FALSE;
    }
    if (!sub_02037824(LINK_PLAYER_COMPLETE)) {
        for (int i = 0; i < 8; i++) {
            if (_021D4130->status[i] != 0) {
                _021D4130->players[i].netId = i;
                MI_CpuCopy8(_021D4130->profiles[i], &_021D4130->players[i].profile, PlayerProfile_sizeof());
                sub_0203753C(LINK_PLAYER_RELAY, &_021D4130->players[i], sizeof(LinkPlayerPacket));
            }
        }
        sub_0203753C(LINK_PLAYER_COMPLETE, NULL, 0);
        _021D4130->pending = FALSE;
        return TRUE;
    }
    return FALSE;
}

int sub_020346D4(void) {
    return _021D4130->pending;
}

void sub_020346E8(int netId) {
    PlayerProfile_Init(_021D4130->profiles[netId]);
    _021D4130->status[netId] = 0;
}
