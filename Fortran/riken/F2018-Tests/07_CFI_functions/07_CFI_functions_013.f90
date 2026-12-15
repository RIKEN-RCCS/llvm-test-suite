! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S39]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_contiguous() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  call c_contiguous()
end program

