/* stdio.h - NgpCraft C library: formatted conversion to and from memory only (the
 * console has no files). */
#ifndef _NGPCRAFT_STDIO_H
#define _NGPCRAFT_STDIO_H
#include <stddef.h>
#include <stdarg.h>
#define EOF (-1)
int sprintf(char *buf, const char *fmt, ...);
int vsprintf(char *buf, const char *fmt, va_list ap);
int sscanf(const char *s, const char *fmt, ...);
#endif