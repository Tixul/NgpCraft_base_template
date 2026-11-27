/* stdarg.h - NgpCraft C library. Arguments are pushed right to left; char/short are
 * promoted to int (2 bytes), float to double (8 bytes); every slot is 2-aligned. */
#ifndef _NGPCRAFT_STDARG_H
#define _NGPCRAFT_STDARG_H
typedef char *va_list;
#define va_start(ap, last) ((ap) = (char *)&(last) + ((sizeof(last) + 1) & ~1))
#define va_arg(ap, type)   ((ap) += sizeof(type), ((type *)(ap))[-1])
#define va_end(ap)         ((void)0)
#endif