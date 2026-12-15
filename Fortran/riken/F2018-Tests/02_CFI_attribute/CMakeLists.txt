# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_c_test(02_CFI_attribute_001 SOURCES 02_CFI_attribute_001.f90 02_CFI_attribute_check_attr.c)
riken_f2018_fortran_c_test(02_CFI_attribute_002 SOURCES 02_CFI_attribute_002.f90 02_CFI_attribute_check_attr.c)
riken_f2018_fortran_c_test(02_CFI_attribute_003 SOURCES 02_CFI_attribute_003.f90 02_CFI_attribute_check_attr.c)
riken_f2018_fortran_c_test(02_CFI_attribute_004 SOURCES 02_CFI_attribute_004.f90 02_CFI_attribute_report_macros.c)
riken_f2018_fortran_c_test(02_CFI_attribute_005 SOURCES 02_CFI_attribute_005.f90 02_CFI_attribute_report_type.c)
riken_f2018_fortran_c_test(02_CFI_attribute_006 SOURCES 02_CFI_attribute_006.f90 02_CFI_attribute_check_attr.c)
riken_f2018_fortran_c_test(02_CFI_attribute_007 SOURCES 02_CFI_attribute_007.f90 02_CFI_attribute_check_attr.c)
riken_f2018_fortran_c_test(02_CFI_attribute_008 SOURCES 02_CFI_attribute_008.f90 02_CFI_attribute_check_attr.c)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
