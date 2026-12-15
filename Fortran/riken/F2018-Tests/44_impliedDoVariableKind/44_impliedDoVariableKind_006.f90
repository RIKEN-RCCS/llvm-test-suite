! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.18 [S1, S3]

program impliedDoVariableKind_006
  implicit none
  integer :: b(3,2), j
  data ((b(i,j), integer :: i = 1, 3), j = 1, 2) /6*1/

  write(*,'(A,I0)') 'nested_sum=', sum(b)
end program impliedDoVariableKind_006

