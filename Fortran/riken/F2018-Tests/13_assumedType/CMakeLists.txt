# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_tests(
  13_assumedType_004.f90
  13_assumedType_005.f90
  13_assumedType_007.f90
  13_assumedType_008.f90
)
riken_f2018_fortran_c_test(13_assumedType_001 SOURCES 13_assumedType_001.f90 13_assumedType_001.c)
riken_f2018_fortran_c_test(13_assumedType_002 SOURCES 13_assumedType_002.f90 13_assumedType_002.c)
riken_f2018_fortran_c_test(13_assumedType_003 SOURCES 13_assumedType_003.f90 13_assumedType_003.c)
riken_f2018_fortran_c_test(13_assumedType_006 SOURCES 13_assumedType_006.f90 13_assumedType_006.c)
riken_f2018_fortran_c_test(13_assumedType_009 SOURCES 13_assumedType_009.f90 13_assumedType_009.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
