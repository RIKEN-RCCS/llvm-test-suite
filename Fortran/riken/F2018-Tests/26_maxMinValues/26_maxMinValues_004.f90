! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 4.9 [S6]

program maxMinValues_004
  use, intrinsic :: ieee_arithmetic
  implicit none
  real :: x, y

  x = 2.0 + command_argument_count()
  y = -2.0 - command_argument_count()

  write(*,'(A,F0.1)') 'max_num_mag(2,-2)=', ieee_max_num_mag(x, y)
  write(*,'(A,F0.1)') 'min_num_mag(2,-2)=', ieee_min_num_mag(x, y)
  write(*,'(A,L1)') 'max_num_mag_eq_max_num=', ieee_max_num_mag(x, y) == ieee_max_num(x, y)
  write(*,'(A,L1)') 'min_num_mag_eq_min_num=', ieee_min_num_mag(x, y) == ieee_min_num(x, y)
end program maxMinValues_004
