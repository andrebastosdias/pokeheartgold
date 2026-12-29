#include "unk_02032844.h"
#include "unk_02037C94.h"

// Preserve the state reloads and the branch back to the next scan channel.
#pragma push
#pragma optimization_level 2
#pragma opt_common_subs off
BOOL sub_02032C84(void) {
    u16 allowed = WM_GetAllowedChannel();
    if (allowed == 0x8000) {
        sub_02032858(WM_ERRCODE_ILLEGAL_STATE);
        sub_02039AD8(1);
        return FALSE;
    }
    if (allowed == 0) {
        sub_02032858(22);
        sub_02039AD8(1);
        return FALSE;
    }

    if (_021D4124.state->scanChannel == 0) {
        while (TRUE) {
            _021D4124.state->scanParam.channel++;
            if (_021D4124.state->scanParam.channel > 16) {
                _021D4124.state->scanParam.channel = 1;
            }
            if (allowed & (1 << (_021D4124.state->scanParam.channel - 1))) {
                break;
            }
        }
    } else {
        _021D4124.state->scanParam.channel = _021D4124.state->scanChannel;
    }

    _021D4124.state->scanParam.maxChannelTime = WM_GetDispersionScanPeriod() / 3;
    _021D4124.state->scanParam.scanBuf = &_021D4124.state->parent;
    WMErrCode result = WM_StartScan(sub_02032D4C, &_021D4124.state->scanParam);
    if (result != WM_ERRCODE_OPERATING) {
        sub_02032858(result);
        return FALSE;
    }
    return TRUE;
}
#pragma pop
