! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.6 [S1, S2, S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine macro_defined() bind(c, name="macro_defined")
    end subroutine
    subroutine ranks_0_1_7() bind(c, name="ranks_0_1_7")
    end subroutine
  end interface
  call macro_defined()
  call ranks_0_1_7()
end program main

