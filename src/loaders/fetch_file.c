/* Synchronous file read for the native-target fetch shim. */
#include <moonbit.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

int64_t mbt_three_file_size(const char *path) {
  FILE *f = fopen(path, "rb");
  if (!f) return -1;
  if (fseek(f, 0, SEEK_END) != 0) { fclose(f); return -1; }
  long n = ftell(f);
  fclose(f);
  return n < 0 ? -1 : (int64_t)n;
}

int32_t mbt_three_read_file(const char *path, moonbit_bytes_t buf, int32_t offset) {
  FILE *f = fopen(path, "rb");
  if (!f) return -1;
  int32_t total = Moonbit_array_length(buf);
  if (offset < 0 || offset > total) { fclose(f); return -1; }
  size_t cap = (size_t)(total - offset);
  size_t got = fread((uint8_t *)buf + offset, 1, cap, f);
  fclose(f);
  return (int32_t)got;
}
