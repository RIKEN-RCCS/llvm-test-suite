! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S5, S12, S14, S42]

module m
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  interface
    subroutine c_establish_array() bind(c)
    end subroutine
  end interface
contains
  subroutine f_show(a) bind(c)
    real(c_double), intent(in) :: a(:,:)
    print '(a,2(1x,i0))', 'shape', shape(a)
    print '(a,6(1x,f3.1))', 'values', a
    flush(output_unit)
  end subroutine
end module

program main
  use m
  implicit none
  call c_establish_array()
end program

