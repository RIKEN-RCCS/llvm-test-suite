! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S3, S4, S8, S9], 2.2, 2.4

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine attr_type(a) bind(c, name="attr_type")
      import :: c_double
      real(c_double), allocatable :: a(:)
    end subroutine
  end interface
  real(c_double), allocatable :: x(:)
  allocate(x(4))
  x = 0
  call attr_type(x)
end program main

