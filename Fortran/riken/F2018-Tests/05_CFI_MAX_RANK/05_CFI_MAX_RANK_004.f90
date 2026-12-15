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
  real(c_double) :: s
  s = 0
  call rank_member(s)
end program main

