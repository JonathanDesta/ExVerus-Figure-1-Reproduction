"""Counterexample for find_max, InvFailEnd on the `exists ... ==>` invariant.

As written, `exists|j| 0 <= j < i ==> nums@[j] == max` is always true (pick
j = -1), so its literal negation is UNSAT. The pre-state therefore gets no
information from it, while the post-state is checked against the intended
meaning, `0 <= j < i && nums@[j] == max`. The models are pre-loop-body states
and need not be reachable.
"""
import z3

N = 2  # nums.len()
I = 1  # i at the start of the iteration

nums = [z3.Int(f"__vec__nums__{k}") for k in range(N)]
i = z3.Int("i")
mx = z3.Int("max")

s = z3.Solver()

# i32 type ranges, plus a small search window to keep the values readable
for v in nums + [mx]:
    s.add(v >= -(2**31), v <= 2**31 - 1)
    s.add(v >= -3, v <= 3)

# Loop condition and scalar invariants (i: usize)
s.add(i == I, i >= 1, i <= N, i < N)

# forall invariant before the body
s.add(*[nums[j] <= mx for j in range(I)])
# The exists invariant as written is vacuously true, so it adds nothing here.

# Loop body
mx_after = z3.If(nums[I] > mx, nums[I], mx)
i_after = I + 1

# Negate the intended exists invariant after the body
s.add(z3.Not(z3.Or(*[nums[j] == mx_after for j in range(i_after)])))

results = []
status = s.check()
while status == z3.sat and len(results) < 10:
    m = s.model()
    val = lambda v: m.eval(v, model_completion=True).as_long()
    entry = {str(v): val(v) for v in nums + [i, mx]}
    entry["__vec__nums__len"] = N
    results.append(entry)
    s.add(z3.Or(*[v != val(v) for v in nums + [mx]]))
    status = s.check()

__z3_cex_status__ = "sat" if results else str(status)
if results:
    __z3_cex_results__ = results

# Manually added to end of file since the prompt tells Claude not to print anything.
print(__z3_cex_status__)
for c in globals().get("__z3_cex_results__", []):
    print(c)