abstract sig Entry {
  parent: lone Dir
}
sig File extends Entry {}
sig Dir extends Entry {}
one sig Root extends Dir {}

fact {
  no Root.parent
  all e: Entry - Root | one e.parent
  no d: Dir | d in d.^parent
  all e: Entry | Root in e.*parent
  all d: Dir | #(parent.d) <= 3
}

pred FileAtDepthThree {
  some f: File |
    Root in f.(parent.parent.parent)
}

pred DirWithTwoFiles {
  some d: Dir |
    #((parent.d) & File) = 2
}

pred SubtreeWithThreeFiles {
  some d: Dir |
    #(((^parent).d) & File) >= 3
}

run FileAtDepthThree for 6
run FileAtDepthThree for 8

run DirWithTwoFiles for 6
run DirWithTwoFiles for 8

run SubtreeWithThreeFiles for 6
run SubtreeWithThreeFiles for 8

assert RootIsAncestor {
  all e: Entry - Root |
    Root in e.^parent
}

assert AncestorAsymmetric {
  all a, b: Entry |
    a in b.^parent implies b not in a.^parent
}

assert SubtreeMaxThreeFiles {
  all d: Dir |
    #(parent.d) <= 3 implies #(((^parent).d) & File) <= 3
}

check RootIsAncestor for 6
check RootIsAncestor for 8

check AncestorAsymmetric for 6
check AncestorAsymmetric for 8

check SubtreeMaxThreeFiles for 6
check SubtreeMaxThreeFiles for 8