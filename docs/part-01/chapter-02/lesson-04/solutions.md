# Solutions · 2.4

## 1 · Basic

The payload type is $P(p.1)$. The pair with tag true and value false has a Boolean in its second slot. An arbitrary tag cannot be reduced to false.

## 2 · Intermediate

Send $(a,d)$ to the dependent pair $\langle a,d\rangle$ and send $p$ to the ordinary pair $(p.1,p.2)$. The first round trip projects the two supplied values. In the other direction, start with a constructed dependent pair and the same computation returns its components.

## 3 · Advanced

Application supplies $f(b):P(b)$ for the required second slot. Pairing gives a member of the sum. Projecting yields a term of $P((\mathsf{pack}\ f\ b).1)$, which computes to $P(b)$. The full pair equation follows by unfolding.

## Checked solution

```lean4
--8<-- "Part01/Chapter02/Lesson04/Solutions.lean"
```

[Exercises](exercises.md) · [Next section](../lesson-05/index.md)
