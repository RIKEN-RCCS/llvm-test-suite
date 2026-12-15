! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.2 [S1, S2]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine report_macros() bind(c, name="report_macros")
    end subroutine
  end interface
  call report_macros()
end program main

