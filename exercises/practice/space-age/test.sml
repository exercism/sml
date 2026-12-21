use "testlib.sml";
use "space-age.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "space-age" [
    test "age on Earth"
      (fn _ => age_on Earth 1000000000 |> Expect.nearTo 0.01 31.69),

    test "age on Mercury"
      (fn _ => age_on Mercury 2134835688 |> Expect.nearTo 0.01 280.88),

    test "age on Venus"
      (fn _ => age_on Venus 189839836 |> Expect.nearTo 0.01 9.78),

    test "age on Mars"
      (fn _ => age_on Mars 2129871239 |> Expect.nearTo 0.01 35.88),

    test "age on Jupiter"
      (fn _ => age_on Jupiter 901876382 |> Expect.nearTo 0.01 2.41),

    test "age on Saturn"
      (fn _ => age_on Saturn 2000000000 |> Expect.nearTo 0.01 2.15),

    test "age on Uranus"
      (fn _ => age_on Uranus 1210123456 |> Expect.nearTo 0.01 0.46),

    test "age on Neptune"
      (fn _ => age_on Neptune 1821023456 |> Expect.nearTo 0.01 0.35)
  ]

val _ = Test.run testsuite
