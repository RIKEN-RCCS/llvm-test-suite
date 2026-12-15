# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   34_formattedInputErrorConditions_e001.f90: an exponent letter without exponent digits is accepted on E input (detection is not required by the standard)
#   34_formattedInputErrorConditions_e003.f90: the expected output would contain flang's run-time error message, which includes the absolute path of the source file and so depends on where the test-suite is checked out

riken_f2018_fortran_tests(
  34_formattedInputErrorConditions_001.f90
  34_formattedInputErrorConditions_e002.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
