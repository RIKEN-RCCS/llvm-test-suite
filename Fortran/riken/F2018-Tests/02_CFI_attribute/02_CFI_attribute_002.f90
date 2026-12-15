! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.2 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine check_attr(a, expect) bind(c, name="check_attr")
      import :: c_int
      integer(c_int), pointer :: a(:)
      integer(c_int) :: expect
    end subroutine
  end interface
  integer(c_int), pointer :: p(:)
  integer(c_int) :: expect_pointer = 2
  allocate(p(2))
  p = 0
  call check_attr(p, expect_pointer)
end program main

