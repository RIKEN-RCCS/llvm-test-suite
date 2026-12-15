! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.20 [S1, S2]

program importControl_002
  implicit none
  integer :: a, b
  a = 10 + command_argument_count()
  b = 20 + command_argument_count()
  block
    import, only: b
    write(*,'(A,I0)') 'block_b=', b
  end block
end program importControl_002

