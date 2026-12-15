! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.22 [S3]

program advancingInputSize_006
  implicit none
  integer :: u, n, k, ios

  open(newunit=u, status='scratch', form='formatted', action='readwrite')
  write(u,'(A)') '  42'
  rewind(u)
  k = -1
  read(u,*,size=n,iostat=ios) k
  write(*,'(A,I0)') 'list_directed_iostat=', ios
  write(*,'(A,I0)') 'list_directed_value=', k
  close(u)
end program advancingInputSize_006

