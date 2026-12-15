# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(09_lifetimes_001 SOURCES 09_lifetimes_001.f90 09_lifetimes_001.c)
riken_f2018_fortran_c_test(09_lifetimes_002 SOURCES 09_lifetimes_002.f90 09_lifetimes_002.c)
riken_f2018_fortran_c_test(09_lifetimes_003 SOURCES 09_lifetimes_003.f90 09_lifetimes_003.c)
riken_f2018_fortran_c_test(09_lifetimes_004 SOURCES 09_lifetimes_004.f90 09_lifetimes_004.c)
riken_f2018_fortran_c_test(09_lifetimes_005 SOURCES 09_lifetimes_005.f90 09_lifetimes_005.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
