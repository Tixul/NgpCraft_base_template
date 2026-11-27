/* ngpc_system.h - NgpCraft system library (replaces SNK's system.lib + SYSTEM.INC).
 * These routines take their parameters in REGISTER BANK 3 (see SysLib.txt) and are
 * meant to be called from assembly. Vector numbers for SYSTEM_CALL (RW3): */
#ifndef _NGPCRAFT_NGPC_SYSTEM_H
#define _NGPCRAFT_NGPC_SYSTEM_H
#define VECT_SHUTDOWN      0
#define VECT_CLOCKGEARSET  1
#define VECT_RTCGET        2
#define VECT_INTLVSET      4
#define VECT_SYSFONTSET    5
#define VECT_FLASHWRITE    6
#define VECT_FLASHALLERS   7
#define VECT_FLASHERS      8
#define VECT_ALARMSET      9
#define VECT_ALARMDOWNSET  11
#define VECT_FLASHPROTECT  13
#define VECT_GEMODESET     14
#define SYS_SUCCESS        0
#define _INT_CLR_BIT       0x80   /* INT_LV_SET: also clear the pending request */
/* Assembly entry points: SYSTEM_CALL, SYS_PATCH, WRITE_FLASH_RAM, CLR_FLASH_RAM,
 * INT_LV_SET, INT_LV_CLR, FLASH_M_READ, WAVE_OUT. */
#endif