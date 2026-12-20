# Chapter 00 · Test solutions

1. For every natural number $n$, the result must equal $n+n$. At 100 the program produces 0 instead of 200. The tests establish agreement on 0 through 99 only.
2. Symmetry gives $b=c$. Transitivity with $a=b$ gives $a=c$. If $a=b=1$ and $c=2$, the first comparison holds and the conclusion fails.
3. Investigate elaboration, including the scope of names and imported declarations. An observed value says nothing by itself about arbitrary inputs. State the general proposition and supply a kernel-checked proof under the intended assumptions.
4. Compare the resolved Mathlib commits in the manifests and the output of `git -C .lake/packages/mathlib rev-parse HEAD` on both machines. Lake manages builds. Elan selects the toolchain.
5. Use `lake env lean Lean4Academy/Chapter00/Lesson05/Examples.lean` and `lake build Lean4Academy.Chapter00.Lesson05.Examples`. A missing module prevents the import from completing. A proof direction error can show both the supplied and expected equalities after the imports succeed.
6. **6A.** From item 2 we have $a=c$. Substitution gives $a+a=c+c$. In the checked solution, `have` names an intermediate proof. The final step applies congruence to the function from 0.6.

**6B.** Two trays contribute $n+n$. The spare is added once, so the total is $(n+n)+1$. Empty trays still ship with one spare. For three items per tray the total is seven. Adding a spare to each tray would give two at zero and eight at three. Either input exposes that mistake, but a different implementation might agree at both inputs and fail elsewhere.

For arbitrary $n$, unfold `packWithSpare` to obtain `twice n + 1`. Unfolding `twice` gives precisely the specified expression. Reflexivity closes the equality. Both proofs below should report no axiom dependencies.

```lean4
--8<-- "Chapter00/TestSolution.lean"
```

**Self-assessment.** Require a justification for every answer, compiling proofs of both exact targets and an explanation of each dependency report. A different proof can be correct. Compare the assumptions it uses with the ones above. A passing build alone cannot assess the written answers.

[Return to the test](test.md) · [Chapter overview](index.md)
