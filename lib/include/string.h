/* string.h - NgpCraft C library. */
#ifndef _NGPCRAFT_STRING_H
#define _NGPCRAFT_STRING_H
#include <stddef.h>
void  *memcpy(void *dst, const void *src, size_t n);
void  *memmove(void *dst, const void *src, size_t n);
void  *memset(void *dst, int c, size_t n);
int    memcmp(const void *a, const void *b, size_t n);
void  *memchr(const void *s, int c, size_t n);
char  *strcpy(char *dst, const char *src);
/* strncpy, strncat, strnset, memicmp and strnicmp take a 32-bit count, as in the
 * original kit (the other counts are size_t, 16 bits). */
char  *strncpy(char *dst, const char *src, unsigned long n);
char  *strcat(char *dst, const char *src);
char  *strncat(char *dst, const char *src, unsigned long n);
int    strcmp(const char *a, const char *b);
int    strncmp(const char *a, const char *b, size_t n);
size_t strlen(const char *s);
char  *strchr(const char *s, int c);
char  *strrchr(const char *s, int c);
size_t strspn(const char *s, const char *accept);
size_t strcspn(const char *s, const char *reject);
char  *strpbrk(const char *s, const char *accept);
char  *strstr(const char *s, const char *sub);
char  *strtok(char *s, const char *delim);
/* non-ANSI extras of the original kit */
void  *memccpy(void *dst, const void *src, int c, size_t n);
int    memicmp(const void *a, const void *b, unsigned long n);
void   memswap(void *a, void *b, size_t n);
int    stricmp(const char *a, const char *b);
int    strnicmp(const char *a, const char *b, unsigned long n);
char  *strlwr(char *s);
char  *strupr(char *s);
char  *strset(char *s, int c);
char  *strnset(char *s, int c, unsigned long n);
char  *strrev(char *s);
#endif