# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(16_optionalArguments_001 SOURCES 16_optionalArguments_001.f90 16_optionalArguments_001.c)
riken_f2018_fortran_c_test(16_optionalArguments_002 SOURCES 16_optionalArguments_002.f90 16_optionalArguments_002.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
