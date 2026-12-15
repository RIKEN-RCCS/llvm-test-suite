! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.22 [S1, S2]

program advancingInputSize_003
  implicit none
  integer :: u, n
  character(5) :: c

  open(newunit=u, status='scratch', form='formatted', action='readwrite')
  write(u,'(A)') 'abc'
  rewind(u)
  n = -1
  read(u,'(a5)',size=n) c
  write(*,'(A,I0)') 'size_padded=', n
  close(u)
end program advancingInputSize_003

