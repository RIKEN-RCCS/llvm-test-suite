! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S1, S2, S3, S4, S5, S6, S7, S8, S9]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine inspect_z1(a) bind(c, name="inspect_z1")
      import :: c_double_complex
      complex(c_double_complex) :: a(:)
    end subroutine
    subroutine inspect_i2(a) bind(c, name="inspect_i2")
      import :: c_int16_t
      integer(c_int16_t) :: a(:)
    end subroutine
  end interface
  complex(c_double_complex), allocatable :: z(:)
  integer(c_int16_t), allocatable :: h(:)
  allocate(z(3), h(2))
  z = 0
  h = 0
  call inspect_z1(z)
  call inspect_i2(h)
end program main

