#include "frontier/battle_castle.h"
#include "frontier/frontier_script_context.h"

BOOL FrtCmd_155(FrontierScriptContext *ctx);

BOOL FrtCmd_155(FrontierScriptContext *ctx) {
    CastleContext *castle = Frontier_GetData(ctx->frontierSystem->unk0);
    BattleSetup *setup = castle->battleSetup;

    Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(castle->playerParty, 0, Party_GetMonByIndex(setup->party[BATTLER_PLAYER], 0));
    Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(castle->playerParty, 1, Party_GetMonByIndex(setup->party[BATTLER_PLAYER], 1));
    if (!BattleCastle_MultiplayerCheck(castle->type)) {
        Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(castle->playerParty, 2, Party_GetMonByIndex(setup->party[BATTLER_PLAYER], 2));
    } else {
        Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(castle->playerParty, 2, Party_GetMonByIndex(setup->party[BATTLER_PLAYER2], 0));
        Party_SafeCopyMonToSlot_ResetAprijuiceModifiers(castle->playerParty, 3, Party_GetMonByIndex(setup->party[BATTLER_PLAYER2], 1));
    }

    castle->battleWon = IsBattleResultWin(setup->winFlag);
    BattleSetup_Delete(setup);
    return FALSE;
}
