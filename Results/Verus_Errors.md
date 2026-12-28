# Errors Verus reported in the proof for find_max in [buggy.rs](../Proofs/buggy.rs):
```
error: postcondition not satisfied
  --> buggy.rs:10:9
   |
10 |           exists|i: int| 0 <= i < nums@.len() ==> nums@[i] == ret,
   |           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ failed this postcondition
11 | / {
12 | |     let mut max = nums[0];
13 | |     let mut i = 1;
14 | |     while i < nums.len()
...  |
27 | |     max
28 | | }
   | |_- at the end of the function body

error: invariant not satisfied at end of loop body
  --> buggy.rs:19:13
   |
19 |             exists|j: int| 0 <= j < i ==> nums@[j] == max,
   |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

verification results:: 1 verified, 2 errors
error: aborting due to 2 previous errors
```

# Verus' response to an incorrect implementation of find_max in [wrong_but_passes.rs](../Proofs/wrong_but_passes.rs)
```
verification results:: 2 verified, 0 errors
```