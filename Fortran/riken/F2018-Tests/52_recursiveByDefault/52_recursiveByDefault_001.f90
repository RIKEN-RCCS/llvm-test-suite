! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.26 [S1]

module m_r
  implicit none
contains
  function fact(n) result(r)
    integer, intent(in) :: n
    integer :: r
    integer :: k
    k = n
    if (n > 1) then
      r = fact(n - 1)
      r = r * k
    else
      r = 1
    end if
  end function fact
end module m_r

program recursiveByDefault_001
  use m_r
  implicit none
  integer :: n

  n = 5 + command_argument_count()
  write(*,'(A,I0)') 'fact5=', fact(n)
end program recursiveByDefault_001

