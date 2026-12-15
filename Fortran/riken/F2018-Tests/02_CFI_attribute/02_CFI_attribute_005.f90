! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.2 [S4]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine report_type() bind(c, name="report_type")
    end subroutine
  end interface
  call report_type()
end program main

