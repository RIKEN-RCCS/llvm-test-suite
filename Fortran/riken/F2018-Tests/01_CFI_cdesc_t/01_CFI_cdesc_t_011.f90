! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S8], 2.2, 2.6 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine establish_attr() bind(c, name="establish_attr")
    end subroutine
  end interface
  call establish_attr()
end program main

