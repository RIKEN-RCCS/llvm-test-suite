! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.8 [S3, S4, S6]

program stopErrorStopEnhancements_t005
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer :: n0
  logical :: q
  n0 = command_argument_count()
  q = (n0 == 0)
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  stop 5 + n0, quiet=q
  write(*,'(A)') 'after_stop=T'
end program stopErrorStopEnhancements_t005

