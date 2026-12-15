! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5]

module m2
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double) :: a(..)
    end subroutine
  end interface
contains
  subroutine forward2(x)
    real(c_double) :: x(3,*)
    call dims(x)
  end subroutine
end module m2

program main
  use m2
  implicit none
  real(c_double) :: v(3,5)
  v = 0
  call forward2(v)
end program main

