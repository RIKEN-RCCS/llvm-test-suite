# Fortran Test (F2018)

## Overview
This directory contains RIKEN's Fortran conformance tests for the new
features of Fortran 2018 (except coarrays). They are wired into the
test-suite's CMake + lit build in the same way as `../F2008-Tests` (see
`../README.md`): each enabled test is compiled at build time with
`CMAKE_Fortran_COMPILER`, run at test time, and its combined stdout/stderr
(plus the exit status, as `exit N`) is compared against a
`.reference_output` file.

## Origin
This test set is derived from
[RIKEN-RCCS/Fortran_tests](https://github.com/RIKEN-RCCS/Fortran_tests)
(`F2018-Tests/`), a standalone lit/FileCheck-based suite for flang,
gfortran and nvfortran. As with `../F2008-Tests`, it is not a mirror of that
repository; the two are maintained separately.

- Based on tag `FORT-2026-f2018_tag_20261206` (commit
  `39ea833beb1ce5a4fe3dc932edadd0ac1d6b3f29`) of RIKEN-RCCS/Fortran_tests.
- The test directories were first copied unchanged (the original
  `lit.cfg.py`, `run_tests.sh`, `isolate_moddir.sh` and `README.md` were not
  copied), and then adapted in a separate commit.

`_cNNN` sources are kept identical to the original files. The enabled
sources have their `! RUN:` lines and FileCheck lines (`! CHECK:`, and the
`FLANG:`/`GFORT:`/`NVFORT:`/`OUT:`/`ST:`/`REC-ST:`/`REC-ERR:`/`ERR:`/`EXEC:`
prefixes) removed; the expected output lives in `.reference_output`. The
sources that are not built (see Status) have only their `! RUN:` lines
removed; their FileCheck lines are kept as the record of the expected
output.

## Directory Structure
```
F2018-Tests/
├── CMakeLists.txt              # helper functions; add_subdirectory() for every test dir
├── 07_CFI_functions/
│   ├── CMakeLists.txt          # the tests of this dir, and the ones not built (with reasons)
│   ├── lit.local.cfg           # traditional_output/single_source flags
│   ├── 07_CFI_functions_001.f90
│   ├── 07_CFI_functions_001.c  # C companion of a C-interoperability test
│   ├── 07_CFI_functions_001.reference_output
│   └── ...
└── ...
```

## Naming convention
- `_NNN`: a normal test that is expected to build and run successfully.
- `_tNNN`: a termination test (`STOP`/`ERROR STOP` with a stop code, quiet
  stops, etc.). Its `.reference_output` records the output and the exit
  status.
- `_eNNN`: a run-time negative test: the program contains an error that a
  processor may detect at run time (e.g. invalid formatted input).
- `_cNNN`: a negative test that is expected to fail to compile. These are
  not built, as in `../F2008-Tests` (see "Error-case (`_cNNN`) tests" in
  `../README.md`).

Many tests are C-interoperability tests (`ISO_Fortran_binding.h`, `BIND(C)`)
with a C companion source in the same directory; a companion may be shared by
several tests. They are built with `riken_f2018_fortran_c_test()` (defined
in `CMakeLists.txt` here), which is `llvm_singlesource()` for a test made of
several sources. The C sources are compiled with `CMAKE_C_COMPILER`, which
has to find `<ISO_Fortran_binding.h>` (clang of the same LLVM as flang
does).

## Status
Validated with the flang 23.1.7 release binaries, configured with
`cmake/caches/O3.cmake`, from a clean build directory and in 3 consecutive
runs:
- x86-64 Linux (Ubuntu 24.04): of the 358 `_NNN`/`_tNNN`/`_eNNN` sources,
  314 are built (302 `_NNN`, 10 `_tNNN`, 2 `_eNNN`), and all of them pass.
- AArch64 Linux (NVIDIA Grace): 309 are built (the 5 x86-only tests below
  are not), and all of them pass.

The 159 `_cNNN` sources are not built.

Every `.reference_output` was produced by running the CMake-built test
through `llvm-lit` (so that `NO_STOP_MESSAGE=1` from `Fortran/lit.local.cfg`
is in effect), and the `_NNN` ones were checked with FileCheck against the
original `CHECK` lines. The remaining 44 sources are not built, for the
reasons below; each directory's `CMakeLists.txt` lists them with the same
reasons.

### Built on x86 only (5)
`19_floatingPointModes_001`, `22_fusedMultiplyAdd_004`/`005`/`006` and
`55_argumentKindRelaxation_007` print whether halting on floating-point
exceptions is supported (`IEEE_SUPPORT_HALTING`), which is processor
dependent. Their `.reference_output` is that of x86-64, where it is
supported; on AArch64 it is not, so they are built only when `ARCH` is
`x86` (see their directories' `CMakeLists.txt`).

### flang does not pass the original test (31)
These tests fail with flang 23.1.7 against their original `CHECK` lines
(most of them also fail with the Flang-based nvfortran 26.11ng-beta).
- `03_CFI_dim_t_010`: the C descriptor of a zero-size array has lower bound
  1 instead of 0.
- `04_CFI_type_004`: wrong CFI type code for `TYPE(C_PTR)` in a C
  descriptor.
- `07_CFI_functions_020`: `CFI_establish` rejects `CFI_type_other`.
- `07_CFI_functions_029`: `CFI_setpointer` returns `CFI_INVALID_ELEM_LEN`
  for a deferred-length character pointer result instead of setting its
  `elem_len` (interpretation F18/024, in Fortran 2023 18.5.5.9).
- `08_procInterop_008`: `CFI_type_struct` is used for a non-interoperable
  derived type.
- `15_contiguousAttribute_003`: a discontiguous C descriptor is not copied
  for a `CONTIGUOUS` dummy of a `BIND(C)` procedure.
- `20_roundingModes_003`: `IEEE_GET_ROUNDING_MODE` with `RADIX=10` aborts
  at run time.
- `20_roundingModes_006` / `20_roundingModes_007`: the `ROUND` argument of
  `IEEE_INT` / `IEEE_RINT` is ignored.
- `21_roundedConversions_003`, `21_roundedConversions_005`: `IEEE_REAL`
  gives a wrong result in round-to-nearest mode.
- `21_roundedConversions_004`, `24_integerConversion_002`,
  `24_integerConversion_005`: with optimization (`-O3`) the result does not
  follow the rounding mode set by the program; the original `CHECK` lines
  pass without optimization.
- `26_maxMinValues_003` / `26_maxMinValues_005`: `IEEE_MAX_NUM`/
  `IEEE_MIN_NUM` (and the `_MAG` forms) do not return a NaN for a signaling
  NaN argument.
- `28_comparisons_005`: relational operators with a NaN operand do not
  signal `IEEE_INVALID`.
- `29_defaultAccessibilityEntitiesAccessedModule_001`/`002`/`003`: an
  access-spec on a module name (`PUBLIC/PRIVATE :: module-name`) is not
  supported.
- `33_zeroWidthEditDescriptors_001` / `002`: `E0.d` (and `D0.d`, `ES0.d`,
  `EN0.d`) output does not use the minimal number of exponent digits, and
  omits the exponent letter for exponents above 99 (interpretation F18/033,
  in Fortran 2023 Table 13.1).
- `37_computingEnvironmentIntrinsics_001`/`003`/`006`: `ERRMSG` is modified
  when `STATUS` is -1 (truncation).
- `40_randomInit_003` / `40_randomInit_004`: `RANDOM_INIT(REPEATABLE=.false.)`
  gives the same seed on consecutive calls.
- `45_doConcurrentLocality_007`: `BLOCK`-local variables are rejected in a
  `DO CONCURRENT` locality-spec.
- `51_pureProcedureAnomalies_005`: `C_F_PROCPOINTER` is treated as impure
  in a pure procedure.
- `34_formattedInputErrorConditions_e001`: an exponent letter without
  exponent digits is accepted on `E` input, and
  `52_recursiveByDefault_e001`: a recursive invocation of a
  `NON_RECURSIVE` procedure is not detected at run time. The standard does
  not require a processor to detect either of these.

### Processor-dependent features (6)
The tests require an optional feature and print `UNSUPPORTED` otherwise,
but their expected output is that of a processor that supports it.
- `20_roundingModes_001`/`004`/`005`/`008`: `IEEE_AWAY` rounding
  (`IEEE_SUPPORT_ROUNDING(IEEE_AWAY)` is false).
- `47_connectFileMultipleUnits_001`/`002`: connecting a file to more than
  one unit.

### Structural gaps (7)
- `34_formattedInputErrorConditions_e003`, `39_reduceIntrinsic_t001`,
  `54_dimArgumentRestriction_e002`, `54_dimArgumentRestriction_e003`: the
  output is flang's run-time error message, which contains the absolute path
  of the source file and so depends on where the test-suite is checked out.
- `54_dimArgumentRestriction_e001`: the original test accepts any non-zero
  exit status (flang ends with `SIGSEGV` for the disassociated `DIM`
  pointer, which the standard allows); a fixed `.reference_output` cannot
  express that.
- `43_detectingNonstandardIntrinsics_001`/`002`: they check the compiler's
  diagnostics for `-std=f2018 -pedantic`, not the program's output.

## Running the tests
As for the rest of `Fortran/`, e.g.:

```bash
cmake -G Ninja <path-to-test-suite> \
  -C <path-to-test-suite>/cmake/caches/O3.cmake \
  -DTEST_SUITE_SUBDIRS=Fortran \
  -DCMAKE_C_COMPILER=clang \
  -DCMAKE_Fortran_COMPILER=flang
ninja
llvm-lit Fortran/riken/F2018-Tests
```
