use "testlib.sml";
use "leap.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "leap" [
    test "year not divisible by 4 is not a leap year"
      (fn _ => isLeapYear 2015 |> Expect.falsy),

    test "year divisible by 2, not divisible by 4 is not a leap year"
      (fn _ => isLeapYear 1970 |> Expect.falsy),

    test "year divisible by 4, not divisible by 100 is a leap year"
      (fn _ => isLeapYear 1996 |> Expect.truthy),

    test "year divisible by 4 and 5 is still a leap year"
      (fn _ => isLeapYear 1960 |> Expect.truthy),

    test "year divisible by 100, not divisible by 400 is not a leap year"
      (fn _ => isLeapYear 2100 |> Expect.falsy),

    test "year divisible by 100 but not by 3 is still not a leap year"
      (fn _ => isLeapYear 1900 |> Expect.falsy),

    test "year divisible by 400 is a leap year"
      (fn _ => isLeapYear 2000 |> Expect.truthy),

    test "year divisible by 400 but not by 125 is still a leap year"
      (fn _ => isLeapYear 2400 |> Expect.truthy),

    test "year divisible by 200, not divisible by 400 is not a leap year"
      (fn _ => isLeapYear 1800 |> Expect.falsy)
  ]

val _ = Test.run testsuite
