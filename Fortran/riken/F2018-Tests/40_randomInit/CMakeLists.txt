# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   40_randomInit_003.f90: RANDOM_INIT(REPEATABLE=.false.) gives the same seed on consecutive calls
#   40_randomInit_004.f90: RANDOM_INIT(REPEATABLE=.false.) gives the same seed on consecutive calls

riken_f2018_fortran_tests(
  40_randomInit_001.f90
  40_randomInit_002.f90
  40_randomInit_005.f90
  40_randomInit_006.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
