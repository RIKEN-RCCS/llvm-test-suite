! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.8 [S2]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    subroutine c_show_shape(a) bind(c)
      import :: c_double
      real(c_double), intent(in) :: a(:,:)
    end subroutine
    subroutine c_show_rank(a) bind(c)
      import :: c_double
      real(c_double), intent(in) :: a(..)
    end subroutine
    subroutine c_show_alloc(a, id) bind(c)
      import :: c_int
      integer(c_int), allocatable, intent(in) :: a(:)
      integer(c_int), value :: id
    end subroutine
  end interface
end module

program main
  use m
  implicit none
  real(c_double) :: a(2:3, 4) = reshape([1, 2, 3, 4, 5, 6, 7, 8], [2, 4])
  integer(c_int), allocatable :: b(:)
  call c_show_shape(a)
  call c_show_rank(a)
  call c_show_alloc(b, 0)
  allocate(b(2:4))
  b = [20, 30, 40]
  call c_show_alloc(b, 1)
end program

