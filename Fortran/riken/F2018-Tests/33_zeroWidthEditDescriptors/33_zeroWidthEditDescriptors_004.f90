! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.5 [S3]

program zeroWidthEditDescriptors_004
  implicit none
  character(len=40) :: line
  integer :: i, j, n
  logical :: t, f
  character(len=3) :: c

  n = command_argument_count()
  i = 42 + n
  j = -7 - n
  t = n == 0
  f = n /= 0
  c = 'abc'
  write(line,'(ss,g0.3)') i
  write(*,'(A,A,A)') 'g0.3_int=[', trim(line), ']'
  write(line,'(ss,g0.3)') j
  write(*,'(A,A,A)') 'g0.3_int_neg=[', trim(line), ']'
  write(line,'(ss,g0.3)') t
  write(*,'(A,A,A)') 'g0.3_true=[', trim(line), ']'
  write(line,'(ss,g0.3)') f
  write(*,'(A,A,A)') 'g0.3_false=[', trim(line), ']'
  write(line,'(ss,g0.3)') c
  write(*,'(A,A,A)') 'g0.3_char=[', trim(line), ']'
end program zeroWidthEditDescriptors_004

