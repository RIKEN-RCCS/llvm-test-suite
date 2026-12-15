! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S1]

program propertyInConstantExpression_006
  implicit none
  type :: pt(k)
    integer, kind :: k
    integer :: v
  end type pt
  type(pt(8)) :: y = pt(8)(y%k)
  write(*,'(A,I0)') 'kind_self_var=', y%v
end program propertyInConstantExpression_006

