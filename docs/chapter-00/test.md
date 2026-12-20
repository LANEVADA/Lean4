# Chapter 00 · Mastery test

Work without the answer key. Keep your written reasoning and Lean output. Revisit the indicated section for any answer you cannot justify, then repeat that item with fresh inputs. Complete all six items, including both parts of item 6, and the section exercises before advancing.

1. **Scope (0.1).** A program returns $n+n$ for every input below 100 and returns zero otherwise. It passes 100 tests starting at zero. State the intended universal property, give a counterexample and explain what the tests establish.
2. **Context (0.2).** Given $a=b$ and $c=b$, write the intermediate equality needed to relate $a$ to $c$. Show why the second hypothesis cannot simply be discarded.
3. **Architecture (0.3).** A file parses, but Lean cannot resolve a name. Which stage would you investigate first? If a program then prints 8, what additional evidence would establish a theorem about every input?
4. **Environment (0.4).** Two machines report the same Lean version. How would you check that they use the same Mathlib revision? Identify the tool that builds the package and the tool that selects Lean.
5. **Workflow (0.5).** Give the commands for checking Lesson05's example source and building that specific module. Explain how to distinguish a proof in the wrong direction from a missing import.
6. **Transfer (0.6).** Start with the paper arguments, then solve both tasks below.

## 6A · Compare two totals

Three tray counts satisfy the comparisons in item 2. Prove that doubling the first and third counts gives equal totals. Use the exact proposition `finalTask`.

## 6B · Implement a new rule

A shipment contains two trays of $n$ items each, plus **one spare per shipment**. Write a function `packWithSpare` using `twice`. Predict the results for 0 and 3. Explain which input would expose a mistake if someone added a spare to each tray instead.

Read `packingSpec pack` as a claim about the proposed function `pack`. Its input and output are natural numbers. Prove `packingSpec packWithSpare` for every input. Explain why the two predicted values alone are insufficient.

## Formal targets

Run `lake build Lean4Academy.Chapter00.Test`. In a scratch file import `Lean4Academy.Chapter00.Test`, then open `Lean4Academy.Chapter00` and `Lean4Academy.Chapter00.Lesson06`. Check both proofs and their axiom reports. Keep the targets unchanged.

```lean4
--8<-- "Chapter00/Test.lean"
```

[Check the answer key](test-solutions.md) · [Chapter overview](index.md)
