# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   39_reduceIntrinsic_t001.f90: the expected output would contain flang's run-time error message, which includes the absolute path of the source file and so depends on where the test-suite is checked out

riken_f2018_fortran_tests(
  39_reduceIntrinsic_001.f90
  39_reduceIntrinsic_002.f90
  39_reduceIntrinsic_003.f90
  39_reduceIntrinsic_004.f90
  39_reduceIntrinsic_005.f90
  39_reduceIntrinsic_006.f90
  39_reduceIntrinsic_007.f90
  39_reduceIntrinsic_008.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
