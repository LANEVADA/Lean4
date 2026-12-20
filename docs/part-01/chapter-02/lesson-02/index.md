# 2.2 Dependent Types

## Learning objectives

Form a context in dependency order, specialize a family by substitution and distinguish a type from a value in that type.

**Starting point.** You know the variable and application rules of [2.1](../lesson-01/index.md). A message starts with a Boolean tag. A false tag announces a count and a true tag announces a flag. How can the format rule be visible in the type?

## Why the simple arrow falls short

A function $\mathrm{Bool}\to\mathrm{Nat}$ always returns a natural number. A simple language extended with a sum could encode either a number or a flag, but that result type alone would allow a number even when the input tag was true. We want the result type itself to record the connection.

A **type family** over $A$ assigns a type $B(a)$ to each $a:A$. Think of $B(a)$ as a set of admissible values at that index, called the **fiber**. For our format let

$$
P(\mathsf{false})\equiv\mathrm{Nat},\qquad
P(\mathsf{true})\equiv\mathrm{Bool}.
$$

We use $\equiv$ for definitional equality, equality recognized through computation in this example. We can give a rule selecting a type before giving any value of that type. $P$ is the family, $P(\mathsf{false})$ is one type, and 7 is one element of that type.

## Contexts now carry dependencies

Allow types to contain terms. Alongside typing we need a judgment $\Gamma\;\mathsf{ctx}$ asserting that the context is well formed. Start with the empty context and extend only with a type already meaningful in the prefix.

$$
\frac{}{\cdot\;\mathsf{ctx}}
\qquad
\frac{\Gamma\;\mathsf{ctx}\quad\Gamma\vdash A\;\mathsf{type}}
     {\Gamma,x:A\;\mathsf{ctx}}\quad(x\text{ fresh})
$$

Assume $P$ is declared globally. The ordering of the following construction is forced:

1. Since $\mathrm{Bool}$ is a type, extend the empty context by $b:\mathrm{Bool}$.
2. Use the variable judgment for $b$ to obtain $b:\mathrm{Bool}\vdash P(b)\;\mathsf{type}$ by family application.
3. Extend once more by $x:P(b)$. Now $b:\mathrm{Bool},x:P(b)\vdash x:P(b)$.

Swapping the entries would leave $b$ out of scope when checking $P(b)$. Adding an unused fresh declaration at the end preserves earlier judgments. This is **weakening**. Removing an earlier declaration is unsafe when a later type still mentions it.

## Substitution acts on both sides of the colon

For clarity take the substituted variable to be the last declaration.

$$
\frac{\Gamma,x:A\vdash t:B(x)\quad\Gamma\vdash a:A}
     {\Gamma\vdash t[a/x]:B(a)}
$$

This is a structural substitution principle. If later declarations depend on $x$, substitute through their types too. For example, fixing $b$ to false in the context above leaves $x:P(\mathsf{false})$, hence $x:\mathrm{Nat}$. The conversion rule makes this final step precise:

$$
\frac{\Gamma\vdash t:T\quad\Gamma\vdash T\equiv U\quad\Gamma\vdash U\;\mathsf{type}}
     {\Gamma\vdash t:U}.
$$

With an unknown $b$, neither branch of $P$ can be selected just by unfolding it. A term of $P(b)$ cannot generally be used as a number.

## A type-valued program


```lean4
--8<-- "Part01/Chapter02/Lesson02/Examples.lean"
```

`Payload` computes a type by matching the tag. Inside the section the variables reproduce the ordered context. The identity lambda leaves `x` in the same fiber. For the count we annotate 7 as `Nat` before checking it against `Payload false`. This makes the intended interpretation of the numeral explicit. The equation is then reflexive after computation.

**Common mistake.** A tag can be false while its associated count is any natural number. The index selects a type, not a unique inhabitant. A rule choosing one inhabitant for each index needs a further construction.

## Exercises

Classify $P$, $P(\mathsf{true})$ and $\mathsf{false}$ in the judgment $\mathsf{false}:P(\mathsf{true})$.

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) introduces types as arguments and values. Review [1.5](../../chapter-01/lesson-05/index.md) for the two branches of a match.

[Chapter overview](../index.md)
