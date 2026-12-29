#ifndef POKEHEARTGOLD_BATTLE_DISPLAY_SEND_OUT_H
#define POKEHEARTGOLD_BATTLE_DISPLAY_SEND_OUT_H

#include "constants/sndseq.h"

#include "battle/battle_display_tasks.h"
#include "battle/battle_system.h"

#include "unk_02005D10.h"

extern const s16 ov07_022377DC[][2];
extern const s16 ov07_022377F4[][3];
extern const u16 ov12_0226D15A[];

static inline void CreateSendOutPokepic(BattleSendOutTask *data, PokepicAnimScript *script) {
    PokepicManager *manager = BattleSystem_GetPokepicManager(data->battleSystem);
    NARC_ReadPokepicAnimScript(data->opponentData->narc, script, data->species, data->battlerType);
    data->opponentData->pokepic = ov12_022612A4(data->battleSystem, manager, &data->template, ov07_022377DC[data->battlerType][0], ov07_022377F4[data->battlerType][1], ov07_022377F4[data->battlerType][2], data->yOffset, data->shadowHeight, data->shadowXOffset, data->shadowSize, data->battler, script, NULL);
    Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_AFFINEW, 0);
    Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_AFFINEH, 0);
    Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_SHADOW_YADJ_REQ, FALSE);
    Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_VANISHED, TRUE);
}

static inline void RevealSendOutPokepic(BattleSendOutTask *data) {
    Pokepic_StartPaletteFade(data->opponentData->pokepic, 16, 16, 0, ov12_0226D15A[data->capturedBall]);
    Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_VANISHED, FALSE);
    ov07_02232A44(data->sealEffect);
    if (data->facing == MON_PIC_FACING_FRONT) {
        sub_0200602C(SEQ_SE_DP_BOWA2, 117);
    } else {
        sub_0200602C(SEQ_SE_DP_BOWA2, -117);
    }
}

static inline void StartSendOutAnimation(BattleSendOutTask *data, int framesPer) {
    if (data->facing == MON_PIC_FACING_FRONT) {
        Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_SHADOW_AFFINE, FALSE);
    }
    ov12_02261F38(data->battleSystem, data->battler, data->battlerType, data->opponentData->pokepic, data->opponentData->narc, data->species, data->form, data->facing, data->cryModulation);
    Pokepic_StartPaletteFade(data->opponentData->pokepic, 16, 0, framesPer, ov12_0226D15A[data->capturedBall]);
    data->state = 5;
}

static inline void UpdateSendOutScale(BattleSendOutTask *data) {
    if (Pokepic_GetAttr(data->opponentData->pokepic, POKEPIC_AFFINEW) == 256 && !ov07_02232A54(data->sealEffect)) {
        StartSendOutAnimation(data, 0);
    } else if (Pokepic_GetAttr(data->opponentData->pokepic, POKEPIC_AFFINEW) >= 256) {
        Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_AFFINEW, 256);
        Pokepic_SetAttr(data->opponentData->pokepic, POKEPIC_AFFINEH, 256);
        StartSendOutAnimation(data, 1);
    } else {
        Pokepic_AddAttr(data->opponentData->pokepic, POKEPIC_AFFINEW, 32);
        Pokepic_AddAttr(data->opponentData->pokepic, POKEPIC_AFFINEH, 32);
        sub_0200914C(data->opponentData->pokepic, data->shadowHeight);
    }
}

#endif // POKEHEARTGOLD_BATTLE_DISPLAY_SEND_OUT_H
