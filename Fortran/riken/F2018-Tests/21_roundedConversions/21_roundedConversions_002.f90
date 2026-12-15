! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 4.4 [S4]

program roundedConversions_002
  use, intrinsic :: ieee_arithmetic
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none
  real :: x
  integer :: n

  x = 3.5 + command_argument_count()
  n = 7 + command_argument_count()

  write(*,'(A,L1)') 'real_value_preserved=', ieee_real(x) == x
  write(*,'(A,L1)') 'integer_value_preserved=', ieee_real(n) == real(n)
  write(*,'(A,L1)') 'real_to_real64_preserved=', ieee_real(x, real64) == real(x, real64)
end program roundedConversions_002
