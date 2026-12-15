! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.2 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine check_attr(a, expect) bind(c, name="check_attr")
      import :: c_int
      integer(c_int), allocatable :: a(:)
      integer(c_int) :: expect
    end subroutine
  end interface
  integer(c_int), allocatable :: x(:)
  integer(c_int) :: expect_allocatable = 1
  allocate(x(2))
  x = 0
  call check_attr(x, expect_allocatable)
end program main

