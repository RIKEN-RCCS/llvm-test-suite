! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.5 [S1]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine version_member(a) bind(c, name="version_member")
      import :: c_double
      real(c_double) :: a(:)
    end subroutine
  end interface
  real(c_double) :: arr(3)
  arr = 0
  call version_member(arr)
end program main

