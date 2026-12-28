#include "battle/battle_022378C0.h"

#include "poke_overlay.h"

FS_EXTERN_OVERLAY(OVY_7);
FS_EXTERN_OVERLAY(trainer_ai);

void ov12_02237ED0(BattleSystem *battleSystem, BOOL useTrainerAIOverlay) {
    GF_ASSERT(battleSystem->useTrainerAIOverlay != useTrainerAIOverlay);

    battleSystem->useTrainerAIOverlay = useTrainerAIOverlay;
    if (useTrainerAIOverlay == FALSE) {
        UnloadOverlayByID(FS_OVERLAY_ID(trainer_ai));
        HandleLoadOverlay(FS_OVERLAY_ID(OVY_7), OVY_LOAD_ASYNC);
    } else {
        UnloadOverlayByID(FS_OVERLAY_ID(OVY_7));
        HandleLoadOverlay(FS_OVERLAY_ID(trainer_ai), OVY_LOAD_ASYNC);
    }
}
