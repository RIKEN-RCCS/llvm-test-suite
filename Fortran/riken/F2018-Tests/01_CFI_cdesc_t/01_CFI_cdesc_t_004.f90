! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S1, S2, S3, S4, S5, S6, S7, S8, S9]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine inspect_d2(a) bind(c, name="inspect_d2")
      import :: c_double
      real(c_double), pointer :: a(:,:)
    end subroutine
  end interface
  real(c_double), pointer :: p(:,:)
  allocate(p(-1:1, 0:2))
  p = 0
  call inspect_d2(p)
end program main

