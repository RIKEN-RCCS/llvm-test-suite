# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(01_CFI_cdesc_t_001 SOURCES 01_CFI_cdesc_t_001.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_002 SOURCES 01_CFI_cdesc_t_002.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_003 SOURCES 01_CFI_cdesc_t_003.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_004 SOURCES 01_CFI_cdesc_t_004.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_005 SOURCES 01_CFI_cdesc_t_005.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_006 SOURCES 01_CFI_cdesc_t_006.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_007 SOURCES 01_CFI_cdesc_t_007.f90 01_CFI_cdesc_t.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_008 SOURCES 01_CFI_cdesc_t_008.f90 01_CFI_cdesc_t_interaction.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_009 SOURCES 01_CFI_cdesc_t_009.f90 01_CFI_cdesc_t_interaction.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_010 SOURCES 01_CFI_cdesc_t_010.f90 01_CFI_cdesc_t_interaction.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_011 SOURCES 01_CFI_cdesc_t_011.f90 01_CFI_cdesc_t_interaction.c)
riken_f2018_fortran_c_test(01_CFI_cdesc_t_012 SOURCES 01_CFI_cdesc_t_012.f90 01_CFI_cdesc_t_interaction.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
