# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(05_CFI_MAX_RANK_001 SOURCES 05_CFI_MAX_RANK_001.f90 05_CFI_MAX_RANK.c)
riken_f2018_fortran_c_test(05_CFI_MAX_RANK_002 SOURCES 05_CFI_MAX_RANK_002.f90 05_CFI_MAX_RANK.c)
riken_f2018_fortran_c_test(05_CFI_MAX_RANK_003 SOURCES 05_CFI_MAX_RANK_003.f90 05_CFI_MAX_RANK.c)
riken_f2018_fortran_c_test(05_CFI_MAX_RANK_004 SOURCES 05_CFI_MAX_RANK_004.f90 05_CFI_MAX_RANK.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
