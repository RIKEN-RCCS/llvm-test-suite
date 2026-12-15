! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.14 [S2]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_take(a) bind(c)
      import :: c_int
      integer(c_int), allocatable, intent(out) :: a(:)
    end subroutine
  end interface
end module

program main
  use m
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  integer(c_int), allocatable :: a(:)
  allocate(a(5))
  a = 1
  print '(a,l1)', 'allocated before call=', allocated(a)
  flush(output_unit)
  call c_take(a)
  print '(a,l1)', 'allocated=', allocated(a)
end program

