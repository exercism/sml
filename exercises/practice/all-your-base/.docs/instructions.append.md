# Instructions append

## SML-specific instructions

`rebase` returns an `int list option`.

Return `NONE` only for invalid input: an input or output base less than 2, or a digit that is negative or not less than the input base.

Zero is a valid number.
An empty list of digits, or a list holding only zeros, has the value zero, and the result is `SOME [0]`.
