# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(17_asyncComm_001 SOURCES 17_asyncComm_001.f90 17_asyncComm.c LIBS pthread)
riken_f2018_fortran_c_test(17_asyncComm_002 SOURCES 17_asyncComm_002.f90 17_asyncComm.c LIBS pthread)
riken_f2018_fortran_c_test(17_asyncComm_003 SOURCES 17_asyncComm_003.f90 17_asyncComm.c LIBS pthread)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
