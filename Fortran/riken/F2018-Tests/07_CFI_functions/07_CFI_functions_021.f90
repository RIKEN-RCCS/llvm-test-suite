! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S17]

module m
  use, intrinsic :: iso_c_binding
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
  interface
    subroutine c_setpointer_unassociated(p, q) bind(c)
      import :: c_int
      integer(c_int), pointer, intent(inout) :: p(:)
      integer(c_int), pointer, intent(in) :: q(:)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  integer(c_int), target :: t(3) = [1, 2, 3]
  integer(c_int), pointer :: p(:), q(:)
  p => t
  q => null()
  call c_setpointer_unassociated(p, q)
  print '(a,l1)', 'unassociated source: associated=', associated(p)
  flush(output_unit)
end program

