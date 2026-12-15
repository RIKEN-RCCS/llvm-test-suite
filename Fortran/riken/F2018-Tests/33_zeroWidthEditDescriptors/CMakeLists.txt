# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   33_zeroWidthEditDescriptors_001.f90: E0.d/D0.d/ES0.d/EN0.d output does not use the minimal number of exponent digits (interp. F18/033)
#   33_zeroWidthEditDescriptors_002.f90: E0.d output does not use the minimal number of exponent digits, and omits the exponent letter for |exp|>99 (interp. F18/033)

riken_f2018_fortran_tests(
  33_zeroWidthEditDescriptors_003.f90
  33_zeroWidthEditDescriptors_004.f90
  33_zeroWidthEditDescriptors_005.f90
  33_zeroWidthEditDescriptors_006.f90
  33_zeroWidthEditDescriptors_e001.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
