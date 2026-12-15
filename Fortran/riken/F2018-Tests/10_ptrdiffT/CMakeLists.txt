# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_tests(
  10_ptrdiffT_004.f90
)
riken_f2018_fortran_c_test(10_ptrdiffT_001 SOURCES 10_ptrdiffT_001.f90 10_ptrdiffT.c)
riken_f2018_fortran_c_test(10_ptrdiffT_002 SOURCES 10_ptrdiffT_002.f90 10_ptrdiffT.c)
riken_f2018_fortran_c_test(10_ptrdiffT_003 SOURCES 10_ptrdiffT_003.f90 10_ptrdiffT.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
