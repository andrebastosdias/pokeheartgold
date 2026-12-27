#include "battle/battle_022378C0.h"

#include "unk_02035900.h"

void ov12_0223A664(BattleSystem *battleSystem, BattleSetup *setup) {
    int peers[BATTLER_MAX];
    int priority[BATTLER_MAX];
    int i, j, temp;
    int localId, count;

    if (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING) {
        battleSystem->isBattleController = TRUE;
        return;
    }

    for (i = 0; i < BATTLER_MAX; i++) {
        peers[i] = i;
        priority[i] = setup->linkPriority[i];
    }

    localId = sub_0203769C();
    count = sub_02037454();

    // Only a strictly higher priority can displace the first peer.
    for (i = 0; i < count - 1; i++) {
        for (j = i + 1; j < count; j++) {
            if (priority[i] < priority[j]) {
                temp = peers[i];
                peers[i] = peers[j];
                peers[j] = temp;
                temp = priority[i];
                priority[i] = priority[j];
                priority[j] = temp;
            }
        }
    }

    // The opposite side reverses the send-out sequence in StartEncounter.
    if (peers[0] == localId) {
        battleSystem->isBattleController = TRUE;
    } else if (!(battleSystem->battleType & BATTLE_TYPE_FRONTIER)) {
        if (battleSystem->battleType & BATTLE_TYPE_MULTI) {
            int localSeat = sub_020378AC(localId);
            switch (sub_020378AC(peers[0])) {
            case 0:
            case 2:
                if (localSeat & 1) {
                    battleSystem->battleSpecial |= BATTLE_SPECIAL_RECORDED;
                }
                break;
            case 1:
            case 3:
                if (!(localSeat & 1)) {
                    battleSystem->battleSpecial |= BATTLE_SPECIAL_RECORDED;
                }
                break;
            }
        } else {
            battleSystem->battleSpecial |= BATTLE_SPECIAL_RECORDED;
        }
    }
}
