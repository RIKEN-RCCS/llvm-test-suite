! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.17 [S1, S2]


program detectingNonstandardIntrinsics_001
  use, intrinsic :: iso_fortran_env, only: int32
  implicit none
  integer :: n, k
  n = command_argument_count()
  call random_seed(size=k)
  write(*,'(A,I0)') 'abs=', abs(-5 - n)
  write(*,'(A,L1)') 'seed_size_positive=', k > 0
  write(*,'(A,I0)') 'int32_bits=', bit_size(int(n, int32))
end program detectingNonstandardIntrinsics_001
! CHECK: abs=5
! CHECK-NEXT: seed_size_positive=T
! CHECK-NEXT: int32_bits=32
