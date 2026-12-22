fun findFewestCoins (coins: int list, target: int): int list =
  if target < 0
  then raise Fail "target can't be negative"
  else
    let
      val n = target + 1
      val solutions = Array.array (n, []: int list)
      val lengths = Array.array (n, n)

      fun tryCoin (index: int) (coin: int): unit =
        if coin <= index
           andalso Array.sub (lengths, index - coin) + 1 < Array.sub (lengths, index)
        then (
          Array.update (solutions, index, coin :: Array.sub (solutions, index - coin));
          Array.update (lengths, index, 1 + Array.sub (lengths, index - coin))
        ) else ()

      fun tryCoins (index: int, _: int): unit =
        List.app (tryCoin index) coins
    in
      Array.update (lengths, 0, 0);
      Array.appi tryCoins lengths;
      if Array.sub (lengths, target) = n
      then raise Fail "can't make target with given coins"
      else Array.sub (solutions, target)
    end
