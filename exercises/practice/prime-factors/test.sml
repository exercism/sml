use "testlib.sml";
use "prime-factors.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "prime-factors" [
    test "no factors"
      (fn _ => primeFactors 1 |> Expect.equalTo []),

    test "prime number"
      (fn _ => primeFactors 2 |> Expect.equalTo [2]),

    test "another prime number"
      (fn _ => primeFactors 3 |> Expect.equalTo [3]),

    test "square of a prime"
      (fn _ => primeFactors 9 |> Expect.equalTo [3, 3]),

    test "product of first prime"
      (fn _ => primeFactors 4 |> Expect.equalTo [2, 2]),

    test "cube of a prime"
      (fn _ => primeFactors 8 |> Expect.equalTo [2, 2, 2]),

    test "product of second prime"
      (fn _ => primeFactors 27 |> Expect.equalTo [3, 3, 3]),

    test "product of third prime"
      (fn _ => primeFactors 625 |> Expect.equalTo [5, 5, 5, 5]),

    test "product of first and second prime"
      (fn _ => primeFactors 6 |> Expect.equalTo [2, 3]),

    test "product of primes and non-primes"
      (fn _ => primeFactors 12 |> Expect.equalTo [2, 2, 3]),

    test "product of primes"
      (fn _ => primeFactors 901255 |> Expect.equalTo [5, 17, 23, 461]),

    test "factors include a large prime"
      (fn _ => primeFactors 93819012551 |> Expect.equalTo [11, 9539, 894119])
  ]

val _ = Test.run testsuite
