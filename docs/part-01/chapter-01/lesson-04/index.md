# 1.4 Lambda Expressions and Function Application

## Learning objectives

Read arrow types, construct an anonymous function, and predict the result of a partially applied call.

**Starting point.** You need functions with named arguments. Suppose the same adjustment must run on two successive days. How can the program accept the adjustment as input?

## Functions can be inputs and outputs

Write $A(f,x)=f(f(x))$. The inner call must return a value acceptable to the outer call. Choosing `f : Nat → Nat` meets this requirement. In `applyTwice f x` the first argument is a function and the second is a number.

Lean groups function application to the left. `add 3 4` means `(add 3) 4`. Arrows group to the right. The type `Nat → Nat → Nat` means `Nat → (Nat → Nat)`. These conventions fit together: providing just the first argument produces a function waiting for the second.

## Name a rule or write it inline


```lean4
--8<-- "Part01/Chapter01/Lesson04/Examples.lean"
```

The lambda expression `fun n : Nat => n + 3` is a function without a declaration name. Its input is bound by `fun`. Substitution at 4 produces 7. Substitution at 7 produces 10. The same function can be supplied as `add 3` since its first parameter fixes the increment.

For an arbitrary $x$, the first application gives $x+3$ and the second gives $(x+3)+3$. The theorem uses this exact grouping so the proof needs only unfolding and substitution.

## Read parentheses as instructions

Passing `add 3` supplies a function. Passing `add 3 4` supplies the number 7, which cannot serve as the function argument. Another possible mistake is to double the output of one call. For $f(n)=n+3$ and $x=4$, that gives 14 rather than 10.

**Takeaway.** Before evaluating, count how many inputs each expression has already received.

## Exercises

What is the type of `add 5`? What result does it give at 2?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) covers lambda expressions. [Chapter 02](../../../part-01/chapter-02/index.md) will give formal typing rules.

[Chapter overview](../index.md)
