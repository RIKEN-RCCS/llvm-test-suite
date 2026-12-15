! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S1]

program propertyInConstantExpression_003
  implicit none
  integer :: j
  integer :: idx(-2:3) = [(lbound(idx, 1) + j, j = 0, 5)]
  write(*,'(A,6(1X,I0))') 'idx=', idx
end program propertyInConstantExpression_003

