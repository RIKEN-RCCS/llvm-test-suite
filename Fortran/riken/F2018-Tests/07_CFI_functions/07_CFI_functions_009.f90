! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S28, S31]

module m
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  interface
    subroutine c_section_defaults(a) bind(c)
      import :: c_int
      integer(c_int), intent(in) :: a(:)
    end subroutine
  end interface
contains
  subroutine f_show(label, s) bind(c)
    integer(c_int), value :: label
    integer(c_int), intent(in) :: s(:)
    character(17), parameter :: names(4) = [character(17) :: &
        'lower_bounds=NULL', 'upper_bounds=NULL', 'strides=NULL', 'all NULL']
    print '(a,a,i0,a,*(1x,i0))', trim(names(label)), ': size=', size(s), ' values', s
    flush(output_unit)
  end subroutine
end module

program main
  use m
  implicit none
  integer(c_int) :: a(6), i
  a = [(i, i = 1, 6)]
  call c_section_defaults(a)
end program

