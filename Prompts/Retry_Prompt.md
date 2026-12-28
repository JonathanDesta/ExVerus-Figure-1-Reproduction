### Reprompts AI if their output prints "unsat" (unsatisfiable---no counterexample).
### Taken from ExVerus' repo.
### Prompt:
```
Previous attempt failed with error:
Z3 script reported UNSAT/unsatisfiable (no counterexample)

Please adjust the constraints to make the failing condition satisfiable (prefer minimal constraints). Ensure type ranges and vector modeling are respected, then resend ONLY the corrected Python code.
```