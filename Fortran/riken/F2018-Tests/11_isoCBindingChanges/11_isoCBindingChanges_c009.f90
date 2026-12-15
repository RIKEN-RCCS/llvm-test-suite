! Copyright © RIKEN, Japan. All rights reserved.

! RUN: %if flang %{ %flang %s -o %t > %t.log 2>&1 && %t | FileCheck --check-prefix=EXEC %s || FileCheck --check-prefix=FLANG --implicit-check-not=': error:' --input-file=%t.log %s %}
! RUN: %if gfortran %{ %gfortran %s -o %t > %t.log 2>&1 && %t | FileCheck --check-prefix=EXEC %s || FileCheck --check-prefix=GFORT --implicit-check-not='Error:' --input-file=%t.log %s %}
! RUN: %if nvfortran %{ %nvfortran %s -o %t > %t.log 2>&1 && %t | FileCheck --check-prefix=EXEC %s || FileCheck --check-prefix=NVFORT --implicit-check-not='NVFORTRAN-S-' --input-file=%t.log %s %}

! SPEC: N2161 2.11 [S7]

program isoCBindingChanges_c009
  use, intrinsic :: iso_c_binding
  implicit none
  type :: t
    integer :: i
  end type
  interface
    function malloc(n) bind(c, name='malloc')
      import :: c_ptr, c_size_t
      integer(c_size_t), value :: n
      type(c_ptr) :: malloc
    end function
    subroutine free(p) bind(c, name='free')
      import :: c_ptr
      type(c_ptr), value :: p
    end subroutine
  end interface
  class(t), pointer :: p
  type(t), pointer :: q
  type(c_ptr) :: cp
  cp = malloc(64_c_size_t)
! FLANG: .f90:[[@LINE+4]]:{{[0-9]+}}: error:
! GFORT: .f90:[[@LINE+3]]:{{[0-9]+}}:
! GFORT: Error:
! NVFORT: NVFORTRAN-S-{{.*}}.f90: [[@LINE+1]])
  call c_f_pointer(cp, p)
  call c_f_pointer(cp, q)
  p%i = 42 + command_argument_count()
  write(*,'(A,I0,A,I0)') 'c_f_pointer polymorphic i=', p%i, ' nonpolymorphic i=', q%i
  call free(cp)
end program isoCBindingChanges_c009

! EXEC: c_f_pointer polymorphic i=42 nonpolymorphic i=42
