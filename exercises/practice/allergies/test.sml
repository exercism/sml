use "testlib.sml";
use "allergies.sml";

infixr |>
fun x |> f = f x

val testsuite =
  describe "allergies" [
    describe "testing for eggs allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Eggs |> Expect.falsy),

      test "allergic only to eggs"
        (fn _ => allergicTo 1 Eggs |> Expect.truthy),

      test "allergic to eggs and something else"
        (fn _ => allergicTo 3 Eggs |> Expect.truthy),

      test "allergic to something, but not eggs"
        (fn _ => allergicTo 2 Eggs |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Eggs |> Expect.truthy)
    ],

    describe "testing for peanuts allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Peanuts |> Expect.falsy),

      test "allergic only to peanuts"
        (fn _ => allergicTo 2 Peanuts |> Expect.truthy),

      test "allergic to peanuts and something else"
        (fn _ => allergicTo 7 Peanuts |> Expect.truthy),

      test "allergic to something, but not peanuts"
        (fn _ => allergicTo 5 Peanuts |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Peanuts |> Expect.truthy)
    ],

    describe "testing for shellfish allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Shellfish |> Expect.falsy),

      test "allergic only to shellfish"
        (fn _ => allergicTo 4 Shellfish |> Expect.truthy),

      test "allergic to shellfish and something else"
        (fn _ => allergicTo 14 Shellfish |> Expect.truthy),

      test "allergic to something, but not shellfish"
        (fn _ => allergicTo 10 Shellfish |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Shellfish |> Expect.truthy)
    ],

    describe "testing for strawberries allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Strawberries |> Expect.falsy),

      test "allergic only to strawberries"
        (fn _ => allergicTo 8 Strawberries |> Expect.truthy),

      test "allergic to strawberries and something else"
        (fn _ => allergicTo 28 Strawberries |> Expect.truthy),

      test "allergic to something, but not strawberries"
        (fn _ => allergicTo 20 Strawberries |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Strawberries |> Expect.truthy)
    ],

    describe "testing for tomatoes allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Tomatoes |> Expect.falsy),

      test "allergic only to tomatoes"
        (fn _ => allergicTo 16 Tomatoes |> Expect.truthy),

      test "allergic to tomatoes and something else"
        (fn _ => allergicTo 56 Tomatoes |> Expect.truthy),

      test "allergic to something, but not tomatoes"
        (fn _ => allergicTo 40 Tomatoes |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Tomatoes |> Expect.truthy)
    ],

    describe "testing for chocolate allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Chocolate |> Expect.falsy),

      test "allergic only to chocolate"
        (fn _ => allergicTo 32 Chocolate |> Expect.truthy),

      test "allergic to chocolate and something else"
        (fn _ => allergicTo 112 Chocolate |> Expect.truthy),

      test "allergic to something, but not chocolate"
        (fn _ => allergicTo 80 Chocolate |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Chocolate |> Expect.truthy)
    ],

    describe "testing for pollen allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Pollen |> Expect.falsy),

      test "allergic only to pollen"
        (fn _ => allergicTo 64 Pollen |> Expect.truthy),

      test "allergic to pollen and something else"
        (fn _ => allergicTo 224 Pollen |> Expect.truthy),

      test "allergic to something, but not pollen"
        (fn _ => allergicTo 160 Pollen |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Pollen |> Expect.truthy)
    ],

    describe "testing for cats allergy" [
      test "not allergic to anything"
        (fn _ => allergicTo 0 Cats |> Expect.falsy),

      test "allergic only to cats"
        (fn _ => allergicTo 128 Cats |> Expect.truthy),

      test "allergic to cats and something else"
        (fn _ => allergicTo 192 Cats |> Expect.truthy),

      test "allergic to something, but not cats"
        (fn _ => allergicTo 64 Cats |> Expect.falsy),

      test "allergic to everything"
        (fn _ => allergicTo 255 Cats |> Expect.truthy)
    ],

    describe "list when:" [
      test "no allergies"
        (fn _ => allergies 0 |> Expect.equalTo []),

      test "just eggs"
        (fn _ => allergies 1 |> Expect.equalTo [Eggs]),

      test "just peanuts"
        (fn _ => allergies 2 |> Expect.equalTo [Peanuts]),

      test "just strawberries"
        (fn _ => allergies 8 |> Expect.equalTo [Strawberries]),

      test "eggs and peanuts"
        (fn _ => allergies 3 |> Expect.equalTo [Eggs, Peanuts]),

      test "more than eggs but not peanuts"
        (fn _ => allergies 5 |> Expect.equalTo [Eggs, Shellfish]),

      test "lots of stuff"
        (fn _ => allergies 248 |> Expect.equalTo [Strawberries, Tomatoes, Chocolate, Pollen, Cats]),

      test "everything"
        (fn _ => allergies 255 |> Expect.equalTo [Eggs, Peanuts, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats]),

      test "no allergen score parts"
        (fn _ => allergies 509 |> Expect.equalTo [Eggs, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats]),

      test "no allergen score parts without highest valid score"
        (fn _ => allergies 257 |> Expect.equalTo [Eggs])
    ]
  ]

val _ = Test.run testsuite
