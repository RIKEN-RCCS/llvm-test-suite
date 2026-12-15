! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_int16_t
      integer(c_int16_t) :: a(:,:)
    end subroutine
  end interface
  integer(c_int16_t) :: arr(2,3)
  arr = 0
  call dims(arr)
end program main

