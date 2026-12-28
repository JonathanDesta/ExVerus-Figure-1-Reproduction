// This file demonstrates the spec's incorrectness by providing an incorrect implementation of find_max that Verus verifies as correct.
// This is less trivial than it might seem because Verus typically does not think to check the conditions where the postcondition is
// vacuously true (i.e., when i < 0 or i >= nums@.len()). To demonstrate the spec's imperfection, I nudge Verus to check i = -1.  

use vstd::prelude::*;

verus! {

fn find_max(nums: Vec<i32>) -> (ret:i32) 
    requires
        nums.len() > 0,
    ensures
        forall|i: int| 0 <= i < nums@.len() ==> nums@[i] <= ret,
        exists|i: int| 0 <= i < nums@.len() ==> nums@[i] == ret,
{
    proof { let n = nums@[-1]; }
    i32::MAX
}
fn main() {}
}