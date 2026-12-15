! Copyright © RIKEN, Japan. All rights reserved.

! SPEC: N2161 4.1 [S1, S3]

program subnormalValues_002
  use, intrinsic :: ieee_arithmetic
  implicit none
  real :: x, divisor
  real, volatile :: pos, neg
  logical :: supported, control_supported

  x = 1.0 + command_argument_count()
  divisor = 2.0 + command_argument_count()

  supported = ieee_support_subnormal(x)
  write(*,'(A,L1)') 'subnormal_supported=', supported
  control_supported = ieee_support_underflow_control(x)
  write(*,'(A,L1)') 'underflow_control_supported=', control_supported

  if (supported .and. control_supported) then
    call ieee_set_underflow_mode(.true.)
    pos = tiny(x) / divisor
    neg = -tiny(x) / divisor
    write(*,'(A,L1)') 'class_positive_subnormal=', &
         ieee_class(pos) == ieee_positive_subnormal
    write(*,'(A,L1)') 'class_negative_subnormal=', &
         ieee_class(neg) == ieee_negative_subnormal
  else
    write(*,'(A)') 'class_positive_subnormal=UNSUPPORTED'
    write(*,'(A)') 'class_negative_subnormal=UNSUPPORTED'
  end if
end program subnormalValues_002
