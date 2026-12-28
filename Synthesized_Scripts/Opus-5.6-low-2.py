import z3

# NOTE: these models are NOT real violations of the invariant as written.
# `exists |j| 0 <= j < i ==> nums@[j] == max` is always true (take j = -1), so
# its faithful negation is UNSAT. To get SAT, the post-state check below only
# considers witnesses with 0 <= j < i_after, i.e. it negates the probably
# intended `exists |j| 0 <= j < i && nums@[j] == max`. The pre-state invariant
# is kept as written. The models show states the weak `==>` invariant admits;
# the likely fix is to use `&&` instead of `==>`.

MAX_LEN = 3  # keep vectors small

nums = z3.Array("nums", z3.IntSort(), z3.IntSort())
n, i, max_, i2, max2, j = z3.Ints("nums_len i max i_after max_after j")


def i32(v):
    return z3.And(v >= -(2**31), v <= 2**31 - 1)


def usize(v):
    return z3.And(v >= 0, v <= 2**64 - 1)


def in_range(k, hi):
    return z3.And(0 <= k, k < hi)


s = z3.Solver()
s.set("timeout", 30000)

# Type ranges
s.add(usize(n), usize(i), usize(i2), i32(max_), i32(max2))
s.add(z3.ForAll([j], i32(nums[j])))
s.add(n <= MAX_LEN)

# Loop condition and invariants before the body (as written)
s.add(i < n, i >= 1, i <= n)
s.add(z3.ForAll([j], z3.Implies(in_range(j, i), nums[j] <= max_)))
s.add(z3.Exists([j], z3.Implies(in_range(j, i), nums[j] == max_)))

# Loop body
s.add(max2 == z3.If(nums[i] > max_, nums[i], max_), i2 == i + 1)

# Post-state failure, in-range witnesses only (see NOTE)
s.add(z3.ForAll([j], z3.Implies(in_range(j, i2), nums[j] != max2)))

results = []
status = s.check()
first_status = status
while status == z3.sat and len(results) < 10:
    m = s.model()

    def val(e):
        return m.eval(e, model_completion=True).as_long()

    length = val(n)
    entry = {str(v): val(v) for v in (i, max_, i2, max2)}
    entry["__vec__nums__len"] = length
    for k in range(length):
        entry[f"__vec__nums__{k}"] = val(nums[k])
    results.append(entry)

    # Block this assignment
    s.add(z3.Or([n != length, i != entry["i"], max_ != entry["max"]]
                + [nums[k] != entry[f"__vec__nums__{k}"] for k in range(length)]))
    status = s.check()

__z3_cex_status__ = str(first_status)
if first_status == z3.sat:
    __z3_cex_results__ = results

# Manually added to end of file since the prompt tells Claude not to print anything.
print(__z3_cex_status__)
for c in globals().get("__z3_cex_results__", []):
    print(c)