# Auto-generated while integrating the riken F2018 test set into the
# CMake-driven test-suite build (see ../README.md). `_cNNN` sources are
# negative tests (expect a compile-time diagnostic) and are not built.

riken_f2018_fortran_tests(
  36_stopErrorStopEnhancements_t001.f90
  36_stopErrorStopEnhancements_t002.f90
  36_stopErrorStopEnhancements_t003.f90
  36_stopErrorStopEnhancements_t004.f90
  36_stopErrorStopEnhancements_t005.f90
  36_stopErrorStopEnhancements_t006.f90
  36_stopErrorStopEnhancements_t007.f90
  36_stopErrorStopEnhancements_t008.f90
  36_stopErrorStopEnhancements_t009.f90
)

file(COPY lit.local.cfg DESTINATION "${CMAKE_CURRENT_BINARY_DIR}")
