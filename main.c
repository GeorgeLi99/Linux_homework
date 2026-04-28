#include "circle.h"

#include <stdio.h>
#include <stdlib.h>

static int parse_double(const char *s, double *out) {
  char *end = NULL;
  const double v = strtod(s, &end);
  if (s == end || end == NULL || *end != '\0') {
    return 0;
  }
  *out = v;
  return 1;
}

int main(int argc, char **argv) {
  if (argc != 5) {
    fprintf(stderr, "Usage: %s x1 y1 x2 y2\n", argv[0]);
    return 2;
  }

  double x1, y1, x2, y2;
  if (!parse_double(argv[1], &x1) || !parse_double(argv[2], &y1) ||
      !parse_double(argv[3], &x2) || !parse_double(argv[4], &y2)) {
    fprintf(stderr, "Invalid number. Usage: %s x1 y1 x2 y2\n", argv[0]);
    return 2;
  }

  const double a = area_point(x1, y1, x2, y2);
  printf("circle area = %.6f\n", a);
  return 0;
}

