! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.5 [S1, S2]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine constants() bind(c, name="constants")
    end subroutine
  end interface
  call constants()
end program main

