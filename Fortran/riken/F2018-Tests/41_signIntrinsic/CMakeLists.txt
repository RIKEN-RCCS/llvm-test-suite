# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_tests(
  41_signIntrinsic_001.f90
  41_signIntrinsic_002.f90
  41_signIntrinsic_003.f90
  41_signIntrinsic_004.f90
  41_signIntrinsic_005.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
