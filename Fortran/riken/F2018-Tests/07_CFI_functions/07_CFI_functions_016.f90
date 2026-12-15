! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S6, S9, S27, S43, S44]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_errors() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  call c_errors()
end program

