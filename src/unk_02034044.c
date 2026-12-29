#include "constants/comm_type.h"

#include "unk_02033AE0.h"

BOOL sub_02034044(int mode) {
    switch (mode) {
    case 19:
    case 20:
    case 21:
    case 22:
    case 23:
    case 24:
    case 25:
    case 29:
    case 33:
    case 34:
    case 35:
    case 36:
        return TRUE;
    default:
        return FALSE;
    }
}

BOOL sub_02034084(int mode) {
    switch (mode) {
    case COMM_TYPE_29:
    case COMM_TYPE_WIFI_PLAZA:
    case COMM_TYPE_CLUB_WIFI:
        return TRUE;
    default:
        return FALSE;
    }
}

BOOL sub_02034098(int mode) {
    switch (mode) {
    case COMM_TYPE_SINGLE_BATTLE_WIFI:
    case 20:
    case 21:
    case 22:
    case COMM_TYPE_LOGIN_WIFI:
    case COMM_TYPE_FRONTIER_WIFI:
        return TRUE;
    default:
        return FALSE;
    }
}

BOOL sub_020340C4(int mode) {
    switch (mode) {
    case COMM_TYPE_SINGLE_BATTLE:
    case COMM_TYPE_DOUBLE_BATTLE:
    case COMM_TYPE_MIX_BATTLE:
    case COMM_TYPE_MULTI_BATTLE_1:
    case COMM_TYPE_MULTI_BATTLE_2:
    case COMM_TYPE_8:
    case COMM_TYPE_FLAT_BATTLE_1:
    case COMM_TYPE_FLAT_BATTLE_2:
    case COMM_TYPE_SAFARI_ZONE:
    case COMM_TYPE_POKEATHLON:
        return TRUE;
    default:
        return FALSE;
    }
}
