# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   04_CFI_type_004.f90: wrong CFI type code for TYPE(C_PTR) in a C descriptor

riken_f2018_fortran_c_test(04_CFI_type_001 SOURCES 04_CFI_type_001.f90 04_CFI_type.c)
riken_f2018_fortran_c_test(04_CFI_type_002 SOURCES 04_CFI_type_002.f90 04_CFI_type.c)
riken_f2018_fortran_c_test(04_CFI_type_003 SOURCES 04_CFI_type_003.f90 04_CFI_type.c)
riken_f2018_fortran_c_test(04_CFI_type_005 SOURCES 04_CFI_type_005.f90 04_CFI_type_005.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
