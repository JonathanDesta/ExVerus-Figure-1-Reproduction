### Prompts AI to repair proof from counterexamples.
### Explicitly states to not touch preconditions or postconditions.
### Taken from ExVerus' Repo.
### `{cex_info}` is the counterexamples that a given model + effort level generated in a separate session.
### Prompt:
````
You are an expert in Rust/Verus verification. You are given counter example(s) and a proof. You need to fix the proof by strengthening/weakening invariants or assertions.

# Proof Repair Task

You need to fix the Verus verification failure by modifying invariants, assertions, or decreases clauses as needed.

## Current Proof Code:
```rust
use vstd::prelude::*;

verus! {

fn find_max(nums: Vec<i32>) -> (ret:i32)
requires
    nums.len() > 0,
ensures
    forall |i: int| 0 <= i < nums@.len() ==> nums@[i] <= ret,
    exists |i: int| 0 <= i < nums@.len() ==> nums@[i] == ret,
{
    let mut max = nums[0];
    let mut i = 1;
    while i < nums.len()
        invariant
            i >= 1,
            i <= nums.len(),
            forall |j: int| 0 <= j < i ==> nums@[j] <= max,
            exists |j: int| 0 <= j < i ==> nums@[j] == max,
        decreases nums.len() - i
    {
        if nums[i] > max {
            max = nums[i];
        }
        i += 1;
    }
    max
}

fn main() {}

}


```

## Targeted Verification Error:
- **Error Type of the Targeted Error**: InvFailEnd
- **Error Message of the Targeted Error**:             exists |j: int| 0 <= j < i ==> nums@[j] == max,
  None: exists |j: int| 0 <= j < i ==> nums@[j] == max

Full verifier console output (for context):
```
error: postcondition not satisfied
  --> buggy.rs:10:5
   |
10 |       exists |i: int| 0 <= i < nums@.len() ==> nums@[i] == ret,
   |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ failed this postcondition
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
19 |             exists |j: int| 0 <= j < i ==> nums@[j] == max,
   |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^


error: aborting due to 2 previous errors


```
{cex_info}

## Your Task:

The invariant is not preserved by the loop body. Options:
- **Inductive strengthening** by adding a new invariant that can make the invariants preserved and inductive
- **Weaken overly strong invariants** that can't be maintained
- **Remove incorrect invariants** that don't match the loop logic
- **Fix wrong conditions** that don't account for loop body changes
- **Add intermediate assertions** to help maintain the invariant


Also include the original, unverified proof for reference (note that the repaired proof must not change any execution code, requires/ensures function specifications, etc., of the unverified proof):
#[allow(unused_imports)]
use vstd::prelude::*;
fn main() {}

verus! {
fn find_max(nums: Vec<i32>) -> (ret:i32)
requires
    nums.len() > 0,
ensures
    forall |i: int| 0 <= i < nums@.len() ==> nums@[i] <= ret,
    exists |i: int| 0 <= i < nums@.len() ==> nums@[i] == ret,
{
    let mut max = nums[0];
    let mut i = 1;
    while i < nums.len()
    {
        if nums[i] > max {
            max = nums[i];
        }
        i += 1;
    }
    max
}
}


Also include a unified diff showing the delta between the original unverified proof and the current proof under analysis. Use this diff to identify unintended edits to executable code or specifications:
--- original.rs
+++ buggy.rs
@@ -1,8 +1,7 @@
-#[allow(unused_imports)]
 use vstd::prelude::*;
-fn main() {}
 
 verus! {
+
 fn find_max(nums: Vec<i32>) -> (ret:i32)
 requires
     nums.len() > 0,
@@ -13,6 +12,12 @@
     let mut max = nums[0];
     let mut i = 1;
     while i < nums.len()
+        invariant
+            i >= 1,
+            i <= nums.len(),
+            forall |j: int| 0 <= j < i ==> nums@[j] <= max,
+            exists |j: int| 0 <= j < i ==> nums@[j] == max,
+        decreases nums.len() - i
     {
         if nums[i] > max {
             max = nums[i];
@@ -21,4 +26,8 @@
     }
     max
 }
+
+fn main() {}
+
 }
+


## CRITICAL RULES - NEVER MODIFY:
1. Any execution code (logic, control flow, variables, expressions, statements)
2. Function signatures or parameters
3. Requires/ensures function specifications
4. Return values or types
5. NEVER use data type casts (e.g., `i as usize`, `i as int`) in loop invariants

## What you CAN modify:
1. **Loop invariants** - strengthen, weaken, correct, or remove as needed
2. **Decreases clauses** - fix, add, or modify termination arguments
3. **Intermediate assertions** - add, modify, or remove helpful proof steps
4. **Proof annotations** - add, modify, or remove assert statements and lemma calls within proof blocks

## Output Requirement:
Provide the COMPLETE, FULL fixed Rust/Verus code in a single fenced code block:

```rust
// Your complete fixed code here
```

Then provide a brief explanation of what you changed and why.

## Best Practices:
1. **Make minimal changes** - only fix what's needed
2. **Ensure invariants are inductive** - they must be preserved by the loop body
3. **Use concrete bounds** when possible (e.g., `x <= 100` rather than complex expressions)
4. **Remove overly strong invariants** that cannot be maintained
5. **Fix incorrect assertions** that don't actually hold
6. **Ensure decreases clauses actually decrease** on each iteration
7. **Consider whether assertions should be invariants** or vice versa

Fix the proof now:
````
