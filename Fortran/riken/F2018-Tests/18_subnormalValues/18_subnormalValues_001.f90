! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 4.1 [S1, S2]

program subnormalValues_001
  use, intrinsic :: ieee_arithmetic
  use, intrinsic :: ieee_features, only: ieee_subnormal
  implicit none

  write(*,'(A,L1)') 'negative_subnormal_eq_denormal=', &
       ieee_negative_subnormal == ieee_negative_denormal
  write(*,'(A,L1)') 'positive_subnormal_eq_denormal=', &
       ieee_positive_subnormal == ieee_positive_denormal
  write(*,'(A,L1)') 'ieee_subnormal_referenced=', .true.
end program subnormalValues_001
