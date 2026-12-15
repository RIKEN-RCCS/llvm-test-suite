! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S1, S2, S3, S4, S5, S6, S8, S9]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine inspect_c0(a) bind(c, name="inspect_c0")
      import :: c_char
      character(len=*, kind=c_char) :: a
    end subroutine
  end interface
  character(len=5, kind=c_char), allocatable :: s
  allocate(s)
  s = "12345"
  call inspect_c0(s)
end program main

