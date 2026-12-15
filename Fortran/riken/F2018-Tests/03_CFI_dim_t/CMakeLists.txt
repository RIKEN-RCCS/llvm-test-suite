# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   03_CFI_dim_t_010.f90: the C descriptor of a zero-size array has lower bound 1 instead of 0

riken_f2018_fortran_c_test(03_CFI_dim_t_001 SOURCES 03_CFI_dim_t_001.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_002 SOURCES 03_CFI_dim_t_002.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_003 SOURCES 03_CFI_dim_t_003.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_004 SOURCES 03_CFI_dim_t_004.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_005 SOURCES 03_CFI_dim_t_005.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_006 SOURCES 03_CFI_dim_t_006.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_007 SOURCES 03_CFI_dim_t_007.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_008 SOURCES 03_CFI_dim_t_008.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_009 SOURCES 03_CFI_dim_t_009.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_011 SOURCES 03_CFI_dim_t_011.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_012 SOURCES 03_CFI_dim_t_012.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_013 SOURCES 03_CFI_dim_t_013.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_014 SOURCES 03_CFI_dim_t_014.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_015 SOURCES 03_CFI_dim_t_015.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_016 SOURCES 03_CFI_dim_t_016.f90 03_CFI_dim_t.c)
riken_f2018_fortran_c_test(03_CFI_dim_t_017 SOURCES 03_CFI_dim_t_017.f90 03_CFI_dim_t.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
