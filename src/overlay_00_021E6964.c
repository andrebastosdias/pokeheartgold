#include <dwc.h>

#include "overlay_00_thumb.h"

int ov00_021E6964(void) {
    if (_0221A680 != NULL) {
        if (_0221A680->state == 7 || _0221A680->state == 8 || _0221A680->state == 16) {
            return DWC_GetMyAID();
        }
    }

    return -1;
}
