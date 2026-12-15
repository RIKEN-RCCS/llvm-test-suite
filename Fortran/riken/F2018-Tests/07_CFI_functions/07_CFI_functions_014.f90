! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 2.7 [S39]

module m
  use, intrinsic :: iso_c_binding
  implicit none
  interface
    integer(c_int) function c_is_contiguous(a) bind(c)
      import :: c_int
      integer(c_int), intent(in) :: a(:)
    end function
  end interface
end module

program main
  use m
  implicit none
  integer(c_int) :: a(10)
  a = 0
  print '(a,i0)', 'CFI_is_contiguous a(1:10)=', c_is_contiguous(a)
  print '(a,i0)', 'CFI_is_contiguous a(3:7)=', c_is_contiguous(a(3:7))
  print '(a,i0)', 'CFI_is_contiguous a(1:9:2)=', c_is_contiguous(a(1:9:2))
end program

