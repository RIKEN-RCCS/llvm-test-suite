! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.4 [S4]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dump2(a, b) bind(c, name="dump2")
      import :: c_int8_t, c_int64_t
      integer(c_int8_t)  :: a(:)
      integer(c_int64_t) :: b(:)
    end subroutine
  end interface
  integer(c_int8_t)  :: b8(2)
  integer(c_int64_t) :: w64(2)
  b8 = 0
  w64 = 0
  call dump2(b8, w64)
end program main

