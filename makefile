# NgpCraft_base_template - Makefile
# MIT License
#
# Targets: make / make clean / make move_files
# Toolchain: Toshiba cc900 (TLCS-900/H C compiler)
#
# Build outputs:
# - Objects (.rel): build/obj/
# - Link intermediates: project root (tulink/tuconv always write to cwd)
#   move_files cleans them up to build/tmp/
# - Final ROMs: bin/

NAME = main
OBJ_DIR = build/obj
TMP_DIR = build/tmp
OUTPUT_DIR = bin

# Path to Toshiba toolchain (cc900, asm900, tulink, tuconv, s242ngp).
# Windows: set via system environment variables (THOME already defined by installer).
# Linux:   set here or override with: make THOME=/path/to/toshiba
#   Example: THOME = /home/user/toshiba
THOME ?=
export THOME

# Auto-detect Python: prefer 'py -3' (Windows Launcher), fall back to 'python3', then 'python'
# If auto-detection fails, override here: PYTHON := py -3
# The null device depends on the SHELL make runs, not on the OS: with Git for
# Windows on the PATH this make uses Git's sh.exe even from cmd, and `>nul`
# then creates a real file named "nul" in the project (hard to delete).
# build.bat passes PYTHON itself: skip the detection then (under cmd with Git
# installed it prints "path not found" and picks a python that cannot start).
ifeq ($(origin PYTHON),undefined)
ifeq ($(OS),Windows_NT)
    NULDEV := $(if $(findstring sh.exe,$(SHELL)),/dev/null,nul)
    PYTHON := $(shell (where py >$(NULDEV) 2>$(NULDEV) && echo py -3) || (where python3 >$(NULDEV) 2>$(NULDEV) && echo python3) || echo python)
else
    PYTHON := $(shell command -v python3 2>/dev/null && echo python3 || echo python)
endif
endif
CC900_CPU ?= -Nb2

# ---- Feature flags (sync with src/core/ngpc_config.h defaults) ----
NGP_ENABLE_SOUND ?= 1
NGP_ENABLE_FLASH_SAVE ?= 0
NGP_ENABLE_DEBUG ?= 1
NGP_ENABLE_DMA ?= 0
NGP_ENABLE_SPRMUX ?= 0
NGP_ENABLE_PROFILER ?= 0
NGP_PROFILE_RELEASE ?= 0
NGP_DMA_ALLOW_VBLANK_TRIGGER ?= 0
NGP_DMA_INSTALL_DONE_ISR ?= 0
NGP_DMA_INSTALL_REARM_ISR ?= 0
# Display target: 0 = NGPC colour (default), 1 = monochrome NGP game
# (header system code 0x00, K1GE grey levels). See src/core/ngpc_config.h.
NGP_MONO ?= 0

# Mono objects live in their own folder: switching NGP_MONO never links a
# .rel compiled for the other mode (cc900 gives make no header deps).
ifneq ($(strip $(NGP_MONO)),0)
OBJ_DIR = build/obj/mono
endif

CDEFS = \
	-DNGP_ENABLE_SOUND=$(NGP_ENABLE_SOUND) \
	-DNGP_ENABLE_FLASH_SAVE=$(NGP_ENABLE_FLASH_SAVE) \
	-DNGP_ENABLE_DEBUG=$(NGP_ENABLE_DEBUG) \
	-DNGP_ENABLE_DMA=$(NGP_ENABLE_DMA) \
	-DNGP_ENABLE_SPRMUX=$(NGP_ENABLE_SPRMUX) \
	-DNGP_ENABLE_PROFILER=$(NGP_ENABLE_PROFILER) \
	-DNGP_PROFILE_RELEASE=$(NGP_PROFILE_RELEASE) \
	-DNGP_DMA_ALLOW_VBLANK_TRIGGER=$(NGP_DMA_ALLOW_VBLANK_TRIGGER) \
	-DNGP_DMA_INSTALL_DONE_ISR=$(NGP_DMA_INSTALL_DONE_ISR) \
	-DNGP_DMA_INSTALL_REARM_ISR=$(NGP_DMA_INSTALL_REARM_ISR) 	-DNGP_MONO=$(NGP_MONO) \
	-DNGP_FAR=__far \
	-DNGP_NEAR=__near

# ---- Code modules ----
OBJS = \
    $(OBJ_DIR)/src/main.rel \
    $(OBJ_DIR)/src/core/ngpc_sys.rel \
    $(OBJ_DIR)/src/core/ngpc_vramq.rel \
    $(OBJ_DIR)/src/core/ngpc_vramq_asm.rel \
    $(OBJ_DIR)/src/core/ngpc_log.rel \
    $(OBJ_DIR)/src/core/ngpc_assert.rel \
    $(OBJ_DIR)/src/gfx/ngpc_gfx.rel \
    $(OBJ_DIR)/src/gfx/ngpc_sprite.rel \
    $(OBJ_DIR)/src/gfx/ngpc_text.rel \
    $(OBJ_DIR)/src/core/ngpc_input.rel \
    $(OBJ_DIR)/src/core/ngpc_timing.rel \
    $(OBJ_DIR)/src/core/ngpc_math.rel \
    $(OBJ_DIR)/src/core/ngpc_flash.rel \
    $(OBJ_DIR)/src/gfx/ngpc_bitmap.rel \
    $(OBJ_DIR)/src/core/ngpc_rtc.rel \
    $(OBJ_DIR)/src/gfx/ngpc_metasprite.rel \
    $(OBJ_DIR)/src/fx/ngpc_palfx.rel \
    $(OBJ_DIR)/src/fx/ngpc_raster.rel \
    $(OBJ_DIR)/src/fx/ngpc_lz.rel \
    $(OBJ_DIR)/src/fx/ngpc_lut.rel \
    $(OBJ_DIR)/src/core/ngpc_runtime.rel \
    $(OBJ_DIR)/src/core/ngpc_runtime_alias.rel \
    $(OBJ_DIR)/src/core/ngpc_syspatch.rel

ifneq ($(strip $(NGP_ENABLE_FLASH_SAVE)),0)
OBJS += $(OBJ_DIR)/src/core/ngpc_flash_asm.rel
endif

ifneq ($(strip $(NGP_ENABLE_PROFILER)),0)
OBJS += $(OBJ_DIR)/src/fx/ngpc_debug.rel
endif

# corrigé campagne 2026-11-08 : ngpc_sprmux est abandonné (ROADMAP.md), sa
# source n'existe plus ; l'option échoue avec un message au lieu de
# "No rule to make target ngpc_sprmux.rel". Pour >64 sprites : optional/ngpc_soam.
ifneq ($(strip $(NGP_ENABLE_SPRMUX)),0)
$(error NGP_ENABLE_SPRMUX=1 : module ngpc_sprmux abandonne (voir ROADMAP.md), source absente. Utiliser optional/ngpc_soam ou laisser NGP_ENABLE_SPRMUX=0)
endif

ifneq ($(strip $(NGP_ENABLE_DMA)),0)
OBJS += $(OBJ_DIR)/src/fx/ngpc_dma.rel
OBJS += $(OBJ_DIR)/src/fx/ngpc_dma_prog.rel
OBJS += $(OBJ_DIR)/src/fx/ngpc_dma_raster.rel
endif

# ---- Sound driver/data ----
ifneq ($(strip $(NGP_ENABLE_SOUND)),0)
OBJS += $(OBJ_DIR)/src/audio/sounds.rel
OBJS += $(OBJ_DIR)/sound/sound_data.rel
endif

# ---- Graphics data (tiles, sprites, palettes) ----
OBJS += $(OBJ_DIR)/GraphX/gfx_data.rel
OBJS += $(OBJ_DIR)/GraphX/intro_ngpc_craft_png.rel

TARGET_ABS = $(NAME).abs
TARGET_S24 = $(NAME).s24
TARGET_NGP = $(NAME).ngp

# system.lib — required for CLR_FLASH_RAM (block 33 erase, BIOS bug workaround).
# SysLib.txt: VECT_FLASHERS cannot erase F16_B32/B33/B34 on 16Mbit carts.
# Override path if your system.lib is elsewhere:
#   make SYSTEM_LIB=C:/path/to/system.lib
SYSTEM_LIB ?=
# Default clean build: keep this empty.
# Only pass SYSTEM_LIB if you explicitly need Toshiba flash helper symbols.

# Library linked last (see lib/README.md). NGPC_LIB chooses it:
#   ngpcraft (default) : lib/ngpcraft.lib, free and open-source replacement for the kit's
#                        system.lib + c900ml.lib (https://github.com/Tixul/NgpCraft_Toolchain)
#   official           : the kit's c900ml.lib ($(THOME)/LIB) and system.lib (SYSTEM_LIB, or
#                        system.lib at the project root)
#   none               : no library
# e.g. `make NGPC_LIB=official`, or `SET NGPC_LIB=official` in build.bat. The linker only
# takes the routines your code calls and does not define itself. A SYSTEM_LIB given
# explicitly is always linked first.
NGPC_LIB ?= ngpcraft
NGPCRAFT_LIB ?= lib/ngpcraft.lib

LINK_LIBS =
ifneq ($(strip $(SYSTEM_LIB)),)
LINK_LIBS += "$(SYSTEM_LIB)"
endif
ifeq ($(NGPC_LIB),ngpcraft)
ifneq ($(wildcard $(NGPCRAFT_LIB)),)
LINK_LIBS += "$(NGPCRAFT_LIB)"
# its C headers (stdio.h, string.h, math.h...): after the project's own ones
CDEFS += -I$(dir $(NGPCRAFT_LIB))include
endif
endif
ifeq ($(NGPC_LIB),official)
ifeq ($(strip $(SYSTEM_LIB)),)
ifneq ($(wildcard system.lib),)
LINK_LIBS += "system.lib"
endif
endif
LINK_LIBS += "$(THOME)/LIB/c900ml.lib"
endif

# ---- Rules ----

.PHONY: all clean move_files

all: $(TARGET_NGP)

$(OBJ_DIR)/%.rel: %.c
	$(PYTHON) tools/build_utils.py compile $< $@ $(CC900_CPU) $(CDEFS)

$(OBJ_DIR)/%.rel: %.asm
	$(PYTHON) tools/build_utils.py asm $< $@

# ---- Generated scene header dependencies ----
# cc900 does not emit .d dependency files, so make cannot auto-detect header
# changes.  List GraphX/gen/*.h explicitly: when any generated scene header
# changes, the files that include them are rebuilt.
_GEN_HEADERS := $(wildcard GraphX/gen/*.h)
ifneq ($(_GEN_HEADERS),)
$(OBJ_DIR)/src/main.rel: $(_GEN_HEADERS)
$(OBJ_DIR)/src/ngpng_autorun_main.rel: $(_GEN_HEADERS)
endif

$(TARGET_NGP): makefile ngpc.lcf $(OBJS)
	$(PYTHON) tools/build_utils.py link $(TARGET_ABS) ngpc.lcf $(OBJS) $(LINK_LIBS)
	$(PYTHON) tools/build_utils.py s242ngp $(TARGET_S24)
	$(PYTHON) tools/build_utils.py copy $(TARGET_NGP) $(OUTPUT_DIR)/$(NAME).ngc

clean:
	$(PYTHON) tools/build_utils.py clean

move_files:
	$(PYTHON) tools/build_utils.py move $(NAME) $(TMP_DIR)
