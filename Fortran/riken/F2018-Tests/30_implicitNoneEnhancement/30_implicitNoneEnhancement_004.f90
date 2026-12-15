! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.2 [S5]

program implicitNoneEnhancement_004
  implicit none ()
  integer :: n
  n = 3 + command_argument_count()
  write(*,'(A,L1)') 'empty_list_ok=', n == 3
end program implicitNoneEnhancement_004

