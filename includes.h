#include "config.h"

#ifndef HAVE_EXPLICIT_BZERO
#include <stddef.h>
void explicit_bzero(void *p, size_t n);
#endif
