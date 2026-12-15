! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S5, S6], 2.5 [S1, S3], 2.6 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine establish_version_rank() bind(c, name="establish_version_rank")
    end subroutine
  end interface
  call establish_version_rank()
end program main

