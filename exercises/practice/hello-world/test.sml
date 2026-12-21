use "testlib.sml";
use "hello-world.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "hello-world" [
    test "Say Hi!"
      (fn _ => hello () |> Expect.equalTo "Hello, World!")
  ]

val _ = Test.run testsuite
