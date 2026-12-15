# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   24_integerConversion_002.f90: with optimization (-O3) the result does not follow the rounding mode; the original CHECK lines pass without optimization
#   24_integerConversion_005.f90: with optimization (-O3) the result does not follow the rounding mode; the original CHECK lines pass without optimization

riken_f2018_fortran_tests(
  24_integerConversion_001.f90
  24_integerConversion_003.f90
  24_integerConversion_004.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
