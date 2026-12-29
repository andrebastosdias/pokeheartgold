#include "constants/items.h"
#include "constants/species.h"
	.rodata

.public sMoonBallPokemon

sMoonBallPokemon: ; 0x0226C3E8
	.short SPECIES_NIDORAN_F
	.short SPECIES_NIDORINA
	.short SPECIES_NIDOQUEEN
	.short SPECIES_NIDORAN_M
	.short SPECIES_NIDORINO
	.short SPECIES_NIDOKING
	.short SPECIES_CLEFFA
	.short SPECIES_CLEFAIRY
	.short SPECIES_CLEFABLE
	.short SPECIES_IGGLYBUFF
	.short SPECIES_JIGGLYPUFF
	.short SPECIES_WIGGLYTUFF
	.short SPECIES_SKITTY
	.short SPECIES_DELCATTY

.public sPickupTable1

sPickupTable1: ; 0x0226C404
	.short ITEM_POTION, ITEM_ANTIDOTE, ITEM_SUPER_POTION, ITEM_GREAT_BALL, ITEM_REPEL, ITEM_ESCAPE_ROPE
	.short ITEM_FULL_HEAL, ITEM_HYPER_POTION, ITEM_ULTRA_BALL, ITEM_REVIVE, ITEM_RARE_CANDY, ITEM_SUN_STONE, ITEM_MOON_STONE, ITEM_HEART_SCALE
	.short ITEM_FULL_RESTORE, ITEM_MAX_REVIVE, ITEM_PP_UP, ITEM_MAX_ELIXIR

.public sLevelUpNameplateTemplate

sLevelUpNameplateTemplate: ; 0x0226C428
	.short 0x80, 0x00, 0x00
	.short 0
	.word 200, 0, 1
	.word 20021, 20016, 20013, 20013, -1, -1
	.word 1, 0

.public sPokeIconTemplate

sPokeIconTemplate: ; 0x0226C45C
	.short 0x98, 0x18, 0x00
	.short 0
	.word 100, 0, 1
	.word 20022, 20017, 20014, 20014, -1, -1
	.word 1, 0
