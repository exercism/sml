use "testlib.sml";
use "diamond.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "diamond" [
    test "Degenerate case with a single 'A' row"
      (fn _ => let
        val expected = [
          "A"
        ]
      in
        rows "A" |> Expect.equalTo expected
      end),

    test "Degenerate case with no row containing 3 distinct groups of spaces"
      (fn _ => let
        val expected = [
          " A ",
          "B B",
          " A "
        ]
      in
        rows "B" |> Expect.equalTo expected
      end),

    test "Smallest non-degenerate case with odd diamond side length"
      (fn _ => let
        val expected = [
          "  A  ",
          " B B ",
          "C   C",
          " B B ",
          "  A  "
        ]
      in
        rows "C" |> Expect.equalTo expected
      end),

    test "Smallest non-degenerate case with even diamond side length"
      (fn _ => let
        val expected = [
          "   A   ",
          "  B B  ",
          " C   C ",
          "D     D",
          " C   C ",
          "  B B  ",
          "   A   "
        ]
      in
        rows "D" |> Expect.equalTo expected
      end),

    test "Largest possible diamond"
      (fn _ => let
        val expected = [
          "                         A                         ",
          "                        B B                        ",
          "                       C   C                       ",
          "                      D     D                      ",
          "                     E       E                     ",
          "                    F         F                    ",
          "                   G           G                   ",
          "                  H             H                  ",
          "                 I               I                 ",
          "                J                 J                ",
          "               K                   K               ",
          "              L                     L              ",
          "             M                       M             ",
          "            N                         N            ",
          "           O                           O           ",
          "          P                             P          ",
          "         Q                               Q         ",
          "        R                                 R        ",
          "       S                                   S       ",
          "      T                                     T      ",
          "     U                                       U     ",
          "    V                                         V    ",
          "   W                                           W   ",
          "  X                                             X  ",
          " Y                                               Y ",
          "Z                                                 Z",
          " Y                                               Y ",
          "  X                                             X  ",
          "   W                                           W   ",
          "    V                                         V    ",
          "     U                                       U     ",
          "      T                                     T      ",
          "       S                                   S       ",
          "        R                                 R        ",
          "         Q                               Q         ",
          "          P                             P          ",
          "           O                           O           ",
          "            N                         N            ",
          "             M                       M             ",
          "              L                     L              ",
          "               K                   K               ",
          "                J                 J                ",
          "                 I               I                 ",
          "                  H             H                  ",
          "                   G           G                   ",
          "                    F         F                    ",
          "                     E       E                     ",
          "                      D     D                      ",
          "                       C   C                       ",
          "                        B B                        ",
          "                         A                         "
        ]
      in
        rows "Z" |> Expect.equalTo expected
      end)
  ]

val _ = Test.run testsuite
