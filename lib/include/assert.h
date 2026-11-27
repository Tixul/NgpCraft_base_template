/* assert.h - NgpCraft C library. A failed assertion stops the program (interrupts
 * off, endless loop) after calling __assert, which a project may define itself to
 * show the message. */
#undef assert
#ifdef NDEBUG
#define assert(e) ((void)0)
#else
void __assert(const char *expr, const char *file, int line);
#define assert(e) ((e) ? (void)0 : __assert(#e, __FILE__, __LINE__))
#endif