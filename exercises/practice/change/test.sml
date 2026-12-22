use "testlib.sml";
use "change.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "change" [
    test "change for 1 cent"
      (fn _ => findFewestCoins ([1, 5, 10, 25], 1) |> Expect.equalTo [1]),

    test "single coin change"
      (fn _ => findFewestCoins ([1, 5, 10, 25, 100], 25) |> Expect.equalTo [25]),

    test "multiple coin change"
      (fn _ => findFewestCoins ([1, 5, 10, 25, 100], 15) |> Expect.equalTo [5, 10]),

    test "change with Lilliputian Coins"
      (fn _ => findFewestCoins ([1, 4, 15, 20, 50], 23) |> Expect.equalTo [4, 4, 15]),

    test "change with Lower Elbonia Coins"
      (fn _ => findFewestCoins ([1, 5, 10, 21, 25], 63) |> Expect.equalTo [21, 21, 21]),

    test "large target values"
      (fn _ => findFewestCoins ([1, 2, 5, 10, 20, 50, 100], 999) |> Expect.equalTo [2, 2, 5, 20, 20, 50, 100, 100, 100, 100, 100, 100, 100, 100, 100]),

    test "possible change without unit coins available"
      (fn _ => findFewestCoins ([2, 5, 10, 20, 50], 21) |> Expect.equalTo [2, 2, 2, 5, 10]),

    test "another possible change without unit coins available"
      (fn _ => findFewestCoins ([4, 5], 27) |> Expect.equalTo [4, 4, 4, 5, 5, 5]),

    test "a greedy approach is not optimal"
      (fn _ => findFewestCoins ([1, 10, 11], 20) |> Expect.equalTo [10, 10]),

    test "no coins make 0 change"
      (fn _ => findFewestCoins ([1, 5, 10, 21, 25], 0) |> Expect.equalTo []),

    test "error testing for change smaller than the smallest of coins"
      (fn _ => (fn _ => findFewestCoins ([5, 10], 3)) |> Expect.error (Fail "can't make target with given coins")),

    test "error if no combination can add up to target"
      (fn _ => (fn _ => findFewestCoins ([5, 10], 94)) |> Expect.error (Fail "can't make target with given coins")),

    test "cannot find negative change values"
      (fn _ => (fn _ => findFewestCoins ([1, 2, 5], ~5)) |> Expect.error (Fail "target can't be negative"))
  ]

val _ = Test.run testsuite
