import z3

# Counterexamples to induction for the find_max loop (InvFailEnd):
#     exists |j: int| 0 <= j < i ==> nums@[j] == max
#
# j is expanded over the valid indices of nums, 0..N-1. Over all of `int` this
# invariant is always true (j = -1 makes the implication vacuous), so its exact
# negation would be unsat.

N = 2  # concrete nums.len()
MAX_MODELS = 10

nums = z3.Array("nums", z3.IntSort(), z3.IntSort())  # Vec<i32>
max_ = z3.Int("max")  # i32
i = z3.Int("i")  # usize


def upper_bound(i, m):
    # forall |j: int| 0 <= j < i ==> nums@[j] <= max
    return z3.And([z3.Implies(z3.And(0 <= j, j < i), nums[j] <= m) for j in range(N)])


def attained(i, m):
    # exists |j: int| 0 <= j < i ==> nums@[j] == max
    return z3.Or([z3.Implies(z3.And(0 <= j, j < i), nums[j] == m) for j in range(N)])


solver = z3.Solver()

# Machine-integer ranges.
for v in [nums[k] for k in range(N)] + [max_]:
    solver.add(-(2**31) <= v, v <= 2**31 - 1)
solver.add(0 <= i, i <= 2**64 - 1)

# Start of the loop body: the loop condition and every written invariant hold.
solver.add(i < N)
solver.add(i >= 1, i <= N, upper_bound(i, max_), attained(i, max_))

# Loop body.
max_next = z3.If(nums[i] > max_, nums[i], max_)
i_next = i + 1

# End of the loop body: the target invariant fails.
solver.add(z3.Not(attained(i_next, max_next)))

__z3_cex_status__ = str(solver.check())  # "sat", "unsat" or "unknown"

# Values at the start of the loop body.
state = {f"__vec__nums__{k}": nums[k] for k in range(N)}
state.update({"max": max_, "i": i})

# List small values only. The status is already decided, so this affects which
# models are shown and nothing else.
solver.add([z3.And(0 <= v, v <= 3) for v in state.values()])

results = []
while len(results) < MAX_MODELS and solver.check() == z3.sat:
    model = solver.model()
    values = {
        name: model.eval(v, model_completion=True).as_long()
        for name, v in state.items()
    }
    results.append({**values, "__vec__nums__len": N})
    solver.add(z3.Or([v != values[name] for name, v in state.items()]))

if results:
    __z3_cex_results__ = results

# Manually added to end of file since the prompt tells Claude not to print anything.
print(__z3_cex_status__)
for c in globals().get("__z3_cex_results__", []):
    print(c)