# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_tests(
  38_outOfRange_001.f90
  38_outOfRange_002.f90
  38_outOfRange_003.f90
  38_outOfRange_004.f90
  38_outOfRange_005.f90
  38_outOfRange_006.f90
  38_outOfRange_007.f90
  38_outOfRange_008.f90
  38_outOfRange_009.f90
  38_outOfRange_010.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
