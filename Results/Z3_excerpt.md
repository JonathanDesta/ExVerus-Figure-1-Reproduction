# What the Invariant Turned Into in the Verus-Log (an excerpt of the [full Verus log](../Raw_Verus_Output/.verus-log/root.smt2))

## Command:
grep -m2 -A20 'exists ((j\$ Poly))' .verus-log/root.smt2 | tail -21

## Output:
```
                        (exists ((j$ Poly)) (!
                          (and
                           (has_type j$ INT)
                           (=>
                            (let
                             ((tmp%%$ 0))
                             (let
                              ((tmp%%$4 (%I j$)))
                              (let
                               ((tmp%%$5 i@1))
                               (and
                                (<= tmp%%$ tmp%%$4)
                                (< tmp%%$4 tmp%%$5)
                            ))))
                            (= (%I (vstd!t%seq.t%Seq.index.? $ (SINT 32) (vstd!t%view.t%View.view.? $ (TYPE%alloc!t%vec.t%Vec.
                                 $ (SINT 32) $ TYPE%alloc!t%alloc.t%Global.
                                ) (Poly%alloc!t%vec.t%Vec<t%i32./alloc!t%alloc.t%Global.>. nums!)
                               ) j$
                              )
                             ) max@1
                          )))
```


# Z3's Answer (an excerpt of the [full Z3 output](../Raw_Verus_Output/z3_output.txt))

## Command:
grep -A1 -E '^unknown|define-fun (i|max)@' z3_output.txt | grep -v '^--' | head -10

## Output:
```
unknown
(:reason-unknown "(incomplete quantifiers)")
  (define-fun i@0 () Int
    239)
  (define-fun max@1 () Int
    (- 2147483112))
  (define-fun i@1 () Int
    240)
  (define-fun max@0 () Int
    (- 2147483112))
```

# Takeaway
The Verus-compiled invariant is not easily translatable into source code, and Z3's answer ("unknown", caused by how the exists quantifier in the invariant is treated) isn't as helpful in correcting the proof as a counterexample would be.  
