# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(06_CFI_CDESC_T_001 SOURCES 06_CFI_CDESC_T_001.f90 06_CFI_CDESC_T.c)
riken_f2018_fortran_c_test(06_CFI_CDESC_T_002 SOURCES 06_CFI_CDESC_T_002.f90 06_CFI_CDESC_T.c)
riken_f2018_fortran_c_test(06_CFI_CDESC_T_003 SOURCES 06_CFI_CDESC_T_003.f90 06_CFI_CDESC_T.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
