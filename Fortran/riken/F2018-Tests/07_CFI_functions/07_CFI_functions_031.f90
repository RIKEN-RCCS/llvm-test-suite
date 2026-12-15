! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S33]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_select_imag_rank2(z) bind(c)
      import :: c_double_complex
      complex(c_double_complex), intent(in) :: z(:,:)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  complex(c_double_complex) :: z(2, 3)
  integer :: i
  z = reshape([(cmplx(real(i, c_double), -real(i, c_double), c_double_complex), i = 1, 6)], [2, 3])
  call c_select_imag_rank2(z)
end program

