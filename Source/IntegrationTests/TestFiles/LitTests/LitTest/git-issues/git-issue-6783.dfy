// RUN: %testDafnyForEachResolver --expect-exit-code=4 "%s"

// Each specification marked "error" claims that the precondition of a lambda holds, which it does not. That
// precondition calls the function with its own arguments, so proving it while assuming the call's CanCall would get
// the postconditions being proved for free.

function Lambda(n: int): int
  ensures ((x: int) requires Lambda(n) == 0 => x).requires(0)  // error
{ 1 }

function SuchThat(n: int): int
  ensures var h: int --> int :| h == ((x: int) requires SuchThat(n) == 0 => x); h.requires(0)  // error
{ 1 }

function LetInRequires(n: int): int
  ensures ((x: int) requires var y := LetInRequires(n); y == 0 => x).requires(0)  // error
{ 1 }

// The following must verify: a lambda in a function's body can still rely on the function's postcondition for the
// smaller arguments its precondition calls the function with.

function Fact(n: nat): nat
  ensures Fact(n) >= 1
{
  if n == 0 then 1 else
    var g := (x: int) requires Fact(n - 1) >= 1 => x * Fact(n - 1);
    g(n)
}
