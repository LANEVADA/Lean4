# 1.7 Namespaces and Modules

## Learning objectives

Resolve a short name, control the scope of an opening and import a local declaration from a second file.

**Starting point.** You need named definitions and a configured checkout. Two packaging teams both call a function “capacity.” One team counts groups of six and the other groups of twelve.

## Two distinct problems

A **namespace** contributes a prefix to declaration names. Within the lesson namespace, `Boxes.capacity` and `Crates.capacity` can coexist. A **module** groups declarations in a source file and determines what another file can import. One file can contain several namespaces. Another file can reopen an existing namespace.

## A local name experiment


```lean4
--8<-- "Part01/Chapter01/Lesson07/Examples.lean"
```

With two boxes the result is $2·6=12$. The evaluation inside `open Crates in` prints $2·12=24$. That opening applies only to the following command. The theorem uses the box name explicitly, so its meaning remains clear.

Inside the lesson namespace, try asking for the unqualified `capacity` after the scoped opening ends. The two declarations still exist, but neither short name is available there. Opening both namespaces indiscriminately risks ambiguity when the argument types also agree.

## Use a second file

First build `lake build Lean4Academy.Part01.Chapter01.Lesson07.Examples`. Save the following in a fresh scratch file at the repository root and run `lake env lean Scratch.lean`.

```lean4
import Lean4Academy.Part01.Chapter01.Lesson07.Examples
open Lean4Academy.Part01.Chapter01.Lesson07
#check Boxes.capacity
#eval Crates.capacity 3
```

Expect a function from natural numbers to natural numbers and the number 36. The import brings in the module's public declarations. Opening the lesson namespace makes the shorter qualified names usable. Merely opening a namespace cannot load a missing module.

**Takeaway.** For an unknown name, check the import, the exported declaration and the namespace prefix in that order.

## Exercises

Which name gives the capacity of two crates, and what is its result?

[All three exercises](exercises.md) · [Worked solutions](solutions.md)

## References and further reading

[Lean Language Reference, Source Files and Modules](https://lean-lang.org/doc/reference/latest/Source-Files-and-Modules/) describes imports and visibility. Revisit [0.4](../../../chapter-00/lesson-04/index.md) for the role of Lake.

[Chapter overview](../index.md)
