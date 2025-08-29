! comment
module geometry
  implicit none
  real, parameter :: PI = 3.14159265
  integer, parameter :: MAX_COUNT = 10

  type :: Point
    real :: x = 0.0, y = 0.0
  end type Point

contains

  pure function square(value) result(output)
    real, intent(in) :: value
    real :: output
    output = value * value
  end function square

  subroutine print_point(p)
    type(Point), intent(in) :: p
    print '(A, F6.2, A, F6.2)', 'Point: ', p%x, ', ', p%y
  end subroutine print_point

end module geometry

program example
  use geometry
  implicit none

  integer :: i, total
  real, dimension(MAX_COUNT) :: values
  character(len=20) :: text
  logical :: flag
  type(Point) :: origin

  text = "Hello, 'World'"
  flag = .true.
  total = 0
  origin = Point(1.5, 2.5)

  do i = 1, MAX_COUNT
    values(i) = square(real(i))
    if (mod(i, 2) == 0 .and. .not. flag) then
      total = total + i
    else if (i >= 5 .or. i /= 3) then
      cycle
    end if
  end do

  select case (total)
    case (0)
      print *, 'zero'
    case default
      write (*, '(A, I5)') 'total: ', total
  end select

  call print_point(origin)
  allocate (values(3))
  deallocate (values)
end program example
