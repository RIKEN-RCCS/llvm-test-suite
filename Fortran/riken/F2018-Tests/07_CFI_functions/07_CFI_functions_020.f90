! Copyright © RIKEN, Japan. All rights reserved.


! SPEC: N2161 2.7 [S11]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_establish_type_other() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  call c_establish_type_other()
end program

! CHECK: type other: rc=0 elem_len=12 type_ok=1
