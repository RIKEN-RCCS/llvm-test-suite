# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   20_roundingModes_001.f90: needs IEEE_AWAY rounding support (IEEE_SUPPORT_ROUNDING(IEEE_AWAY) is false)
#   20_roundingModes_003.f90: IEEE_GET_ROUNDING_MODE with RADIX=10 aborts at run time
#   20_roundingModes_004.f90: needs IEEE_AWAY rounding support (IEEE_SUPPORT_ROUNDING(IEEE_AWAY) is false)
#   20_roundingModes_005.f90: needs IEEE_AWAY rounding support (IEEE_SUPPORT_ROUNDING(IEEE_AWAY) is false)
#   20_roundingModes_006.f90: the ROUND argument of IEEE_INT is ignored
#   20_roundingModes_007.f90: the ROUND argument of IEEE_RINT is ignored
#   20_roundingModes_008.f90: needs IEEE_AWAY rounding support (IEEE_SUPPORT_ROUNDING(IEEE_AWAY) is false)

riken_f2018_fortran_tests(
  20_roundingModes_002.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
