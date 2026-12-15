! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.25 [S1]

module m_pure
  implicit none
contains
  pure function safe_sqrt(x) result(r)
    real, intent(in) :: x
    real :: r
    if (x < 0.0) error stop 'negative argument'
    r = sqrt(x)
  end function safe_sqrt
end module m_pure

program pureProcedureAnomalies_t001
  use, intrinsic :: iso_fortran_env, only: output_unit
  use m_pure
  implicit none
  integer :: n
  real :: y

  n = command_argument_count()
  write(*,'(A)') 'before_stop=T'
  flush(output_unit)
  y = safe_sqrt(-1.0 - n)
  write(*,'(A,F0.1)') 'after_stop=T y=', y
end program pureProcedureAnomalies_t001

