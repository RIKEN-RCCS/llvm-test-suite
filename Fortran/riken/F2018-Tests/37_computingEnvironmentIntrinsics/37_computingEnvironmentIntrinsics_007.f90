! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.9 [S1, S5]

program computingEnvironmentIntrinsics_007
  implicit none
  integer :: s
  character(64) :: em

  em = 'UNCHANGED'
  call get_command(errmsg=em, status=s)
  write(*,'(A,I0)') 'status=', s
  write(*,'(A,L1)') 'errmsg_unchanged=', em == 'UNCHANGED'
end program computingEnvironmentIntrinsics_007

