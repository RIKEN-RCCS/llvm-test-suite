! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.3 [S1, S2]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine type_facts() bind(c, name="type_facts")
    end subroutine
  end interface
  call type_facts()
end program main

