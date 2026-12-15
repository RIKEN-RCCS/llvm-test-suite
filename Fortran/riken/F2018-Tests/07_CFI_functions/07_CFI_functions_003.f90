! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S5, S16]

module m
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  interface
    subroutine c_establish_pointer() bind(c)
    end subroutine
  end interface
contains
  subroutine f_ptr(p) bind(c)
    integer(c_int), pointer, intent(inout) :: p(:)
    print '(a,l1)', 'associated=', associated(p)
    print '(a,i0,1x,i0)', 'bounds=', lbound(p, 1), ubound(p, 1)
    print '(a,4(1x,i0))', 'values', p
    flush(output_unit)
  end subroutine
end module

program main
  use m
  implicit none
  call c_establish_pointer()
end program

