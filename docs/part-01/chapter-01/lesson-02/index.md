# 1.2 Definitions and Functions

## Learning objectives

Write a definition with explicit inputs and output, trace a call by substitution, and distinguish an implementation from a reusable theorem about it.

**Starting point.** Assume you can group arithmetic expressions. A shop charges two units per order plus the price of each item. Should an empty order cost anything?

## Turn a pricing rule into a function

Work in whole currency units and assume nonnegative prices and quantities. A function assigns one output to each allowed input. For price $p$ and quantity $n$, the rule is $T(p,n)=pn+2$. The fixed charge is outside the product because it occurs once per order. A free empty order would require a different rule.

In `def total (price : Nat) (units : Nat) : Nat` the first two annotations specify inputs. The last one specifies the result. The body after `:=` uses the parameter names. They have meaning within the definition. A caller supplies expressions in their place.

## Follow a call


```lean4
--8<-- "Part01/Chapter01/Lesson02/Examples.lean"
```

Application uses spaces. Substituting 3 for `price` and 4 for `units` yields $3·4+2=14$. The type `Nat → Nat → Nat` says that after receiving one natural number, the function can receive another and return a natural number. Section 1.4 explores the intermediate function.

For any price $p$, $T(p,0)=p·0+2=0+2=2$. Lean's multiplication computes at zero in its second argument. The definition therefore reduces to 2 even with the price unknown. The theorem records this boundary behavior.

## A test that distinguishes two formulas

A per-item surcharge gives $(p+2)n$. Both formulas agree when $n=1$. For $p=3,n=4$, the second charges 20. Equal results for one order can conceal different business rules.

**Takeaway.** Name each parameter, state the units and check a boundary input before trusting a model.

## Exercises

Predict `total 0 7` and explain the charge.

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) introduces function types. See [1.4](../lesson-04/index.md) for partially applied functions.

[Chapter overview](../index.md)
