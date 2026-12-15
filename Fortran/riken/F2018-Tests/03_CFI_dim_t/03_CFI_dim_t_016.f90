! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5, S6]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double), target :: a(:,:)
    end subroutine
  end interface
  real(c_double), target :: arr(9,9)
  arr = 0
  call dims(arr(1:9:2, 1:9:3))
end program main

