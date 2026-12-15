! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S4, S7, S9], 2.3, 2.4

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine stride3(a) bind(c, name="stride3")
      import :: c_double
      real(c_double) :: a(:,:,:)
    end subroutine
  end interface
  real(c_double) :: arr(2,3,4)
  arr = 0
  call stride3(arr)
end program main

