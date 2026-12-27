#include "unk_0202FBCC.h"

#include "save_arrays.h"

u32 sub_0202FBCC(void) {
    return sizeof(struct UnkStruct_0202FBCC);
}

void sub_0202FBD4(struct UnkStruct_0202FBCC *record) {
    MI_CpuClear32(record, sizeof(struct UnkStruct_0202FBCC));
    record->unk0 = -1;
}

void sub_0202FBF0(SaveData *save, enum HeapID heapID, int *out) {
    if (_021D2AF8 != NULL) {
        Heap_Free(_021D2AF8);
        _021D2AF8 = NULL;
    }
    _021D2AF8 = sub_0202711C(save, heapID, out, 0);
    sub_0202FBD4(_021D2AF8);
}

void sub_0202FC24(void) {
    GF_ASSERT(_021D2AF8 != NULL);
    Heap_Free(_021D2AF8);
    _021D2AF8 = NULL;
}

BOOL sub_0202FC48(void) {
    return _021D2AF8 != NULL;
}
