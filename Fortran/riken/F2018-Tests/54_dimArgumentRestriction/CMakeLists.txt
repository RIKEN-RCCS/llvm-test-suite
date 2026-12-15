# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   54_dimArgumentRestriction_e001.f90: the test accepts any non-zero exit status (flang ends with SIGSEGV for the disassociated DIM pointer, which the standard allows), which a fixed reference_output cannot express
#   54_dimArgumentRestriction_e002.f90: the expected output would contain flang's run-time error message, which includes the absolute path of the source file and so depends on where the test-suite is checked out
#   54_dimArgumentRestriction_e003.f90: the expected output would contain flang's run-time error message, which includes the absolute path of the source file and so depends on where the test-suite is checked out

riken_f2018_fortran_tests(
  54_dimArgumentRestriction_001.f90
  54_dimArgumentRestriction_002.f90
  54_dimArgumentRestriction_003.f90
  54_dimArgumentRestriction_004.f90
  54_dimArgumentRestriction_005.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
