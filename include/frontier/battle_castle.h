#ifndef POKEHEARTGOLD_BATTLE_CASTLE_H
#define POKEHEARTGOLD_BATTLE_CASTLE_H

#include "frontier/frontier_battle.h"
#include "frontier/overlay_80_02229EE0.h"

typedef struct CastleContext {
    enum HeapID heapID;
    SaveData *saveData;
    void *save;
    BattleSetup *battleSetup;
    u8 type;
    u8 battleIndex;
    u8 unk12[2];
    u16 winStreak;
    u16 setIndex;
    u32 unk18;
    BOOL battleWon;
    u16 unk20;
    u16 unk22;
    u8 partySlots[3];
    u8 unk27;
    Party *playerParty;
    Party *opponentParty;
    u16 trainerIds[14];
    FrontierTrainerData trainers[2];
    u16 opponentMonIds[4];
    u8 opponentIVs[4];
    u32 opponentPids[4];
    FrontierMon opponentMons[4];
    u8 unk368[2];
    u16 heldItems[3];
    u8 unk370[4];
    u8 unk374[4];
    u8 unk378[4];
    u8 unk37C[4];
    u8 unk380[0x14];
    u16 movePP[4][4];
    u8 unk3B4[0x65E];
    u16 partnerSetIndex;
    u8 unkA14[6];
    u8 receivedCount;
    u8 unkA1B[5];
    u16 *result;
    u8 unkA24[4];
} CastleContext;

void BattleCastle_ReceivePartnerParty(int netId, int size, void *data, void *context);
void BattleCastle_InitRoster(CastleContext *ctx);
void BattleCastle_SetPartyAfterBattle(CastleContext *ctx);
void BattleCastle_UpdatePlayerParty(CastleContext *ctx);
u32 BattleCastleData_Alloc(SaveData *saveData, u32 resume, u8 type, u16 slot1, u16 slot2, u16 slot3, u16 *result);
void BattleCastle_BuildOpponentParty(CastleContext *ctx);
void BattleCastle_ReviveAndCureParty(Party *party);
int BattleCastle_GetLevel(CastleContext *ctx);
u8 BattleCastle_GetMonCount(u8 type, BOOL bothTrainers);
u8 BattleCastle_GetOpponentMonCount(u8 type, BOOL bothTrainers);
BattleSetup *BattleCastle_NewBattleSetup(CastleContext *ctx, FrontierLaunchArgs *args);
BOOL BattleCastle_MultiplayerCheck(u8 type);
u32 BattleCastle_GetAIFlags(CastleContext *ctx);
u32 BattleCastle_GetEffectiveSetIndex(CastleContext *ctx);

#endif // POKEHEARTGOLD_BATTLE_CASTLE_H
