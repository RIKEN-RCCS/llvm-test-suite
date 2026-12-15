# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   15_contiguousAttribute_003.f90: a discontiguous C descriptor is not copied for a CONTIGUOUS dummy of a BIND(C) procedure

riken_f2018_fortran_tests(
  15_contiguousAttribute_001.f90
)
riken_f2018_fortran_c_test(15_contiguousAttribute_002 SOURCES 15_contiguousAttribute_002.f90 15_contiguousAttribute_002.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
