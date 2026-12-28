# ExVerus Figure 1 Reproduction

## What this is

This is a reproduction of Figure 1 from [ExVerus: Verus Proof Repair via Counterexample Reasoning](https://arxiv.org/abs/2603.25810) (Yang et al., 2026). ExVerus is a framework for LLMs to repair incorrect proofs.

A [Verus-compiled Z3 query](Results/Z3_excerpt.md) is lossy, and [Z3 output](Results/Z3_excerpt.md) often fails to provide concrete counterexamples which show a [proof is incorrect](Proofs/buggy.rs). This makes it more difficult for an LLM to reason about proof code. ExVerus' solution is to have an LLM, based on the original code and Verus' feedback, create a [targeted Z3 python script](Synthesized_Scripts) that outputs [clearly understandable counterexamples](Results/Model_Outputs). The LLM can then use these counterexamples to get a better understanding of the proof and where it goes wrong in order to successfully [repair the proof](Proofs/fixed.rs).

Figure 1 demonstrates the superiority of ExVerus over Verus when it comes to figuring out why a proof went wrong. The figure has 2 paths split into 3 sections. The first section, on the left, shows the [error Verus catches](Results/Verus_Errors.md) in the invariant of the [buggy file](Proofs/buggy.rs). The second section, in the middle, contrasts the ExVerus path's Z3 python script (a clear, short, adaptive, source-level translation) with the Verus path's Verus-compiled SMT query (lossy, long, convoluted). The third section, on the right, contrasts the ExVerus path's output (clear and concise counterexamples) with the Verus path's output (no counterexamples, meaningless values, long, convoluted).

## What I found

In accordance with the figure, [Verus flags](Results/Verus_Errors.md) [the incorrect proof](Proofs/buggy.rs). Also in accordance with the figure, the [Verus-compiled Z3 query and the Z3 output](Results/Z3_excerpt.md) are not very useful at all. 

| Model | First try | After one retry |
|---|---|---|
| [Haiku 5.5 low](Results/Model_Outputs/Haiku-5.5-low.md) | `unsat` | Declined |
| [Sonnet 5.6 low](Results/Model_Outputs/Sonnet-5.6-low.md) | 10 counterexamples | Not needed |
| [Opus 5.6 low](Results/Model_Outputs/Opus-5.6-low.md) | `unsat` | 10 counterexamples |
| [Opus 5.6 max](Results/Model_Outputs/Opus-5.6-max.md) | 10 counterexamples | Not needed |

Haiku 5.5 low and Opus 5.6 low got 'unsat' at first because the invariant, when directly translated, is vacuously true (Verus only flags the error because it doesn't think to check values where the antecedent is false). Sonnet 5.6 low changes ==> to && in order to produce counterexamples. Opus 5.6 low, after being [reprompted to do so](Prompts/Retry_Prompt.md), does so as well. Opus 5.6 max instead kept ==> and simply restricted the values of j to force counterexamples (interestingly, staying more true to what the prompt requested than all the other Claude models, producing a more faithful translation than Opus low and Sonnet low while still finding a way to produce counterexamples). Haiku 5.5 flat out rejected the request to produce counterexamples, arguing that the discrepancy could be from the original code being different from what was in the prompt (the only suggestion it gave) and that changing constraints would be misleading. 

Every model knew why a direct translation wouldn't produce counterexamples, and every model except Haiku 5.5 recognized why Verus rejected the proof anyway. Every model except Haiku 5.5 also, even before [being prompted to fix the proof](Prompts/Repair_Prompt.md), recognized what the errors in the invariant and the postcondition were (both contained vacuously true statements because they both had exists statements that connected two conditions with an implication instead of an and operator), and [suggested the correct fixes](Proofs/fixed.rs). Since Haiku failed to produce counterexamples to put in the repair prompt, I didn't give it the repair prompt. The other 3 models produced nearly identical files which all pass Verus. Notably, all 3 models left the postcondition alone as requested while still flagging that it's likely not the desired spec.

To demonstrate the issue with the spec, I wrote a [program](Proofs/wrong_but_passes.rs) that clearly isn't correct (it always returns `i32::MAX`) but still passes Verus verification with the incorrect spec. This wasn't trivial; Verus won't look at out-of-bounds indexes (which are the integers where the vacuous statement is necessarily true) unless you nudge it to do so. Rust either doesn't compile or panics when you try to access an out-of-bounds index in exec code, so I nudged it through proof code.

## How I ran it

- I ran each model once per setting in the Claude Code desktop app.
- Verus 0.2026.12.13
- z3-solver 5.5.0
- [Prompts I used](Prompts)
- Commands I used:
  - From the main folder:
    - `verus Proofs/buggy.rs`
    - `verus Proofs/fixed.rs`
    - `verus Proofs/wrong_but_passes.rs`
    - `uv run --with z3-solver==5.5.0 python Synthesized_Scripts/Haiku-5.5-low.py`
    - `uv run --with z3-solver==5.5.0 python Synthesized_Scripts/Sonnet-5.6-low.py`
    - `uv run --with z3-solver==5.5.0 python Synthesized_Scripts/Opus-5.6-low-1.py`
    - `uv run --with z3-solver==5.5.0 python Synthesized_Scripts/Opus-5.6-low-2.py`
    - `uv run --with z3-solver==5.5.0 python Synthesized_Scripts/Opus-5.6-max.py`
  - From inside `Raw_Verus_Output`:
    - `verus --log-all ../Proofs/buggy.rs`
    - `~/.verus/current/z3 .verus-log/root.smt2 > z3_output.txt`