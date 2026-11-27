/* stddef.h - NgpCraft C library (TLCS-900, large model). */
#ifndef _NGPCRAFT_STDDEF_H
#define _NGPCRAFT_STDDEF_H
#ifndef _SIZE_T_DEFINED
#define _SIZE_T_DEFINED
typedef unsigned int size_t;          /* `sizeof` is 16 bits */
#endif
typedef long ptrdiff_t;               /* pointer difference is 32 bits */
typedef unsigned short wchar_t;
#ifndef NULL
#define NULL ((void *)0)
#endif
#define offsetof(type, member) ((size_t)&((type *)0)->member)
#endif