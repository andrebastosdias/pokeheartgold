#include "frontier/frontier_battle.h"
#include "msgdata/msg.naix"

#include "msgdata.h"
#include "pm_string.h"
#include "pokemon.h"

void FrontierMon_CopyToPokemon(const FrontierMon *frontierMon, Pokemon *mon, int level) {
    s32 i;
    u32 ivs;
    u32 otId;
    u16 move;
    u8 tempByte;
    u8 pp;

    ZeroMonData(mon);
    if (level == FRONTIER_LEVEL_CODE_50) {
        level = 50;
    } else if (level == FRONTIER_LEVEL_CODE_100) {
        level = MAX_LEVEL;
    }

    ivs = frontierMon->ivsWord & 0x3FFFFFFF;
    CreateMon(mon, frontierMon->species, level, ivs, TRUE, frontierMon->pid, OT_ID_RANDOM_NO_SHINY, 0);
    SetMonData(mon, MON_DATA_COMBINED_IVS, &ivs);
    CalcMonLevelAndStats(mon);
    tempByte = frontierMon->form;
    SetMonData(mon, MON_DATA_FORM, &tempByte);
    SetMonData(mon, MON_DATA_HELD_ITEM, &frontierMon->item);
    for (i = 0; i < MAX_MON_MOVES; i++) {
        move = frontierMon->moves[i];
        SetMonData(mon, MON_DATA_MOVE1 + i, &move);
        tempByte = frontierMon->ppUp >> (i * 2) & 3;
        SetMonData(mon, MON_DATA_MOVE1_PP_UPS + i, &tempByte);
        pp = GetMonData(mon, MON_DATA_MOVE1_MAX_PP + i, NULL);
        SetMonData(mon, MON_DATA_MOVE1_PP + i, &pp);
    }
    otId = frontierMon->otId;
    SetMonData(mon, MON_DATA_OT_ID, &otId);
    tempByte = frontierMon->evs[STAT_HP];
    SetMonData(mon, MON_DATA_HP_EV, &tempByte);
    tempByte = frontierMon->evs[STAT_ATK];
    SetMonData(mon, MON_DATA_ATK_EV, &tempByte);
    tempByte = frontierMon->evs[STAT_DEF];
    SetMonData(mon, MON_DATA_DEF_EV, &tempByte);
    tempByte = frontierMon->evs[STAT_SPEED];
    SetMonData(mon, MON_DATA_SPEED_EV, &tempByte);
    tempByte = frontierMon->evs[STAT_SPATK];
    SetMonData(mon, MON_DATA_SPATK_EV, &tempByte);
    tempByte = frontierMon->evs[STAT_SPDEF];
    SetMonData(mon, MON_DATA_SPDEF_EV, &tempByte);
    SetMonData(mon, MON_DATA_ABILITY, &frontierMon->ability);
    SetMonData(mon, MON_DATA_FRIENDSHIP, &frontierMon->friendship);
    if (frontierMon->useSpeciesName) {
        MsgData *msgData = NewMsgDataFromNarc(MSGDATA_LOAD_LAZY, NARC_msgdata_msg, msg_0237, HEAP_ID_FIELD1);
        String *name = NewString_ReadMsgData(msgData, frontierMon->species);
        SetMonData(mon, MON_DATA_NICKNAME_STRING, name);
        String_Delete(name);
        DestroyMsgData(msgData);
    } else {
        SetMonData(mon, MON_DATA_NICKNAME, frontierMon->nickname);
    }
    SetMonData(mon, MON_DATA_LANGUAGE, &frontierMon->language);
    CalcMonLevelAndStats(mon);
}
