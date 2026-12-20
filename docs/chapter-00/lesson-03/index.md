# 0.3 Lean 4 Architecture

## Learning objectives

Trace a declaration from text to a checked expression. Predict the different answers obtained by asking for a type, a value and a proof.

**Starting point.** You need only function notation. A counter advances one position each time a button is pressed. How can Lean both run the counter and check a claim about it?

## What happens to a declaration?

1. **Parsing** groups the written symbols into syntax. Parentheses determine whether a function receives one expression or only part of it.
2. **Elaboration** resolves names and notation, fills in omitted information and turns tactic instructions into proof terms. For example, a natural-number argument helps determine which addition is meant.
3. **Kernel checking** checks the elaborated declaration against its type using the existing environment of declarations. For a theorem this includes checking the proposed proof.
4. **Execution** serves a different purpose. Lean can compile executable definitions for evaluation. Asking for a computed answer does not add a theorem certifying the answer.

A **proof term** is the expression that justifies a proposition. Even when you write a tactic such as `rfl`, the kernel receives an expression to check. The compiler produces executable code. A type check can succeed without running the function.

## One function, three questions

Define $f(n)=n+1$ for natural numbers. On paper $f(4)=4+1=5$ by substitution and one successor step.

```lean4
--8<-- "Chapter00/Lesson03/Examples.lean"
```

Read `def` as introducing a name with a computational meaning. The first `Nat` describes the input and the second the output. The definition is named `next` inside this lesson.

| Request | Answer to look for |
| --- | --- |
| `#check next` | A function taking a natural number to a natural number |
| `#eval next 4` | The value 5 |
| `#print nextFour` | A proof of the equation, with reflexivity at its core |

For the proof, unfolding `next` exposes $4+1$. Both sides compute to the same numeral. The kernel can check this even if we remove the line requesting evaluation. Conversely, deleting the theorem leaves the evaluation intact. That experiment separates the two kinds of evidence.

## Counterexample and misconception

Consider a faulty counter that always returns 5. It passes the test at 4 and even satisfies the exact equation in `nextFour` if used in place of the definition there. At input 0 it returns 5 instead of 1. The kernel cannot infer the intended specification from the name “counter.” A theorem can be valid yet too weak for the engineering question.

**Takeaway.** Before trusting an output, identify which question Lean answered and how broad the statement is.

## Exercises

**1.** Which stage resolves an overloaded addition symbol? Which checks the finished proof?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Lean Language Reference, Elaboration and Compilation](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/) gives the technical account. Continue with [Chapter 01](../../part-01/chapter-01/index.md) for syntax and [Chapter 04](../../part-01/chapter-04/index.md) for the trusted components.

[Chapter overview](../index.md)
