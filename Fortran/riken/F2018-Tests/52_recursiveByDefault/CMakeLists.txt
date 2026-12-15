# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   52_recursiveByDefault_e001.f90: a recursive invocation of a NON_RECURSIVE procedure is not detected at run time (detection is not required by the standard)

riken_f2018_fortran_tests(
  52_recursiveByDefault_001.f90
  52_recursiveByDefault_002.f90
  52_recursiveByDefault_003.f90
  52_recursiveByDefault_004.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
