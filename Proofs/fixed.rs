// Repaired version of buggy.rs produced by Sonnet 5.6 low, Opus 5.6 low, and Opus 5.6 max in response to the repair prompt in Repair_Prompt.md.

use vstd::prelude::*;

verus! {

fn find_max(nums: Vec<i32>) -> (ret:i32)
requires
    nums.len() > 0,
ensures
    forall |i: int| 0 <= i < nums@.len() ==> nums@[i] <= ret,
    // All three models correctly left this postcondition as is (as the prompt directed),
    // flagged it as incorrect (since it's vacuously true), and suggested that ==> be changed to &&.
    exists |i: int| 0 <= i < nums@.len() ==> nums@[i] == ret, 
{
    let mut max = nums[0];
    let mut i = 1;
    // Sonnet included the following extra line here: "assert(nums@[0] == max);  // initial witness for the existential".
    // This isn't load-bearing for the file at all; it is correct but unnecessary.
    while i < nums.len()
        invariant
            i >= 1,
            i <= nums.len(),
            forall |j: int| 0 <= j < i ==> nums@[j] <= max,
            exists |j: int| 0 <= j < i && nums@[j] == max,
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