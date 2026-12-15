! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S1, S2, S3, S4, S5, S6, S8, S9]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine inspect_i0(a) bind(c, name="inspect_i0")
      import :: c_int
      integer(c_int), allocatable :: a
    end subroutine
  end interface
  integer(c_int), allocatable :: x
  call inspect_i0(x)
end program main

