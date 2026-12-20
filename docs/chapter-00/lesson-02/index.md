# 0.2 Theorem Provers and Proof Assistants

## Learning objectives

Read a proof state, choose a rule that matches the available evidence, and distinguish finding a proof from checking it.

**Starting point.** Assume only that equality means two names denote the same value. Three inventories give counts $a,b,c$. A colleague has verified that the first two counts agree and that the last two agree. Must you recount everything?

## Search, guidance and checking

A **theorem prover** is a system for establishing formal claims. An interactive **proof assistant** lets a person guide the construction, inspect intermediate goals and invoke automation. These categories overlap. Lean can check a proof you write directly or use a tactic, an instruction that helps construct a proof.

A **goal** is the proposition still to be proved. A **local context** records the objects and evidence available at that point. Here is our state in mathematical shorthand.

| Available | Meaning |
| --- | --- |
| $a,b,c$ | Three natural numbers |
| $h_{ab}:a=b$ | Evidence of the first comparison |
| $h_{bc}:b=c$ | Evidence of the second comparison |
| Goal $a=c$ | The comparison we need |

**Paper argument.** Replace $b$ by its equal $a$ in the second comparison. This yields $a=c$. The underlying rule is transitivity of equality. The argument is conditional. It tells us what follows if both comparisons are correct.

## A one-step interactive proof

```lean4
--8<-- "Chapter00/Lesson02/Examples.lean"
```

The two parenthesized hypotheses give names to evidence. After `by`, Lean already has those hypotheses in scope. `Eq.trans` is the established equality rule. Its first input proves equality from the start to the middle, and its second continues from the middle to the end. Lean infers all three endpoints from the proofs.

`exact` asks Lean to finish the current goal with the supplied expression. If the expression has the wrong type, the step fails. Inspect `#check Eq.trans` to locate the shared middle term. Ignore implicit parameters on a first reading.

## Check the fit of a rule

Read the application from the inside out. After the first input `hab`, the next comparison must start at $b$. Supplying `hbc` fills that gap and leaves the endpoints $a$ and $c$. Reversing the order would require the end of $b=c$ to match the start of $a=b$. The variables $c$ and $a$ are exactly the pair we are trying to relate.

This separates two jobs. You **find** a suitable order by inspecting the endpoints. Lean **checks** the expression you chose against the target. A search tactic could have suggested the same expression, but the checking step would still be required.

## Counterexample and misconception

Remove the second comparison. The values $a=b=2$ and $c=3$ satisfy the remaining premise and falsify the conclusion. No sound tactic can establish the unrestricted inference from that premise alone. Conversely, a tactic failing to find a proof does not show the goal is false. You may simply have supplied the comparisons in the wrong order.

**Takeaway.** Identify the goal and the evidence separately before choosing a command.

## Exercises

**1.** If $a=b$ and $b=c$, which endpoints must the proposed proof connect?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Propositions and Proofs](https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/) develops reasoning from assumptions. See [Chapter 03](../../part-01/chapter-03/index.md) for implication and [Chapter 04](../../part-01/chapter-04/index.md) for proof terms.

[Chapter overview](../index.md)
