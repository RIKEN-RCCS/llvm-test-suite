! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.8 [S1, S5, S6]

program stopErrorStopEnhancements_t004
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer :: n0
  n0 = command_argument_count()
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  error stop 'failed_' // repeat('y', 1 + n0)
  write(*,'(A)') 'after_stop=T'
end program stopErrorStopEnhancements_t004

