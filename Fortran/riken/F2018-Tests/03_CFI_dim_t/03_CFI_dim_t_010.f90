! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 2.3 [S1, S3, S4]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double) :: a(:)
    end subroutine
  end interface
  real(c_double) :: arr(1:0)
  call dims(arr)
end program main

! CHECK: rank: 1{{$}}
! CHECK-NEXT: elem_len: 8{{$}}
! CHECK-NEXT: dim[0]: lower_bound=0 extent=0
