# 1.6 Inductive Data Types

## Learning objectives

Model simultaneous fields with a structure and alternatives with an inductive type. Construct values and use a match to access only the data present in a case.

**Starting point.** You need the branch syntax from [1.5](../lesson-05/index.md). A shipment is waiting or has been sent. A sent parcel has both a count and a handling flag. Should a waiting shipment need a fake count?

## Fields and alternatives

A **structure** groups named fields. A value of `Parcel` supplies a natural count and a Boolean flag, either `true` or `false`. A field projection such as `box.count` selects one field from a parcel.

An **inductive type** introduces constructors that describe how values can be formed. Here `Shipment.waiting` needs no parcel. By contrast, `Shipment.sent` takes a parcel and returns a shipment. To inspect a shipment, handle each constructor. Only the sent branch receives a parcel variable.

## Construct and inspect


```lean4
--8<-- "Part01/Chapter01/Lesson06/Examples.lean"
```

Lean knows the input of `shipped` must be a shipment, so it can resolve the abbreviated constructor `.sent`. That constructor expects a parcel, which tells Lean how to interpret the field names in braces. The match selects the second case and the projection returns 4. For any parcel $p$, reducing the same match leaves exactly `p.count`. The theorem is independent of its handling flag.

## A loss of information

A waiting shipment and a sent parcel with zero items both produce a count of zero. The inputs are different because their constructors differ. Storing only the count would erase the distinction. If later work needs to tell those situations apart, keep the shipment value.

**Takeaway.** Use fields for information that belongs together and constructors for alternative states. We will study why these forms support induction in a later chapter.

## Exercises

What input does `Shipment.sent` require? Which field controls the value of `shipped` on that case?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

Read [Structures and Records](https://lean-lang.org/theorem_proving_in_lean4/Structures-and-Records/) alongside [Inductive Types](https://lean-lang.org/theorem_proving_in_lean4/Inductive-Types/). [Chapter 02](../../chapter-02/index.md) develops their theoretical basis.

[Chapter overview](../index.md)
