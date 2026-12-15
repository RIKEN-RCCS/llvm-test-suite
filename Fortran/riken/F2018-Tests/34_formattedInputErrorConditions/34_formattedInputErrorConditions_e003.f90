! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.6 [S1]

program formattedInputErrorConditions_e003
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  character(len=10) :: line
  integer :: k

  line = '1a2'
  write(*,'(A,L1)') 'before_read=', .true.
  flush(output_unit)
  read(line, '(i3)') k
  write(*,'(A,L1)') 'i3_letter_no_iostat_not_detected=', .true.
  flush(output_unit)
end program formattedInputErrorConditions_e003

! CHECK: before_read=T
! ST: status={{[1-9][0-9]*}}
