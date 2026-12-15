! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.9 [S6]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_start(x) bind(c)
      import :: c_int
      integer(c_int), asynchronous, intent(inout) :: x(:)
    end subroutine
    subroutine c_complete() bind(c)
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  integer(c_int), asynchronous :: t(3) = [5, 6, 7]
  call c_start(t)
  call c_complete()
  print '(a,3(1x,i0))', 't=', t
end program

