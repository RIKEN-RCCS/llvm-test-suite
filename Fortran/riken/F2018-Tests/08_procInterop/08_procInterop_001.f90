! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.8 [S1]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_show(s, id) bind(c)
      import :: c_char, c_int
      character(kind=c_char, len=*), intent(in) :: s
      integer(c_int), value :: id
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  character(kind=c_char, len=6) :: w = 'abcdef'
  call c_show(w, 0)
  call c_show(w(2:4), 1)
end program

