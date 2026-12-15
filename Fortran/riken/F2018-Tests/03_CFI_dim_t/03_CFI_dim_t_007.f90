! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double), pointer :: a(:,:)
    end subroutine
  end interface
  real(c_double), target :: t(10,10)
  real(c_double), pointer :: p(:,:)
  t = 0
  p(-3:, 50:) => t(1:5, 1:3)
  call dims(p)
end program main

