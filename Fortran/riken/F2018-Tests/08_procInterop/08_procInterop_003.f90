! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.8 [S2]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_show(p, id) bind(c)
      import :: c_int
      integer(c_int), pointer, intent(in) :: p(:)
      integer(c_int), value :: id
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  integer(c_int), target :: t(6) = [1, 2, 3, 4, 5, 6]
  integer(c_int), pointer :: p(:)
  p => null()
  call c_show(p, 0)
  p(-1:) => t(2:6:2)
  call c_show(p, 1)
end program

