! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.20 [S1, S4]

program importControl_004
  implicit none
  integer :: a, b
  a = 10 + command_argument_count()
  b = 20 + command_argument_count()
  call sub()
contains
  subroutine sub()
    import, all
    write(*,'(A,I0,1X,I0)') 'all=', a, b
  end subroutine sub
end program importControl_004

