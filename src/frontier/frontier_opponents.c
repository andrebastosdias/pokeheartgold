#include "frontier/frontier_battle.h"

#include "heap.h"
#include "math_util.h"

void FrontierMon_InitTeam(FrontierMon *mons, const u16 *monIds, const u8 *ivs, const u32 *pids, u32 *generatedPids, int count, enum HeapID heapID, NarcId narc) {
    for (int i = 0; i < count; i++) {
        u8 iv = ivs == NULL ? 0 : ivs[i];
        u32 pid = pids == NULL ? 0 : pids[i];
        pid = FrontierMon_InitWithRandomOT(&mons[i], monIds[i], i, iv, pid, heapID, narc);
        if (generatedPids != NULL) {
            generatedPids[i] = pid;
        }
    }
}

static u8 Frontier_GetTrainerIV(u16 trainerId) {
    if (trainerId < 100) {
        return 3;
    }
    if (trainerId < 120) {
        return 6;
    }
    if (trainerId < 140) {
        return 9;
    }
    if (trainerId < 160) {
        return 12;
    }
    if (trainerId < 180) {
        return 15;
    }
    if (trainerId < 200) {
        return 18;
    }
    if (trainerId < 220) {
        return 21;
    }
    return 31;
}

static BOOL Frontier_SelectMonIds(const u16 *trainer, const u16 *species, const u16 *items, int excludedCount, int count, u16 *monIds, enum HeapID heapID) {
    FrontierMonNarcData records[PARTY_SIZE];
    GF_ASSERT(count <= PARTY_SIZE);
    u32 id;
    int selected = 0;
    int retries = 0;
    while (selected != count) {
        int i;
        id = (trainer + 2)[LCRandom() % trainer[1]];
        ov80_02229EF4(&records[selected], id, NARC_a_2_0_3);
        for (i = 0; i < selected; i++) {
            if (records[i].species == records[selected].species || records[i].item == records[selected].item) {
                break;
            }
        }
        if (i != selected) {
            continue;
        }
        if (retries < 50) {
            for (i = 0; i < excludedCount; i++) {
                if (records[selected].species == species[i] || records[selected].item == items[i]) {
                    break;
                }
            }
            if (i != excludedCount) {
                retries++;
                continue;
            }
        }
        monIds[selected] = id;
        selected++;
    }
    if (retries >= 50) {
        return TRUE;
    }
    return FALSE;
}

void Frontier_GenerateOpponentMons(u8 count, u16 trainerId, u16 partnerId, u16 *monIds, FrontierMon *mons, u8 *ivs, u32 *pids, u8 multiplayer) {
    int i;
    FrontierTrainerHeader header;
    FrontierMonNarcData record;
    u16 species[4];
    u16 items[4];
    u16 *trainer = ov80_02229F04(&header, trainerId, HEAP_ID_FIELD2, NARC_a_2_0_2);

    for (i = 0; i < count; i++) {
        ivs[i] = Frontier_GetTrainerIV(trainerId);
    }
    if (!multiplayer) {
        Frontier_SelectMonIds(trainer, species, items, 0, count, monIds, HEAP_ID_FIELD2);
    } else {
        Frontier_SelectMonIds(trainer, species, items, 0, count / 2, monIds, HEAP_ID_FIELD2);
        for (i = 0; i < count / 2; i++) {
            ov80_02229EF4(&record, monIds[i], NARC_a_2_0_3);
            species[i] = record.species;
            items[i] = record.item;
        }
        Heap_Free(trainer);
        trainer = ov80_02229F04(&header, partnerId, HEAP_ID_FIELD2, NARC_a_2_0_2);
        Frontier_SelectMonIds(trainer, species, items, count / 2, count / 2, &monIds[count / 2], HEAP_ID_FIELD2);
        for (i = 0; i < count / 2; i++) {
            ivs[i + count / 2] = Frontier_GetTrainerIV(partnerId);
        }
    }
    Heap_Free(trainer);
    FrontierMon_InitTeam(mons, monIds, ivs, NULL, pids, count, HEAP_ID_FIELD2, NARC_a_2_0_3);
}
