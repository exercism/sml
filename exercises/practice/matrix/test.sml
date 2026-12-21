use "testlib.sml";
use "matrix.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "matrix" [
    test "extract row from one number matrix"
      (fn _ => row ("1", 1) |> Expect.equalTo [1]),

    test "can extract row"
      (fn _ => row ("1 2\n3 4", 2) |> Expect.equalTo [3, 4]),

    test "extract row where numbers have different widths"
      (fn _ => row ("1 2\n10 20", 2) |> Expect.equalTo [10, 20]),

    test "can extract row from non-square matrix with no corresponding column"
      (fn _ => row ("1 2 3\n4 5 6\n7 8 9\n8 7 6", 4) |> Expect.equalTo [8, 7, 6]),

    test "extract column from one number matrix"
      (fn _ => column ("1", 1) |> Expect.equalTo [1]),

    test "can extract column"
      (fn _ => column ("1 2 3\n4 5 6\n7 8 9", 3) |> Expect.equalTo [3, 6, 9]),

    test "can extract column from non-square matrix with no corresponding row"
      (fn _ => column ("1 2 3 4\n5 6 7 8\n9 8 7 6", 4) |> Expect.equalTo [4, 8, 6]),

    test "extract column where numbers have different widths"
      (fn _ => column ("89 1903 3\n18 3 1\n9 4 800", 2) |> Expect.equalTo [1903, 3, 4])
  ]

val _ = Test.run testsuite
