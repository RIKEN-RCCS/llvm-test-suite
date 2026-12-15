! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4]

program main
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double) :: a(:)
    end subroutine
  end interface
  real(c_double), target :: t(9)
  real(c_double), pointer :: p(:)
  t = 0
  p(-5:) => t(1:9:2)
  write(*,'(a,i0)') 'actual_lbound=', lbound(p,1)
  flush(output_unit)
  call dims(p)
end program main

