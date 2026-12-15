! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 5.26 [S2, S4]

module m_r
  use, intrinsic :: iso_fortran_env, only: output_unit
  implicit none
contains
  non_recursive subroutine na(n)
    integer, intent(in) :: n
    if (n == 1) then
      write(*,'(A,L1)') 'nr_indirect_not_detected=', .true.
      flush(output_unit)
    end if
    call nb(n)
  end subroutine na
  subroutine nb(n)
    integer, intent(in) :: n
    if (n > 0) call na(n - 1)
  end subroutine nb
end module m_r

program recursiveByDefault_e001
  use m_r
  implicit none
  integer :: n

  n = command_argument_count()
  call na(n)
  write(*,'(A,L1)') 'na_without_recursion=', .true.
  flush(output_unit)
  call na(2 + n)
end program recursiveByDefault_e001

! CHECK: na_without_recursion=T
! ST: status={{[1-9][0-9]*}}
