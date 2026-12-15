! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.10 [S4, S11]

program outOfRange_008
  implicit none
  logical, parameter :: p = out_of_range(2 * real(huge(0)), 0)

  write(*,'(A,L1)') 'parameter_value=', p
end program outOfRange_008
