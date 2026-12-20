# 1.5 Pattern Matching

## Learning objectives

Write an exhaustive match, identify the value bound by a pattern, and check a branch law with a variable.

**Starting point.** You need natural numbers and simple functions. A page selector should move back one page but stay at zero on the first page. What input distinctions matter?

## Split the domain

Every natural number has one of two forms: zero or the successor of a natural number. The successor of $k$ is $k+1$. Zero is never a successor, and a positive number has a unique predecessor. These facts allow a definition with two disjoint cases.

$$
P(n)=
\begin{cases}
0 & n=0,\\
k & n=k+1.
\end{cases}
$$

The second row names a smaller number without performing subtraction. The input itself reveals that number when the pattern matches.

## Follow the selected branch


```lean4
--8<-- "Part01/Chapter01/Lesson05/Examples.lean"
```

The expression following `match` is the value to examine. Each vertical bar starts a case. For 0 the first branch returns 0. For 4 the pattern `Nat.succ k` succeeds with $k=3$. The name `k` is available on that branch's right side. The theorem proves the successor law for every $k$ because the outer constructor is already known.

## Coverage and order

Leaving out zero would leave a legal input without a result. Lean checks coverage. A wildcard `_` can cover any remaining input, but placed first it would also capture every successor. A function returning zero in both cases would pass tests at 0 and 1. Input 2 exposes the error.

The exercise combines two branch laws with `∧`, meaning both must hold. To build such a proof, use angle brackets around two proofs separated by a comma. A proof of a rule for every input may be written as a function taking an arbitrary input to its proof. The logical rules appear in [Chapter 03](../../chapter-03/index.md).

**Takeaway.** List every input form, record its bound names and test a value that distinguishes the branches.

## Exercises

Which value is bound to `k` when matching 8 against `Nat.succ k`?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Induction and Recursion](https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/) includes pattern matching. Stop before recursive definitions if studying in sequence.

[Chapter overview](../index.md)
