# 0.6 First Formal Definitions and Theorems

## Learning objectives

Define a function with an explicit domain and codomain, distinguish its definition from a theorem about it, and prove that it preserves equality of inputs.

**Starting point.** You need addition and substitution of equals. Suppose a packing machine makes two identical trays of $n$ items. A count of six when $n=3$ is useful evidence. What should a specification say for every input?

## Decide what the function means

Model the size of one tray by a natural number, allowing zero. Both trays have exactly that size. Define

$$
D : \mathbb{N} \to \mathbb{N}, \qquad D(n)=n+n.
$$

A definition fixes the meaning of a new name. It lets us replace an application by its defining expression. A theorem asserts a proposition and must supply evidence. Here are two different specifications to check.

**Boundary case.** By definition $D(0)=0+0$. Addition of zero leaves the first input unchanged, so $D(0)=0$.

**Consistency.** For arbitrary natural numbers $a,b$, assume $a=b$. Expanding the definition gives

$$
D(a)=a+a=b+a=b+b=D(b).
$$

The two middle steps substitute the assumed equality once in each position. More generally, applying the same function to equal inputs gives equal outputs. This principle is called **congruence**.

## Compare the formal arguments

```lean4
--8<-- "Chapter00/Lesson06/Examples.lean"
```

The annotation after the parameter of `twice` specifies the result type. The evaluator displays 6 for the chosen input. The declaration `twiceZero` instead proves a boundary equation by computation. In `twiceEqual`, `congrArg twice h` applies congruence to the whole function, packaging both substitutions into one step. It does not appeal to a Mathlib theorem about doubling.

## Counterexample and misconception

Do the boundary and consistency theorems characterize doubling uniquely? Consider $Z(n)=0$ for every natural input. It sends zero to zero and sends equal inputs to equal outputs. Yet $Z(3)=0$ while $D(3)=6$. The two proved properties are necessary consequences of the intended definition, but together they are too weak to identify it.

The converse of congruence also needs care. From $Z(1)=Z(2)$ we cannot infer $1=2$. A function that permits this reverse inference for every pair is called injective. We have made no such claim in the checked example.

## Strengthen the specification

Suppose another team supplies a candidate function $F$. A direct specification of the tray count is $F(n)=n+n$ for every natural number $n$. Unlike the two earlier properties, this fixes the answer at every input. The constant-zero counter fails already at $n=1$. For our implementation, unfold `twice n` once and the goal becomes $n+n=n+n$. That is the entire proof of `twiceSpec` in the example above.

This argument checks the model. It cannot determine whether the two physical trays actually hold equal counts. That assumption came from the problem description.

**Takeaway.** Write down what the function computes, what each proof guarantees, and a wrong implementation that would still pass a weak test.

## Exercises

**1.** Calculate $D(D(2))$ by expanding definitions. Which part is evaluation?

[Work through all three problems](exercises.md) · [Check your solutions](solutions.md)

## References and further reading

[Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) gives further examples of functions. [Chapter 01](../../part-01/chapter-01/index.md) develops definitions, [Chapter 02](../../part-01/chapter-02/index.md) studies types, and [Chapter 04](../../part-01/chapter-04/index.md) explains equality.

[Chapter overview](../index.md)
