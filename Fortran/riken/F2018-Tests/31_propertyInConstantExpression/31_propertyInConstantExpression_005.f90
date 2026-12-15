! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S3]

program propertyInConstantExpression_005
  implicit none
  integer :: w(4) = 0, nw = size(w)
  write(*,'(A,I0)') 'nw=', nw
end program propertyInConstantExpression_005

