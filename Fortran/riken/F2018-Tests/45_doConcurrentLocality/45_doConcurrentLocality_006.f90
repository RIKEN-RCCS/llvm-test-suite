! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 5.19 [S1, S2]

program doConcurrentLocality_006
  implicit none
  integer, target :: tg(4) = [10, 20, 30, 40]
  integer, pointer :: p
  integer :: i, n, r(4)

  n = command_argument_count()
  p => tg(1 + n)
  do concurrent (i = 1:4) local_init(p)
    r(i) = p
    p => tg(i)
  end do
  write(*,'(A,3(I0,1X),I0)') 'r=', r
  write(*,'(A,L1)') 'outer_p_assoc_tg1=', associated(p, tg(1))
end program doConcurrentLocality_006

