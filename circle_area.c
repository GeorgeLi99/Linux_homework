#include "circle.h"

#include <stdio.h>

double area_point(double x1, double y1, double x2, double y2) {
  const double radius = distance(x1, y1, x2, y2);
  printf("area_point: radius=%f\n", radius);
  return area(radius);
}

