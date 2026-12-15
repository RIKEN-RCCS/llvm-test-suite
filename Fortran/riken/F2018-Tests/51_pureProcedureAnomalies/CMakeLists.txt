# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

# Not built (see ../README.md):
#   51_pureProcedureAnomalies_005.f90: C_F_PROCPOINTER is treated as impure in a pure procedure

riken_f2018_fortran_tests(
  51_pureProcedureAnomalies_001.f90
  51_pureProcedureAnomalies_002.f90
  51_pureProcedureAnomalies_003.f90
  51_pureProcedureAnomalies_004.f90
  51_pureProcedureAnomalies_t001.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
