# Solutions · 1.6

**1.** It requires a parcel. On the sent branch only the count field controls the output.

**2.** Two parcels may each contain four items, one fragile and one ordinary. Their counts agree while their flags differ.

**3.** The waiting branch has no parcel to inspect. The sent branch binds a parcel and reads its flag. The paired proof checks the first result and the second result for an arbitrary parcel by reduction.

## Checked solution

```lean4
--8<-- "Part01/Chapter01/Lesson06/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-07/index.md)
