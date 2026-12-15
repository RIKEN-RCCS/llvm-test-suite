! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.16 [S1]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_take(x) bind(c)
      import :: c_int
      integer(c_int), intent(in), optional :: x
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  integer(c_int) :: v = 7
  call c_take(v)
  call c_take()
end program

