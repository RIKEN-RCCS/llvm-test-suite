! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S1]

program propertyInConstantExpression_007
  implicit none
  type :: pt(k)
    integer, kind :: k
    integer :: v
  end type pt
  type(pt(4)), parameter :: z = pt(4)(z%k * 10)
  write(*,'(A,I0)') 'kind_self_param=', z%v
end program propertyInConstantExpression_007

