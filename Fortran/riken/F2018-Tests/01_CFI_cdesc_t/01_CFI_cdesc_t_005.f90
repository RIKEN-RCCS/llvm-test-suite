! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S1, S2, S3, S4, S5, S6, S7, S8, S9]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine inspect_d1(a) bind(c, name="inspect_d1")
      import :: c_double
      real(c_double) :: a(:)
    end subroutine
  end interface
  real(c_double), allocatable :: arr(:)
  allocate(arr(9))
  arr = 0
  call inspect_d1(arr(1:9:2))
end program main

