use "testlib.sml";
use "hamming.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "hamming" [
    test "empty strands"
      (fn _ => distance ("", "") |> Expect.equalTo (SOME 0)),

    test "single letter identical strands"
      (fn _ => distance ("A", "A") |> Expect.equalTo (SOME 0)),

    test "single letter different strands"
      (fn _ => distance ("G", "T") |> Expect.equalTo (SOME 1)),

    test "long identical strands"
      (fn _ => distance ("GGACTGAAATCTG", "GGACTGAAATCTG") |> Expect.equalTo (SOME 0)),

    test "long different strands"
      (fn _ => distance ("GGACGGATTCTG", "AGGACGGATTCT") |> Expect.equalTo (SOME 9)),

    test "disallow first strand longer"
      (fn _ => distance ("AATG", "AAA") |> Expect.equalTo NONE),

    test "disallow second strand longer"
      (fn _ => distance ("ATA", "AGTG") |> Expect.equalTo NONE),

    test "disallow empty first strand"
      (fn _ => distance ("", "G") |> Expect.equalTo NONE),

    test "disallow empty second strand"
      (fn _ => distance ("G", "") |> Expect.equalTo NONE),

    test "same nucleotides in different positions"
      (fn _ => distance ("TAG", "GAT") |> Expect.equalTo (SOME 2))
  ]

val _ = Test.run testsuite
