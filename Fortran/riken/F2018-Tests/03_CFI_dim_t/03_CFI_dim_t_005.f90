! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double) :: a(..)
    end subroutine
  end interface
contains
  subroutine forward(x)
    real(c_double) :: x(*)
    call dims(x)
  end subroutine
end module m

program main
  use m
  implicit none
  real(c_double) :: v(7)
  v = 0
  call forward(v)
end program main

