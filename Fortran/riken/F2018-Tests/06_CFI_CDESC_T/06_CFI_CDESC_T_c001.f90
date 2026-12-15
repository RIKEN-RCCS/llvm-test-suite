! Copyright © RIKEN, Japan. All rights reserved.

! RUN: %if flang %{ %cc %S/06_CFI_CDESC_T_c001.c -c -o %t.o > %t.log 2>&1 || true %}
! RUN: %if flang %{ %FileCheck --check-prefix=FLANG --implicit-check-not='undeclared function' --input-file=%t.log %s %}
! RUN: %if gfortran %{ %cc %S/06_CFI_CDESC_T_c001.c -c -o %t.o > %t.log 2>&1 || true %}
! RUN: %if gfortran %{ %FileCheck --check-prefix=GFORT --implicit-check-not='implicit declaration of function' --input-file=%t.log %s %}
! RUN: %if nvfortran %{ %cc %S/06_CFI_CDESC_T_c001.c -c -o %t.o 2>&1 | %FileCheck --check-prefix=NVFORT --implicit-check-not='declared implicitly' %s %}

! SPEC: N2161 2.6 [S5]

program main
end program main

! FLANG: 06_CFI_CDESC_T_c001.c:11:
! FLANG-SAME: {{(warning|error)}}: incompatible pointer types

! GFORT: 06_CFI_CDESC_T_c001.c:11:
! GFORT-SAME: {{(warning|error)}}: passing argument 1 of {{.*}} from incompatible pointer type

! NVFORT: 06_CFI_CDESC_T_c001.c", line 11:
! NVFORT-SAME: warning: argument of type {{.*}} is incompatible with parameter of type
