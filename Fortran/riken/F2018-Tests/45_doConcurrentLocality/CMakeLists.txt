# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   45_doConcurrentLocality_007.f90: BLOCK-local variables are rejected in a DO CONCURRENT locality-spec

riken_f2018_fortran_tests(
  45_doConcurrentLocality_001.f90
  45_doConcurrentLocality_002.f90
  45_doConcurrentLocality_003.f90
  45_doConcurrentLocality_004.f90
  45_doConcurrentLocality_005.f90
  45_doConcurrentLocality_006.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
