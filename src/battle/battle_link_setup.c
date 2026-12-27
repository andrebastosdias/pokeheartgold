#include "battle/battle_022378C0.h"

#include "unk_02035900.h"

void ov12_0223A664(BattleSystem *battleSystem, BattleSetup *setup) {
    if (battleSystem->battleSpecial & BATTLE_SPECIAL_RECORDING) {
        battleSystem->isBattleController = TRUE;
        return;
    }

    int i;
    int peers[BATTLER_MAX];
    int priority[BATTLER_MAX];
    for (i = 0; i < BATTLER_MAX; i++) {
        peers[i] = i;
        priority[i] = setup->linkPriority[i];
    }

    int localId = sub_0203769C();
    int count = sub_02037454();

    // The lowest peer ID wins a tie for highest priority
    for (i = 0; i < count - 1; i++) {
        for (int j = i + 1; j < count; j++) {
            if (priority[i] < priority[j]) {
                int temp = peers[i];
                peers[i] = peers[j];
                peers[j] = temp;
                temp = priority[i];
                priority[i] = priority[j];
                priority[j] = temp;
            }
        }
    }

    // StartEncounter reverses the send-out order on the other side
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
