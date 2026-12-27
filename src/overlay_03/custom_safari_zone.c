#include "global.h"

#include "overlay_01.h"
#include "overlay_03.h"
#include "safari_zone.h"
#include "task.h"
#include "unk_02033AE0.h"
#include "unk_02034354.h"
#include "unk_02035900.h"
#include "unk_020379A0.h"

typedef struct UnkCommStruct {
    void (*func)();
    SafariZone *safariZone;
    u8 unk8[0x5D0];
} UnkCommStruct; // Size: 0x5D8

static u32 ov03_02258828(void);
static void *ov03_02258830(int netId, void *context, int size);
static void ov03_0225884C(int netId, int size, void *data, void *context);

static void ov03_02258810(void *ptr, UnkCommStruct *unkCommStruct) {
    unkCommStruct->func = ptr;
}

static const LinkPacketHandler ov03_022597FC = {
    ov03_0225884C,
    ov03_02258828,
    ov03_02258830
};

static void ov03_02258814(UnkCommStruct *unkCommStruct) {
    sub_0203410C(&ov03_022597FC, 1, unkCommStruct);
}

static u32 ov03_02258828(void) {
    return 744;
}

static void *ov03_02258830(int netId, void *context, int size) {
    UnkCommStruct *comm = context;
    GF_ASSERT(netId < 2);
    return comm->unk8 + (744 * netId);
}

static void ov03_0225884C(int netId, int size, void *data, void *context) {
    UnkCommStruct *unkCommStruct = context;
    if (netId != sub_0203769C()) {
        SafariZone_SetAreaSet(unkCommStruct->safariZone, 1, data);
        SafariZone_SetLinkLeaderFromProfile(unkCommStruct->safariZone, sub_02034818(netId), HEAP_ID_FIELD2);
    }
}

static UnkCommStruct *ov03_02258878() {
    UnkCommStruct *unkCommStruct = Heap_AllocAtEnd(HEAP_ID_FIELD2, sizeof(UnkCommStruct));
    MI_CpuFill8(unkCommStruct, 0, sizeof(UnkCommStruct));
    return unkCommStruct;
}

static BOOL ov03_02258894(TaskManager *taskManager) {
    UnkCommStruct *unkCommStruct = TaskManager_GetEnvironment(taskManager);
    if (unkCommStruct->func == NULL) {
        Heap_Free(unkCommStruct);
        return TRUE;
    }
    unkCommStruct->func();
    return FALSE;
}

static void ov03_022588B0(UnkCommStruct *unkCommStruct) {
    if (sub_02037B38(13)) {
        sub_02034818(1 - sub_0203769C());
        ov03_02258810(NULL, unkCommStruct);
    }
}

static void ov03_022588D4(UnkCommStruct *unkCommStruct) {
    if (sub_02037B38(12) && sub_02034818(1)) {
        sub_020376D4(22, SafariZone_GetAreaSet(unkCommStruct->safariZone, 0));
        sub_02037AC0(13);
        ov03_02258810(&ov03_022588B0, unkCommStruct);
    }
}

void ov03_02258910(FieldSystem *fieldSystem) {
    UnkCommStruct *unkCommStruct = ov03_02258878();
    unkCommStruct->safariZone = Save_SafariZone_Get(fieldSystem->saveData);
    ov03_02258814(unkCommStruct);
    sub_02037AC0(12);
    ov03_02258810(&ov03_022588D4, unkCommStruct);
    TaskManager_Call(fieldSystem->taskman, &ov03_02258894, unkCommStruct);
}
