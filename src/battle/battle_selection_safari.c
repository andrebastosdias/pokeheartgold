// Keep ov12_0226D15A immediately after the 26 escape rate bytes
#pragma ipa off

#include "battle/battle_selection.h"

// Numerator and denominator for each escape rate stage
const u8 sSafariEscapeRateStages[13][2] = {
    { 10, 40 },
    { 10, 35 },
    { 10, 30 },
    { 10, 25 },
    { 10, 20 },
    { 10, 15 },
    { 10, 10 },
    { 15, 10 },
    { 20, 10 },
    { 25, 10 },
    { 30, 10 },
    { 35, 10 },
    { 40, 10 },
};

const u16 ov12_0226D15A[] = {
    0x0000,
    0x7297,
    0x3FFF,
    0x7AF0,
    0x7ADF,
    0x53D7,
    0x67F5,
    0x7B2C,
    0x2B7E,
    0x431F,
    0x7BDD,
    0x2A3F,
    0x293F,
    0x45CE,
    0x731F,
    0x7F51,
    0x151E,
    0x7ADF,
    0x7ADF,
    0x7ADF,
    0x7ADF,
    0x7ADF,
    0x7ADF,
    0x7ADF,
    0x7ADF,
};
