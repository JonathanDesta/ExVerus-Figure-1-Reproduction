import z3

# Faithful encoding of the "invariant not satisfied at end of loop body" check
# for the `exists |j| 0 <= j < i ==> nums@[j] == max` invariant of find_max.
#
# Types:
#   nums: Vec<i32>  -> len: usize (L), elements: Array Int->Int, each in i32 range for j < L
#   i:    usize (inferred from `i < nums.len()`)
#   max:  i32

I32_MIN, I32_MAX = -(2**31), 2**31 - 1
U64_MAX = 2**64 - 1

L = z3.Int("nums_len")
nums = z3.Array("nums", z3.IntSort(), z3.IntSort())
i = z3.Int("i")
mx = z3.Int("max")
j = z3.Int("j")


def nums_at(k):
    return z3.Select(nums, k)


def type_domain():
    cs = [
        z3.And(0 <= L, L <= U64_MAX),
        z3.And(0 <= i, i <= U64_MAX),
        z3.And(I32_MIN <= mx, mx <= I32_MAX),
        z3.ForAll([j], z3.Implies(z3.And(0 <= j, j < L),
                                  z3.And(I32_MIN <= nums_at(j), nums_at(j) <= I32_MAX))),
    ]
    return cs


def invariants(i_, mx_):
    # Verus invariants, written as stated (exists/forall bodies use ==>)
    j_ = z3.Int("j_inv")
    return [
        i_ >= 1,
        i_ <= L,
        z3.ForAll([j_], z3.Implies(z3.And(0 <= j_, j_ < i_), nums_at(j_) <= mx_)),
        z3.Exists([j_], z3.Implies(z3.And(0 <= j_, j_ < i_), nums_at(j_) == mx_)),
    ]


# Pre-loop-body state: loop condition holds, invariants hold.
pre = type_domain() + [i < L] + invariants(i, mx)

# Loop body: if nums[i] > max { max = nums[i] }; i += 1
mx_after = z3.If(nums_at(i) > mx, nums_at(i), mx)
i_after = i + 1

# Target: the exists-invariant at end of body must hold; we search for a violation.
target_ok = invariants(i_after, mx_after)[3]   # the exists invariant
violation = z3.Not(target_ok)


def collect_model(m):
    out = {}
    L_val = m.eval(L, model_completion=True).as_long()
    out["nums_len"] = L_val
    out["i"] = m.eval(i, model_completion=True).as_long()
    out["max"] = m.eval(mx, model_completion=True).as_long()
    if L_val <= 16:
        for k in range(L_val):
            out[f"__vec__nums__{k}"] = m.eval(nums_at(k), model_completion=True).as_long()
        out["__vec__nums__len"] = L_val
    return out


def block_clause(m):
    parts = [L != m.eval(L, model_completion=True),
             i != m.eval(i, model_completion=True),
             mx != m.eval(mx, model_completion=True)]
    L_val = m.eval(L, model_completion=True).as_long()
    if L_val <= 16:
        for k in range(L_val):
            parts.append(nums_at(k) != m.eval(nums_at(k), model_completion=True))
    return z3.Or(parts)


solver = z3.Solver()
solver.set("timeout", 20000)
solver.add(pre)
solver.add(violation)

models = []
status = None
for _ in range(10):
    r = solver.check()
    if r == z3.sat:
        m = solver.model()
        models.append(collect_model(m))
        solver.add(block_clause(m))
        status = "sat"
    elif r == z3.unsat:
        status = "unsat" if not models else "sat"
        break
    else:
        status = "unknown" if not models else "sat"
        break

__z3_cex_status__ = status
if status == "sat":
    __z3_cex_results__ = models
else:
    __z3_cex_result__ = (
        "No counterexample: the exists-invariant is encoded with the written "
        "implication form, `exists j. (0 <= j < i ==> nums[j] == max)`, which is "
        "satisfied by any j outside [0, i) (e.g. j = -1), so it is valid and the "
        "end-of-body violation is unsatisfiable."
    )

# Manually added to end of file since the prompt tells Claude not to print anything.
print(__z3_cex_status__)
for c in globals().get("__z3_cex_results__", []):
    print(c)