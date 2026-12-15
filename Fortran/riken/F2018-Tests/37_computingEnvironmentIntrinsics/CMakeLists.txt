# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   37_computingEnvironmentIntrinsics_001.f90: ERRMSG is modified when STATUS is -1 (truncation)
#   37_computingEnvironmentIntrinsics_003.f90: ERRMSG is modified when STATUS is -1 (truncation)
#   37_computingEnvironmentIntrinsics_006.f90: ERRMSG is modified when STATUS is -1 (truncation)

riken_f2018_fortran_tests(
  37_computingEnvironmentIntrinsics_002.f90
  37_computingEnvironmentIntrinsics_004.f90
  37_computingEnvironmentIntrinsics_005.f90
  37_computingEnvironmentIntrinsics_007.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
