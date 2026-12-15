! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.5 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine rank_member(a) bind(c, name="rank_member")
      import :: c_double
      real(c_double) :: a(..)
    end subroutine
  end interface
  real(c_double) :: a15(2,1,1,1,1,1,1,1,1,1,1,1,1,1,1)
  a15 = 0
  call rank_member(a15)
end program main

