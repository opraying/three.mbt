/* Monotonic millisecond clock for the native-target
   `performance.now()` shim (see utils.mbt). */
#include <time.h>

double mbt_three_perf_now_ms(void) {
  struct timespec ts;
  clock_gettime(CLOCK_MONOTONIC, &ts);
  return (double)ts.tv_sec * 1000.0 + (double)ts.tv_nsec / 1000000.0;
}
