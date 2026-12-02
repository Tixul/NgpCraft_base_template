/*
 * ngpc_config.h - Global feature flags for NgpCraft_base_template
 *
 * Part of NgpCraft_base_template (MIT License)
 *
 * This header centralizes compile-time feature toggles.
 * Makefile passes the same symbols with -D by default.
 */

#ifndef NGPC_CONFIG_H
#define NGPC_CONFIG_H

#ifndef NGP_ENABLE_SOUND
#define NGP_ENABLE_SOUND        1
#endif

#ifndef NGP_ENABLE_FLASH_SAVE
#define NGP_ENABLE_FLASH_SAVE   0
#endif

#ifndef NGP_ENABLE_DEBUG
#define NGP_ENABLE_DEBUG        1
#endif

#ifndef NGP_ENABLE_DMA
#define NGP_ENABLE_DMA          0
#endif

/* Module abandonné (ROADMAP.md) : 1 = erreur explicite du makefile. */
#ifndef NGP_ENABLE_SPRMUX
#define NGP_ENABLE_SPRMUX       0
#endif

#ifndef NGP_ENABLE_PROFILER
#define NGP_ENABLE_PROFILER     0
#endif

/* Display target.
 * 0 = NGPC colour game (default): header system code 0x10, K2GE mode,
 *     16 palettes x 3 colours of 4096 per plane.
 * 1 = monochrome game (original NGP + NGPC in compat mode): header system
 *     code 0x00, 2 palettes x 3 grey levels per plane. ngpc_gfx / sprite /
 *     palfx / soam / transition switch to the K1GE registers by themselves;
 *     RGB colours are converted to grey levels (see NGP_SHADE in ngpc_hw.h).
 * Build: `make NGP_MONO=1`, or `SET Mono=1` in build.bat. */
#ifndef NGP_MONO
#define NGP_MONO                0
#endif

/* 1 = strip assert/log/debug helpers (release profile). */
#ifndef NGP_PROFILE_RELEASE
#define NGP_PROFILE_RELEASE     0
#endif

#endif /* NGPC_CONFIG_H */
