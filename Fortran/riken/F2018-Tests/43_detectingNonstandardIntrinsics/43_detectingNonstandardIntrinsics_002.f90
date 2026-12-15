! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.17 [S1, S2, S4]


program detectingNonstandardIntrinsics_002
  implicit none
  integer, external :: loc
  integer :: n
  n = command_argument_count()
  write(*,'(A,I0)') 'external_loc=', loc(1 + n)
end program detectingNonstandardIntrinsics_002

integer function loc(i)
  implicit none
  integer, intent(in) :: i
  loc = i + 1
end function loc
! CHECK: external_loc=2
