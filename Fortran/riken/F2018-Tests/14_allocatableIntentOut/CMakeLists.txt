# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(14_allocatableIntentOut_001 SOURCES 14_allocatableIntentOut_001.f90 14_allocatableIntentOut_001.c)
riken_f2018_fortran_c_test(14_allocatableIntentOut_002 SOURCES 14_allocatableIntentOut_002.f90 14_allocatableIntentOut_002.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
