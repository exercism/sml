fun concat (lists: 'a list list): 'a list =
  raise Fail "'concat' is not implemented"

fun reverse (list: 'a list): 'a list =
  raise Fail "'reverse' is not implemented"

fun filter (function: 'a -> bool, list: 'a list): 'a list =
  raise Fail "'filter' is not implemented"

fun map (function: 'a -> 'b, list: 'a list): 'b list =
  raise Fail "'map' is not implemented"

fun append (list1: 'a list, list2: 'a list): 'a list =
  raise Fail "'append' is not implemented"

fun length (list: 'a list): int =
  raise Fail "'length' is not implemented"

fun foldl (function: 'b * 'a -> 'b, initial: 'b, list: 'a list): 'b =
  raise Fail "'foldl' is not implemented"

fun foldr (function: 'a * 'b -> 'b, initial: 'b, list: 'a list): 'b =
  raise Fail "'foldr' is not implemented"
