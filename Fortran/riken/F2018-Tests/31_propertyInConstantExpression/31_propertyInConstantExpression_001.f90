! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.3 [S1]

program propertyInConstantExpression_001
  implicit none
  integer, parameter :: dp = selected_real_kind(15)
  integer :: nd = digits(nd)
  real(dp), parameter :: tol = sqrt(epsilon(tol))
  write(*,'(A,L1)') 'digits_self=', nd == digits(0)
  write(*,'(A,L1)') 'epsilon_self=', tol == sqrt(epsilon(1.0_dp))
end program propertyInConstantExpression_001

