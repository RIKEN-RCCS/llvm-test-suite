! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.25 [S3]

module m_val
  implicit none
contains
  pure function twice_plus_one(n) result(r)
    integer, value :: n
    integer :: r
    n = n * 2
    r = n + 1
  end function twice_plus_one
end module m_val

program pureProcedureAnomalies_003
  use m_val
  implicit none
  integer :: m

  m = 5 + command_argument_count()
  write(*,'(A,I0)') 'result=', twice_plus_one(m)
  write(*,'(A,I0)') 'm_unchanged=', m
end program pureProcedureAnomalies_003

