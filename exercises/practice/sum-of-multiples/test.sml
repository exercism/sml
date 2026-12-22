use "testlib.sml";
use "sum-of-multiples.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "sum-of-multiples" [
    test "no multiples within limit"
      (fn _ => sum ([3, 5], 1) |> Expect.equalTo 0),

    test "one factor has multiples within limit"
      (fn _ => sum ([3, 5], 4) |> Expect.equalTo 3),

    test "more than one multiple within limit"
      (fn _ => sum ([3], 7) |> Expect.equalTo 9),

    test "more than one factor with multiples within limit"
      (fn _ => sum ([3, 5], 10) |> Expect.equalTo 23),

    test "each multiple is only counted once"
      (fn _ => sum ([3, 5], 100) |> Expect.equalTo 2318),

    test "a much larger limit"
      (fn _ => sum ([3, 5], 1000) |> Expect.equalTo 233168),

    test "three factors"
      (fn _ => sum ([7, 13, 17], 20) |> Expect.equalTo 51),

    test "factors not relatively prime"
      (fn _ => sum ([4, 6], 15) |> Expect.equalTo 30),

    test "some pairs of factors relatively prime and some not"
      (fn _ => sum ([5, 6, 8], 150) |> Expect.equalTo 4419),

    test "one factor is a multiple of another"
      (fn _ => sum ([5, 25], 51) |> Expect.equalTo 275),

    test "much larger factors"
      (fn _ => sum ([43, 47], 10000) |> Expect.equalTo 2203160),

    test "all numbers are multiples of 1"
      (fn _ => sum ([1], 100) |> Expect.equalTo 4950),

    test "no factors means an empty sum"
      (fn _ => sum ([], 10000) |> Expect.equalTo 0),

    test "the only multiple of 0 is 0"
      (fn _ => sum ([0], 1) |> Expect.equalTo 0),

    test "the factor 0 does not affect the sum of multiples of other factors"
      (fn _ => sum ([3, 0], 4) |> Expect.equalTo 3),

    test "solutions using include-exclude must extend to cardinality greater than 3"
      (fn _ => sum ([2, 3, 5, 7, 11], 10000) |> Expect.equalTo 39614537)
  ]

val _ = Test.run testsuite
