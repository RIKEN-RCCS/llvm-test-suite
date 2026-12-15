! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.28 [S3]

program dimArgumentRestriction_e002
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer :: a(2, 3)
  logical :: m(2, 3)
  integer, allocatable :: ad
  integer, allocatable :: c(:)
  integer :: d

  a = reshape([1, 2, 3, 4, 5, 6], [2, 3]) + command_argument_count()
  m = mod(a, 2) == 0
  d = 1 + command_argument_count()
  write(*,'(A,*(I0,:,1X))') 'count_dim_variable=', count(m, d)
  flush(output_unit)
  c = count(m, ad)
  write(*,'(A,L1)') 'count_dim_unallocated_not_detected=', size(c) >= 0
  flush(output_unit)
end program dimArgumentRestriction_e002

! CHECK: count_dim_variable=1 1 1
! ST: status={{[1-9][0-9]*}}
