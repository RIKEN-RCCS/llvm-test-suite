! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.1 [S2, S6, S7], 2.3, 2.5 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine rank15(a) bind(c, name="rank15")
      import :: c_double
      real(c_double) :: a(:,:,:,:,:,:,:,:,:,:,:,:,:,:,:)
    end subroutine
  end interface
  real(c_double) :: a15(2,1,1,1,1,1,1,1,1,1,1,1,1,1,3)
  a15 = 0
  call rank15(a15)
end program main

