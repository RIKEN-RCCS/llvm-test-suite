! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.9 [S3, S5]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_save(x) bind(c)
      import :: c_int
      integer(c_int), target, intent(inout) :: x(:)
    end subroutine
    subroutine c_use_saved() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  integer(c_int), target :: t(3) = [5, 6, 7]
  call c_save(t)
  call c_use_saved()
  print '(a,3(1x,i0))', 't=', t
end program

