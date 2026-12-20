# 2.8 Type Inference and Typing Judgments

## Learning objectives

Separate typing from type inference, reconstruct implicit arguments by solving constraints and use a typing derivation to diagnose a mismatch.

**Starting point.** Review the selector `choose` in [2.3](../lesson-03/index.md). Its result type changes with its argument. How can a short Lean call know which type to return without a written family?

## A relation and a procedure

The judgment $\Gamma\vdash t:T$ records a relationship between a context, a term and a type. It does not prescribe a unique search procedure. A derivation justifies the relationship once the relevant expressions are known. **Inference** tries to discover missing types. **Elaboration** takes surface syntax, possibly with missing information, and constructs a more explicit expression.

It helps to distinguish two directions, using pedagogical notation:

- $\Gamma\vdash e\Rightarrow T$ reads “synthesize a type for $e$.”
- $\Gamma\vdash e\Leftarrow T$ reads “check $e$ against an expected type $T$.”

These arrows describe the direction of information flow. They are not Lean function arrows or new connectives. The rules below model a small fragment of elaboration.

## Use the information you have

A declared variable synthesizes its type by lookup. For application, first discover a dependent function type and check the argument against its domain.

$$
\frac{\Gamma\vdash f\Rightarrow\Pi_{x:A}B(x)\quad\Gamma\vdash a\Leftarrow A}
     {\Gamma\vdash f\,a\Rightarrow B(a)}.
$$

For a lambda, information can flow the other way:

$$
\frac{\Gamma,x:A\vdash e\Leftarrow B(x)}
     {\Gamma\vdash\lambda x.\,e\Leftarrow\Pi_{x:A}B(x)}.
$$

To check $\lambda x.\,x$ against $\mathrm{Nat}\to\mathrm{Nat}$, extend by $x:\mathrm{Nat}$. Lookup synthesizes the required natural type for the body. Close the binder. No annotation on $x$ is necessary with this expected type. Without any expected type, the body alone gives no reason to prefer natural numbers over Booleans.

A bridge from synthesis to checking uses conversion: if $e$ synthesizes $S$ and $S\equiv T$, the expression checks against $T$. For example $P(\mathsf{true})$ converts to $\mathrm{Bool}$. This bridge uses computation, not arbitrary mathematical facts.

## Solve a dependent application

The function `specialize` takes implicit $A$ and $B$, an explicit selector $f:\Pi_{x:A}B(x)$ and an index $a:A$. It returns $f(a):B(a)$. For `specialize choose true`, introduce temporary unknowns $?A$ and $?B$ for the omitted arguments. Such unknowns are called **metavariables**. They stand for expressions to be determined during elaboration.

1. The supplied selector has type $\Pi_{b:\mathrm{Bool}}P(b)$. Match it against $\Pi_{x:{?A}}\,{?B}(x)$.
2. The domains agree when $?A=\mathrm{Bool}$. Under a fresh Boolean variable $x$, the constraint on the bodies is solved by $?B=P$.
3. The second argument true checks against the inferred domain. Substituting it yields $P(\mathsf{true})$, convertible to $\mathrm{Bool}$.

These steps reconstruct a solution to the constraints. Lean may postpone some constraints or solve them in a different order. Its actual elaborator also handles notation, coercions and instance search, beyond this teaching model.

## Compare explicit and inferred forms


```lean4
--8<-- "Part01/Chapter02/Lesson08/Examples.lean"
```

`@specialize` exposes the ordinarily hidden arguments. The equality in `explicitCall` is reflexive because both calls elaborate to compatible terms. The printed type of the annotated false call can still be `Payload false`. Checking against `Nat` succeeds by conversion even if the printer keeps the family expression.

The pair literal is another example of inward information flow. The expected type `Sigma Payload` selects the pair constructor. The first component true fixes the second component's type to `Payload true`, so false fits.

**Common mistake.** An elaboration failure does not establish that the mathematics is impossible. A missing annotation can leave the family unknown. But supplying `Nat` as the expected result for the true call would conflict with the Boolean fiber. No amount of renaming bound variables makes those types convertible.

**Takeaway.** Inspect the context, write the function type, substitute the actual argument and only then compare the expected result. That sequence connects a surface error message to a typing derivation.

## Exercises

What result type does `specialize choose false` synthesize? What does it compute to?

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Lean Language Reference, Elaboration and Compilation](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/) describes the implementation. [Chapter 04](../../chapter-04/index.md) will revisit the boundary between elaboration and checking.

[Chapter overview](../index.md)
