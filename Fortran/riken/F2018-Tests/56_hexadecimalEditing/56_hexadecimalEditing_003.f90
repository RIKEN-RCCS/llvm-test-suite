! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.30 [S1, S2, S3]

program hexadecimalEditing_003
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  character(40) :: buf
  real(dp) :: x
  integer :: n

  n = command_argument_count()
  x = 2.5_dp + n
  write(buf,'(ss,ex0.0)') x
  write(*,'(A)') 'ex0.0_2.5=[' // trim(buf) // ']'
  x = 10.0_dp + n
  write(buf,'(ss,ex0.0)') x
  write(*,'(A)') 'ex0.0_10.0=[' // trim(buf) // ']'
end program hexadecimalEditing_003

