! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.13 [S1, S2, S4]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_call(x, present_flag) bind(c)
      import :: c_int
      type(*), intent(in) :: x(*)
      integer(c_int), value :: present_flag
    end subroutine
  end interface
contains
  subroutine outer(tag, x, y)
    use, intrinsic :: iso_fortran_env, only: output_unit
    character(*), intent(in) :: tag
    type(*), intent(in) :: x(*)
    type(*), intent(in), optional :: y(*)
    print '(2a,i0)', tag, ' rank=', rank(x)
    print '(2a,l1)', tag, ' present y=', present(y)
    flush(output_unit)
    call c_call(x, merge(1, 0, present(y)))
  end subroutine
end module

program main
  use m
  implicit none
  integer(c_int) :: v(3) = [7, 8, 9]
  call outer('absent', v)
  call outer('given', v, v)
end program

