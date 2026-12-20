#pragma once

#include <pthread.h>

__BEGIN_DECLS
int _pthread_setspecific_static(pthread_key_t key, void * _Nullable value);
__END_DECLS
