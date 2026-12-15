! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.9 [S1, S5]

program computingEnvironmentIntrinsics_002
  implicit none
  integer :: n, s
  character(4096) :: c
  character(64) :: em

  em = 'UNCHANGED'
  call get_command(c, n, s, em)
  write(*,'(A,I0)') 'status=', s
  write(*,'(A,L1)') 'errmsg_unchanged=', em == 'UNCHANGED'
end program computingEnvironmentIntrinsics_002

