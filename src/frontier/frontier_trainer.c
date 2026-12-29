#include "frontier/frontier_battle.h"

#include "string_util.h"

void FrontierTrainer_CopyToBattleSetup(BattleSetup *setup, const FrontierTrainerHeader *trainer, int numMons, int battler, enum HeapID heapID) {
    setup->trainerId[battler] = trainer->index;
    setup->trainer[battler].data.trainerClass = trainer->trainerClass;
    CopyU16StringArray(setup->trainer[battler].name, trainer->name);
    setup->trainer[battler].winMessage.msg_bank = trainer->winMessage.msg_bank;
    setup->trainer[battler].winMessage.msg_no = trainer->winMessage.msg_no;
    setup->trainer[battler].winMessage.fields[0] = trainer->winMessage.fields[0];
    setup->trainer[battler].winMessage.fields[1] = trainer->winMessage.fields[1];
    setup->trainer[battler].loseMessage.msg_bank = trainer->loseMessage.msg_bank;
    setup->trainer[battler].loseMessage.msg_no = trainer->loseMessage.msg_no;
    setup->trainer[battler].loseMessage.fields[0] = trainer->loseMessage.fields[0];
    setup->trainer[battler].loseMessage.fields[1] = trainer->loseMessage.fields[1];
}
