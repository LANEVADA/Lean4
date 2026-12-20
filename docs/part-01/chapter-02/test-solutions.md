# Chapter 02 · Mastery test solutions

## 1 · Simple types

Let $\Gamma=(f:A\to B,g:B\to A)$ and $\Delta=\Gamma,x:A$. Each leaf uses a declaration from $\Delta$.

$$
\frac{\frac{\Delta\vdash g:B\to A\qquad
\frac{\Delta\vdash f:A\to B\quad\Delta\vdash x:A}{\Delta\vdash f\,x:B}}
{\Delta\vdash g(f\,x):A}}
{\Gamma\vdash\lambda x:A.\,g(f\,x):A\to A}
$$

In $\Gamma,a:A$, application followed by β gives $g(f(a))$. The tree and reduction are syntactic. Assigning a concrete value to the result requires interpreting the base types and the free names. There is no assumption that $g$ inverts $f$.

## 2 · Contexts

Introduce $c:\mathrm{Channel}$ first. Family application now forms $R(c)$, so extend with $x:R(c)$ and then $h:R(c)\to\mathrm{Nat}$. The last two entries could be exchanged since neither uses the other. Moving either before $c$ would leave the index unbound. Application gives $h(x):\mathrm{Nat}$. Substitution of the switch removes the variable $c$ and leaves $x:\mathrm{Bool},h:\mathrm{Bool}\to\mathrm{Nat}$.

## 3 · Initial readings

With motive $R$, the switch case requires $R(\mathsf{switch})\equiv\mathrm{Bool}$, inhabited by false. The meter case requires $R(\mathsf{meter})\equiv\mathrm{Nat}$, inhabited by zero. Case elimination on $c$ yields $d(c):R(c)$ in context $c:\mathrm{Channel}$. Π introduction gives $\lambda c.\,d(c):\Pi_c R(c)$. Applying to the meter specializes the type to natural numbers and reduces the value to zero. The two reflexive equalities witness the specification.

## 4 · Stored readings

Let $\Delta=(f:\Pi_cR(c),a:\mathrm{Channel})$.

$$
\frac{\Delta\vdash a:\mathrm{Channel}\quad
\frac{\Delta\vdash f:\Pi_cR(c)\quad\Delta\vdash a:\mathrm{Channel}}
{\Delta\vdash f(a):R(a)}}
{\Delta\vdash\langle a,f(a)\rangle:\Sigma_cR(c)}
$$

The output type is the same sum for every channel. At the switch, a natural zero would occupy a Boolean slot. Even on the meter, replacing the reading by zero would violate the specification for a selector returning 7.

## 5 · Elimination

For $C:\mathrm{Channel}\to\mathcal U$, supply $s:C(\mathsf{switch})$ and $m:C(\mathsf{meter})$. The eliminator gives $E:\Pi_c C(c)$ with $E(\mathsf{switch})\equiv s$ and $E(\mathsf{meter})\equiv m$. Neither constructor contains a smaller channel. A unary history's step constructor contains a subhistory $t$, so its branch receives both $t$ and the recursive result at $t$.

## 6 · Universes

Both $\Pi_{a:A}B(a)$ and $\Sigma_{a:A}B(a)$ live at $\max(i,j)$. For $A\to\mathcal U_j$ the codomain is itself a universe. Since $\mathcal U_j:\mathcal U_{j+1}$, this type lives at $\max(i,j+1)$. The successor is the crucial distinction. Collapsing the hierarchy to a self-typed universe with unrestricted dependent products would permit the paradoxical constructions discussed in 2.6. This observation is not a proof of the paradox.

## 7 · Evaluation at an index

With $a:A$ fixed and $f:\Pi_{x:A}B(x)$, application gives $f(a):B(a)$. Abstracting $f$ yields a function of type $(\Pi_{x:A}B(x))\to B(a)$. Abstracting the remaining parameters produces

$$
\Pi_{A:\mathcal U_i}\Pi_{B:A\to\mathcal U_j}
\Pi_{a:A}\big((\Pi_{x:A}B(x))\to B(a)\big).
$$

The family $B$ is a type-valued function. The selector $f$ is also a function. The argument $a$ is an element of $A$, with no function structure required. The levels $i,j$ parameterize the declaration externally.

## 8 · Recovering the payload

For $p:\Sigma_c R(c)$, the first projection gives the channel $p.1$. The second has exactly the required type $R(p.1)$. On the pair $\langle\mathsf{switch},\mathsf{true}\rangle$ the first projection computes to the switch, so the second component must check against $\mathrm{Bool}$. The call returns true. Substituting the meter would demand a natural number. The pair fails at formation of the term before any call to the reader.

## Checked solutions for items 3, 4 and 8

```lean4
--8<-- "Part01/Chapter02/TestSolution.lean"
```

**Mastery criterion.** Explain every context extension and substitution in the written answers. Compile all three implementations, prove the exact specifications and inspect their dependencies. The reference proofs have empty axiom reports. Return to the corresponding section for any item you cannot justify.

[Return to the test](test.md) · [Chapter overview](index.md)
