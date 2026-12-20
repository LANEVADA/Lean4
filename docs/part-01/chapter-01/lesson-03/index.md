# 1.3 Types and Type Annotations

## Learning objectives

Choose between natural and integer arithmetic, annotate an expression and use a boundary case to check the meaning of an operation.

**Starting point.** You need subtraction and simple function definitions. A store has three units and receives orders for five. The warehouse asks how many remain. Accounting asks for the signed balance.

## Types determine which question you answer

A **type** specifies what kind of value an expression supplies. The expected type can help Lean choose an interpretation for a symbol. For natural numbers, subtraction stops at zero. For integers it can pass below zero. With nonnegative inputs $s,t$, the natural result corresponds to $\max(s-t,0)$ computed mathematically in the integers. The signed result is $s-t$.

A stock count cannot be negative in this model. A deficit can. Deciding which result to return is a specification decision you must make before choosing the type.

## Same notation, different operations


```lean4
--8<-- "Part01/Chapter01/Lesson03/Examples.lean"
```

The parameters in `remaining` make both operands natural numbers. The result for three minus five is 0. In `balance` the operands are integers and the result is $-2$. Numerals such as 3 can have either type here because the called function supplies the expected input type. The proof checks the signed result by computation.

To isolate the effect, compare the probes below in your editor. The parentheses fix the scope of each annotation.

```lean4
#eval (3 - 5 : Nat)
#eval (3 - 5 : Int)
```

## What an annotation cannot recover

Suppose you record only the natural result 0. It could have come from three orders against three units or five orders against three units. Converting that stored zero to an integer cannot recover which situation occurred. Choose signed arithmetic before subtracting if the deficit matters.

**Takeaway.** An annotation constrains interpretation. It cannot restore information already lost in a previous computation.

## Exercises

Which result type would you choose for the amount owed after overpayment if negative values represent credit?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Theorem Proving in Lean 4, Dependent Type Theory](https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/) discusses annotations. See [1.8](../lesson-08/index.md) for how expected types guide elaboration.

[Chapter overview](../index.md)
