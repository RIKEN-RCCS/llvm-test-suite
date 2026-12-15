! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.4 [S1]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine macros_present() bind(c, name="macros_present")
    end subroutine
  end interface
  call macros_present()
end program main

