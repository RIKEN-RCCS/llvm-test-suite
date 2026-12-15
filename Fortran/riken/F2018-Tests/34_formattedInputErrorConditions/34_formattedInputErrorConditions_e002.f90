! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.6 [S2, S4]

program formattedInputErrorConditions_e002
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  character(len=10) :: line
  character(len=80) :: msg
  integer :: ios, k

  line = '12'
  k = -1
  read(line, *, iostat=ios) k
  write(*,'(A,I0,A,I0)') 'control_list iostat=', ios, ' k=', k
  flush(output_unit)
  line = '1a2'
  msg = 'unchanged'
  read(line, *, iostat=ios, iomsg=msg) k
  write(*,'(A,L1)') 'list_letter_detected=', ios > 0 .and. msg /= 'unchanged'
  flush(output_unit)
end program formattedInputErrorConditions_e002

