# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   21_roundedConversions_003.f90: IEEE_REAL gives a wrong result in round-to-nearest mode
#   21_roundedConversions_004.f90: with optimization (-O3) the result does not follow the rounding mode; the original CHECK lines pass without optimization
#   21_roundedConversions_005.f90: IEEE_REAL gives a wrong result in round-to-nearest mode

riken_f2018_fortran_tests(
  21_roundedConversions_001.f90
  21_roundedConversions_002.f90
  21_roundedConversions_006.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
