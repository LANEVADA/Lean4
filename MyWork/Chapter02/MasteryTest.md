# Chapter 02 · Mastery test

Write complete judgments with their contexts. Distinguish substitution, definitional computation and interpretation. For the Lean tasks give the paper derivation first, then the implementation, proof and axiom report. A device has a switch channel with Boolean readings and a meter channel with natural readings. The two channel constructors are the only cases.

1. **Basic · Simple types.** Let $A,B$ be distinct base types. With $f:A\to B$ and $g:B\to A$, derive the type of $\lambda x:A.\,g(f(x))$ as a tree. Reduce its application to $a:A$. Identify which part of your argument would require a choice of semantic interpretation.

**Answer 1**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

2. **Basic · Contexts.** Write $R$ for the reading family. Construct the context of a channel $c$, a reading $x$ at that channel and a function $h$ from that fiber to natural numbers. Justify the order, derive the type of $h(x)$ and specialize the context at the switch.

**Answer 2**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

3. **Intermediate · Dependent functions.** Build an initial selector returning false at the switch and zero at the meter. Derive its Π-type from the two cases, implement `initial` and prove `initialSpec initial`. State the type and value of its meter call.

**Answer 3**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

4. **Intermediate · Dependent sums.** Given an arbitrary selector and a channel, derive the typing judgment for a stored packet containing that channel and its selected reading. Implement `save` and prove `storeSpec save`. Explain why replacing the payload with zero at every channel would fail.

**Answer 4**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

5. **Intermediate · Elimination.** Derive the dependent eliminator for the two channel constructors with motive $C$. State both computation laws. Explain why its cases have no recursive-result parameter and contrast this with the step case for a unary history.

**Answer 5**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

6. **Advanced · Universes.** Suppose $A:\mathcal U_i$ and $B:A\to\mathcal U_j$. Find the levels of the dependent function and dependent pair types over this family. Separately compute the level of the family type $A\to\mathcal U_j$. Explain which step relies on predicativity and why simply identifying all universes would be unsafe.

**Answer 6**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

7. **Advanced · Polymorphism.** For arbitrary $A,B$ as in item 6 and $a:A$, derive the type of the operation taking a dependent selector to its value at $a$. Abstract over $a$, then $B$, then $A$. Identify which inputs are functions and distinguish term abstraction from universe instantiation.

**Answer 7**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

8. **Advanced · Inference.** Implement `fetch` so that its result type follows the given packet. Prove `fetchSpec fetch`. Derive the result type for the packet containing the switch and true. State the constraint on the second component when checking the pair against the expected sum type. Explain whether changing the first component to the meter while keeping true is valid.

**Answer 8**

<!-- Write your answer here. -->

**Derivation and explanation**

<!-- Show your reasoning here. -->

---

## Formal targets

Build `lake build Lean4Academy.Part01.Chapter02.Test`. Use a private copy of `MyWork/Chapter02/MasteryTest.lean` for items 3, 4 and 8. Check your copy with `lake env lean` followed by its path. Preserve the specifications below.

```lean4
module

@[expose] public section
namespace Lean4Academy.Part01.Chapter02.Assessment

inductive Channel where
  | switch
  | meter

def Reading (c : Channel) : Type :=
  match c with
  | .switch => Bool
  | .meter => Nat

def initialSpec (f : (c : Channel) → Reading c) : Prop :=
  f .switch = false ∧ f .meter = (0 : Nat)

def Selector := (c : Channel) → Reading c

def storeSpec (save : Selector → Channel → Sigma Reading) : Prop :=
  ∀ (f : Selector) (c : Channel), save f c = ⟨c, f c⟩

def fetchSpec (fetch : (p : Sigma Reading) → Reading p.1) : Prop :=
  ∀ (c : Channel) (x : Reading c), fetch ⟨c, x⟩ = x

#check Channel
#print Channel
#print axioms Channel
#check Reading
#print Reading
#print axioms Reading
#check initialSpec
#print initialSpec
#print axioms initialSpec
#check Selector
#print Selector
#print axioms Selector
#check storeSpec
#print storeSpec
#print axioms storeSpec
#check fetchSpec
#print fetchSpec
#print axioms fetchSpec

end Lean4Academy.Part01.Chapter02.Assessment
```
