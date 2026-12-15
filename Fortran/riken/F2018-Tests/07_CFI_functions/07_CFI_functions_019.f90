! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S8, S12, S14]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_establish_more() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  call c_establish_more()
end program

