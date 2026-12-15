# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   26_maxMinValues_003.f90: IEEE_MAX_NUM/IEEE_MIN_NUM do not return a NaN for a signaling NaN argument
#   26_maxMinValues_005.f90: IEEE_MAX_NUM_MAG/IEEE_MIN_NUM_MAG do not return a NaN for a signaling NaN argument

riken_f2018_fortran_tests(
  26_maxMinValues_001.f90
  26_maxMinValues_002.f90
  26_maxMinValues_004.f90
  26_maxMinValues_006.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
