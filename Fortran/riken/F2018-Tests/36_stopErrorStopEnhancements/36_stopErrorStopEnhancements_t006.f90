! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.8 [S3, S4, S6]

program stopErrorStopEnhancements_t006
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer :: n0
  logical :: q
  n0 = command_argument_count()
  q = (n0 == 0)
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  error stop 'quiet_failure', quiet=q
  write(*,'(A)') 'after_stop=T'
end program stopErrorStopEnhancements_t006

