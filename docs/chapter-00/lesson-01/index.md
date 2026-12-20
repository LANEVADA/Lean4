# 0.1 Mathematical Proofs and Formal Mathematics

## Learning objectives

Identify the domain and quantifier of a claim, separate testing from proof, and explain why a calculation with a variable can establish infinitely many cases.

**Starting point.** You need ordinary addition and equality. Imagine testing a calculator by entering 7 + 0. Its answer tells you something about that input. What would justify trusting the rule for a number you have never entered?

## From a pattern to a proposition

A **proposition** is a statement that can be asserted or denied. A **proof** gives a justification from specified assumptions, definitions and accepted rules of reasoning. An informal proof may leave routine steps to its reader. In formal mathematics the statement and its justification are expressed precisely enough for a checker to verify the steps.

Take the natural numbers $0,1,2,\ldots$. Our claim is

$$
\forall n \in \mathbb{N},\quad n+0=n.
$$

The symbol $\forall$ means “for every.” The name $n$ holds the same value throughout one instance of the equation. We must cover zero as well as every positive natural number.

**Paper derivation.** Natural addition can be defined by counting through the second argument. Adding zero takes no successor steps. Adding one more than $k$ takes the result of adding $k$ and advances once. Choose an arbitrary starting number $n$. In $n+0$ the first rule applies immediately, leaving $n$. Both sides now name the same number. No property specific to our choice of $n$ entered the argument, so we may conclude the universal statement.

## Read the checked example

Find the line starting with `theorem` first. The surrounding module and namespace lines let the project keep these names separate. The commands starting with `#` ask Lean for information.

```lean4
--8<-- "Chapter00/Lesson01/Examples.lean"
```

`Nat` is the type of natural numbers. The binder `(n : Nat)` asks for a proof valid with any such input. The colon after the binder introduces the claim. After `:= by`, the instruction `rfl` asks Lean to recognize the equality by computation and reflexivity. Lean's natural addition computes on its second argument, exactly the direction needed here.

Compare these two lines of output.

```text
7
rightZero 7 : 7 + 0 = 7
```

The first is a number returned by evaluation. In the second, the expression to the left of the colon is a proof obtained by applying the general theorem to 7. The expression to the right is its type, the equation it proves. The command `#check` displays that type. It does not prove a new theorem.

Try replacing 7 by 23 in both requests. Which line of the proof itself needs to change? None. The variable in the proof was arbitrary. This is how a single argument covers inputs you have never evaluated.

## Counterexample and misconception

Testing $n=0$ and $n=1$ also suggests $n^2=n$. At $n=2$ the two sides are 4 and 2. One counterexample refutes a universal claim. A finite list of successes alone cannot cover an infinite domain. Exhaustive testing can establish a finite claim if every case is covered and the test itself is justified.

**Takeaway.** Ask which step makes the choice of input arbitrary. Here it is the defining rule for addition at zero.

## Exercises

**1.** What evidence would ten more successful calculations add to the proof of right zero?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Introduction](https://lean-lang.org/theorem_proving_in_lean4/Introduction/) explains formal checking. [Chapter 03](../../part-01/chapter-03/index.md) develops quantifiers, and [Chapter 04](../../part-01/chapter-04/index.md) explains computational equality.

[Chapter overview](../index.md)
