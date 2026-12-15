! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.13 [S3, S4, S5]

module m
  implicit none
contains
  subroutine inspect(tag, x, y)
    character(*), intent(in) :: tag
    type(*), intent(in) :: x(..)
    type(*), intent(in), optional :: y(..)
    print '(2a,i0)', tag, ' rank=', rank(x)
    print '(2a,l1)', tag, ' present y=', present(y)
    print '(2a,*(i0,:,","))', tag, ' lbound=', lbound(x)
    print '(2a,*(i0,:,","))', tag, ' ubound=', ubound(x)
    print '(2a,*(i0,:,","))', tag, ' shape=', shape(x)
    print '(2a,i0)', tag, ' size=', size(x)
    print '(2a,l1)', tag, ' is_contiguous=', is_contiguous(x)
  end subroutine
end module

program main
  use m
  use, intrinsic :: iso_c_binding, only: c_int
  implicit none
  integer(c_int) :: w(2,3) = 0_c_int
  call inspect('contig', w)
  call inspect('strided', w(:,1:3:2), w(:,1))
end program

