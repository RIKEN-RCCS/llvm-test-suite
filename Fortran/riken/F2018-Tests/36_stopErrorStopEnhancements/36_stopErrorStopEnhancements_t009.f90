! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.8 [S3, S4, S6, S7]

program stopErrorStopEnhancements_t009
  use, intrinsic :: iso_fortran_env, only: output_unit
  use, intrinsic :: ieee_exceptions, only: ieee_overflow, ieee_support_flag, ieee_set_flag
  implicit none
  integer :: n0
  logical :: q
  n0 = command_argument_count()
  q = (n0 == 0)
  if (.not. ieee_support_flag(ieee_overflow)) then
    write(*,'(A)') 'before_stop=UNSUPPORTED'
    stop
  end if
  call ieee_set_flag(ieee_overflow, .true.)
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  error stop, quiet=q
  write(*,'(A)') 'after_stop=T'
end program stopErrorStopEnhancements_t009

