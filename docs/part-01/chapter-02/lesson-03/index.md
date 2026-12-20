# 2.3 Π-types and Dependent Functions

## Learning objectives

Derive the dependent function rules by allowing an output type to mention its input. Compute the type of an application before evaluating the function.

**Starting point.** Use context extension and substitution from [2.2](../lesson-02/index.md). The tag family specifies what is allowed. We now want a default payload for every possible tag.

## From one open term to a dependent function

Suppose $x:A$ is arbitrary and you have constructed $t:B(x)$. Closing the term over $x$ gives $\lambda x.\,t$. In a simple arrow $A\to B(x)$, the $x$ inside the codomain would escape its scope. We must bind it in the type too. Write $\Pi_{x:A} B(x)$, the **dependent product**.

In a set interpretation a member is a function selecting an element of each fiber. For a Boolean index this amounts to two choices, one natural number and one Boolean in our example. If any required fiber is empty, no such total selection exists. When the index type is empty there are no choices to supply, and the empty function suffices in the set interpretation.

## The four rules

For now keep all data types in one universe. Section 2.6 makes the levels explicit.

$$
\frac{\Gamma\vdash A\;\mathsf{type}\qquad\Gamma,x:A\vdash B(x)\;\mathsf{type}}
     {\Gamma\vdash\Pi_{x:A}B(x)\;\mathsf{type}}
\quad\text{formation}
$$

The family need only be well formed with a hypothetical index. Introduction packages a uniform construction for that same index. We assume the types in the remaining rules have been formed.

$$
\frac{\Gamma,x:A\vdash t:B(x)}
     {\Gamma\vdash\lambda x:A.\,t:\Pi_{x:A}B(x)}
\quad\text{introduction}
$$

Elimination must specify which fiber the caller receives. Substituting the supplied argument into the codomain gives the only result type promised by the function.

$$
\frac{\Gamma\vdash f:\Pi_{x:A}B(x)\qquad\Gamma\vdash a:A}
     {\Gamma\vdash f\,a:B(a)}
\quad\text{elimination}
$$

When the function is a lambda, the computation rule is
$(\lambda x:A.\,t)\,a\equiv t[a/x]:B(a)$.
The substitution principle from 2.2 explains why the reduced term still has the required type. Applying an unknown function gives a type even when the value cannot be computed.

## Deriving the default selector

A case split on $b$ refines the expected type in each branch. In the false branch we need a natural number, so 7 works. In the true branch we need a Boolean, so true works. Let $d(b)$ denote this case expression. Then

$$
\frac{
 \frac{b:\mathrm{Bool}\vdash d(b):P(b)}
      {\vdash\lambda b.\,d(b):\Pi_{b:\mathrm{Bool}}P(b)}
 \qquad\vdash\mathsf{false}:\mathrm{Bool}
}{\vdash(\lambda b.\,d(b))\,\mathsf{false}:P(\mathsf{false})}.
$$

The result type computes to $\mathrm{Nat}$. The value first reduces to $d(\mathsf{false})$ by β and then to 7 by the case rule. These are separate computations.

## Lean syntax and the constant family


```lean4
--8<-- "Part01/Chapter02/Lesson03/Examples.lean"
```

Lean writes the Π binder as `(b : Bool) → Payload b` or `∀ b : Bool, Payload b`. The second spelling also works for data-valued families. In this environment `Pi` is not a type constructor that you apply by name. The binder itself forms the type. `atTag` expresses elimination, and `chosen` checks both computation steps.

Take $B(x)\equiv C$ for a fixed type $C$. Then $B(a)$ is always $C$. Formation, abstraction, application and β reduce to the ordinary arrow rules. This is the precise sense in which $A\to C$ is a special case of Π.

**Common mistake.** Returning 7 in both branches would give the wrong fiber at true. A uniform construction may inspect its argument and produce different kinds of values.

## Exercises

For $f:\Pi_b P(b)$, state the types of $f\,\mathsf{true}$ and $f\,\mathsf{false}$ without assuming that $f$ is the default selector.

[Practice all three levels](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Lean Language Reference, Functions](https://lean-lang.org/doc/reference/latest/The-Type-System/Functions/) describes the binder and its application. Compare with [2.1](../lesson-01/index.md).

[Chapter overview](../index.md)
