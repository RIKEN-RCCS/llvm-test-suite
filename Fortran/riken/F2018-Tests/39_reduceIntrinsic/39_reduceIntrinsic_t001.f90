! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.11 [S6]


program reduce_t001
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer, allocatable :: e(:)
  integer :: n, r

  n = command_argument_count()
  allocate(e(n))
  write(*,'(A)') 'before_reduce=T'
  flush(output_unit)
  r = reduce(e, add)
  write(*,'(A,I0)') 'after_reduce=', r
  flush(output_unit)
contains
  pure integer function add(a, b)
    integer, intent(in) :: a, b
    add = a + b
  end function add
end program reduce_t001
! CHECK: before_reduce=T
! ST: status={{[1-9][0-9]*}}
