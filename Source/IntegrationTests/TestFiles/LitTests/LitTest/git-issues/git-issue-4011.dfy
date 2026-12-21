// RUN: %testDafnyForEachCompiler "%s"

method Main() {
  var m := multiset{false, true}[true := 0];
  print m == multiset{false}, " ", multiset{m} == multiset{multiset{false}}, "\n";
}
