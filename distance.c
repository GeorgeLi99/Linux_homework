#include "circle.h"

#include <math.h>
#include <stdio.h>

double distance(double x1, double y1, double x2, double y2) {
  const double dx = x2 - x1;
  const double dy = y2 - y1;
  const double dsquared = dx * dx + dy * dy;

  printf("distance: dx=%f dy=%f dsquared=%f\n", dx, dy, dsquared);

  return sqrt(dsquared);
}

