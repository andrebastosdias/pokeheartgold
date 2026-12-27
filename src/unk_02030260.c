#include "unk_0202FBCC.h"

void sub_02030260(int battlerId, u32 offset, u8 data) {
    if (_021D2AF8 != NULL) {
        _021D2AF8->recordedInputs[battlerId][offset] = data;
    }
}

u8 sub_0203027C(int battlerId, u32 offset) {
    GF_ASSERT(_021D2AF8 != NULL);
    return _021D2AF8->recordedInputs[battlerId][offset];
}
