! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S32, S35]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_select_substring() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  call c_select_substring()
end program

