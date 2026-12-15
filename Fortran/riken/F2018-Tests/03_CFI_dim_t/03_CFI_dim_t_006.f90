! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S3, S4, S5]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine dims(a) bind(c, name="dims")
      import :: c_double
      real(c_double), allocatable :: a(:,:)
    end subroutine
  end interface
  real(c_double), allocatable :: q(:,:)
  allocate(q(-2:0, 10:13))
  q = 0
  call dims(q)
end program main

