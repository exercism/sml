use "testlib.sml";
use "accumulate.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "accumulate" [
    test "accumulate empty"
      (fn _ => accumulate (fn x => x * x, []) |> Expect.equalTo []),

    test "accumulate squares"
      (fn _ => accumulate (fn x => x * x, [1, 2, 3]) |> Expect.equalTo [1, 4, 9]),

    test "accumulate upcases"
      (fn _ => accumulate (String.map Char.toUpper, ["Hello", "world"]) |> Expect.equalTo ["HELLO", "WORLD"]),

    test "accumulate reversed strings"
      (fn _ => accumulate (implode o rev o explode, ["the", "quick", "brown", "fox", "etc"]) |> Expect.equalTo ["eht", "kciuq", "nworb", "xof", "cte"]),

    test "accumulate recursively"
      (fn _ => accumulate (fn x => accumulate (fn y => x ^ y, ["1", "2", "3"]), ["a", "b", "c"]) |> Expect.equalTo [["a1", "a2", "a3"], ["b1", "b2", "b3"], ["c1", "c2", "c3"]]),

    test "accumulate identity"
      (fn _ => accumulate (fn x => x, [1, 2, 3]) |> Expect.equalTo [1, 2, 3])
  ]

val _ = Test.run testsuite
