! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S1]

program propertyInConstantExpression_002
  implicit none
  integer :: j
  integer :: sq(6) = [(j*j, j = 1, size(sq))]
  write(*,'(A,6(1X,I0))') 'sq=', sq
end program propertyInConstantExpression_002

