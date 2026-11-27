# lib/ — NgpCraft free library

`ngpcraft.lib` replaces the two proprietary libraries of the original kit, `system.lib` (SNK)
and `c900ml.lib` (Toshiba): BIOS helpers (`SYSTEM_CALL`, `WRITE_FLASH_RAM`, `CLR_FLASH_RAM`...),
32-bit multiply/divide, `float`/`double`/`long double`, and the C library (`string.h`,
`ctype.h`, `stdlib.h`, `stdio.h` with `sprintf`/`sscanf`, `math.h`). Headers are in `include/`.

Written from scratch, MIT licensed. Sources, tests and notes:
https://github.com/Tixul/NgpCraft_Toolchain (`toolchain/lib`).

The linker only pulls the routines your code calls and does not define itself, so a project
that uses none of them gets exactly the same ROM.

## Choosing the library

The makefile variable `NGPC_LIB` (also read from the environment) selects what is linked last:

| `NGPC_LIB` | Linked |
|---|---|
| `ngpcraft` (default) | `lib/ngpcraft.lib`, and `lib/include/` is added after the project's include folders |
| `official` | the kit's `c900ml.lib` from `$(THOME)/LIB`, and `system.lib` (`SYSTEM_LIB`, or `system.lib` at the project root) |
| `none` | nothing |

- `build.bat`: change the line `SET NGPC_LIB=ngpcraft`.
- `make`: `make NGPC_LIB=official`.
- A `SYSTEM_LIB` given explicitly is always linked, before the chosen library.
