# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   28_comparisons_005.f90: relational operators with a NaN operand do not signal IEEE_INVALID

riken_f2018_fortran_tests(
  28_comparisons_001.f90
  28_comparisons_002.f90
  28_comparisons_003.f90
  28_comparisons_004.f90
  28_comparisons_006.f90
  28_comparisons_007.f90
  28_comparisons_008.f90
  28_comparisons_009.f90
  28_comparisons_010.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
