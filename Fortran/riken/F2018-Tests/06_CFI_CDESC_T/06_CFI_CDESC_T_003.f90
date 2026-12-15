! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.6 [S3]

program main
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine roundtrip() bind(c, name="roundtrip")
    end subroutine
  end interface
  call roundtrip()
end program main

