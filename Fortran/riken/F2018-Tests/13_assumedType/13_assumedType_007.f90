! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.13 [S2, S4]

module m
  implicit none
contains
  subroutine inspect(tag, x, y)
    character(*), intent(in) :: tag
    type(*), intent(in) :: x
    type(*), intent(in), optional :: y
    print '(2a,i0)', tag, ' rank=', rank(x)
    print '(2a,l1)', tag, ' present y=', present(y)
    print '(2a,i0)', tag, ' shape size=', size(shape(x))
  end subroutine
end module

program main
  use m
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  integer(c_int) :: i = 1_c_int
  call inspect('absent', i)
  call inspect('given', i, i)
end program

