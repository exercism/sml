use "testlib.sml";
use "rotational-cipher.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "rotational-cipher" [
    test "rotate a by 0, same output as input"
      (fn _ => rotate 0 "a" |> Expect.equalTo "a"),

    test "rotate a by 1"
      (fn _ => rotate 1 "a" |> Expect.equalTo "b"),

    test "rotate a by 26, same output as input"
      (fn _ => rotate 26 "a" |> Expect.equalTo "a"),

    test "rotate m by 13"
      (fn _ => rotate 13 "m" |> Expect.equalTo "z"),

    test "rotate n by 13 with wrap around alphabet"
      (fn _ => rotate 13 "n" |> Expect.equalTo "a"),

    test "rotate capital letters"
      (fn _ => rotate 5 "OMG" |> Expect.equalTo "TRL"),

    test "rotate spaces"
      (fn _ => rotate 5 "O M G" |> Expect.equalTo "T R L"),

    test "rotate numbers"
      (fn _ => rotate 4 "Testing 1 2 3 testing" |> Expect.equalTo "Xiwxmrk 1 2 3 xiwxmrk"),

    test "rotate punctuation"
      (fn _ => rotate 21 "Let's eat, Grandma!" |> Expect.equalTo "Gzo'n zvo, Bmviyhv!"),

    test "rotate all letters"
      (fn _ => rotate 13 "The quick brown fox jumps over the lazy dog." |> Expect.equalTo "Gur dhvpx oebja sbk whzcf bire gur ynml qbt.")
  ]

val _ = Test.run testsuite
