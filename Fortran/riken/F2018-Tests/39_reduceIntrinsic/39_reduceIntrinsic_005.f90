! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.11 [S5, S6, S9]

program reduce_005
  implicit none
  integer :: v(4), n
  integer, allocatable :: e(:)

  n = command_argument_count()
  v = [1, 2, 3, 4] + n
  allocate(e(n))
  write(*,'(A,I0)') 'mask_scalar_true=', reduce(v, add, mask=.true.)
  write(*,'(A,I0)') 'mask_scalar_false=', reduce(v, add, mask=.false., identity=7)
  write(*,'(A,I0)') 'mask_all_false=', reduce(v, add, mask=[.false., .false., .false., .false.], identity=0)
  write(*,'(A,I0)') 'zero_size=', reduce(e, add, identity=-1)
  write(*,'(A,I0)') 'identity_not_used=', reduce([1, 2, 3] + n, add, mask=[.true., .false., .true.], identity=100)
contains
  pure integer function add(a, b)
    integer, intent(in) :: a, b
    add = a + b
  end function add
end program reduce_005
