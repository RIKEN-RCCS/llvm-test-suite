# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   08_procInterop_008.f90: CFI_type_struct is used for a non-interoperable derived type

riken_f2018_fortran_c_test(08_procInterop_001 SOURCES 08_procInterop_001.f90 08_procInterop_001.c)
riken_f2018_fortran_c_test(08_procInterop_002 SOURCES 08_procInterop_002.f90 08_procInterop_002.c)
riken_f2018_fortran_c_test(08_procInterop_003 SOURCES 08_procInterop_003.f90 08_procInterop_003.c)
riken_f2018_fortran_c_test(08_procInterop_004 SOURCES 08_procInterop_004.f90 08_procInterop_004.c)
riken_f2018_fortran_c_test(08_procInterop_005 SOURCES 08_procInterop_005.f90 08_procInterop_005.c)
riken_f2018_fortran_c_test(08_procInterop_006 SOURCES 08_procInterop_006.f90 08_procInterop_006.c)
riken_f2018_fortran_c_test(08_procInterop_007 SOURCES 08_procInterop_007.f90 08_procInterop_007.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
