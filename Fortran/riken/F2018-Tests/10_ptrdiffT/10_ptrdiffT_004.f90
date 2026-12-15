! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.10 [S1, S2]

program ptrdiffT_004
  use, intrinsic :: iso_c_binding, only: c_ptrdiff_t
  implicit none

  write(*,'(A,L1)') 'c_ptrdiff_t>=0=', c_ptrdiff_t >= 0
end program ptrdiffT_004
