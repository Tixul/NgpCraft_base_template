/* stdlib.h - NgpCraft C library. */
#ifndef _NGPCRAFT_STDLIB_H
#define _NGPCRAFT_STDLIB_H
#include <stddef.h>
typedef struct { int quot; int rem; } div_t;
typedef struct { long quot; long rem; } ldiv_t;
#define RAND_MAX     32767
#define EXIT_SUCCESS 0
#define EXIT_FAILURE 1
int           abs(int x);
long          labs(long x);
div_t         div(int num, int den);
ldiv_t        ldiv(long num, long den);
int           atoi(const char *s);
long          atol(const char *s);
long          strtol(const char *s, char **end, int base);
unsigned long strtoul(const char *s, char **end, int base);
double        atof(const char *s);
double        strtod(const char *s, char **end);
int           rand(void);
void          srand(unsigned int seed);
/* Sizes and counts below are 32 bits, as in the original kit (not size_t). */
void         *malloc(unsigned long n);
void         *calloc(unsigned long count, unsigned long n);
void         *realloc(void *p, unsigned long n);
void          free(void *p);
void          qsort(void *base, unsigned long count, unsigned long size,
                    int (*cmp)(const void *, const void *));
void         *bsearch(const void *key, const void *base, unsigned long count,
                      unsigned long size,
                      int (*cmp)(const void *, const void *));
/* non-ANSI extras of the original kit */
char         *itoa(int value, char *buf, int base);
char         *ltoa(long value, char *buf, int base);
char         *ultoa(unsigned long value, char *buf, int base);
void         *lfind(const void *key, const void *base, unsigned long *count,
                    unsigned long size,
                    int (*cmp)(const void *, const void *));
void         *lsearch(const void *key, void *base, unsigned long *count,
                      unsigned long size,
                      int (*cmp)(const void *, const void *));
#endif