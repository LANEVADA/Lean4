# Lean4 Academy curriculum v1.0

This specification fixes the scope and sequence of the course. Each lesson begins with theory and integrates mathematics with Lean. State precise assumptions for important claims. Balance mathematical depth across Part III and preserve the breadth of Chapter 10.

Progression is mastery-based. Complete the exercises and comprehensive tests before advancing. Curriculum approval does not certify individual lessons.

## PART I — Foundations of Lean and Type Theory

### Chapter 00 — Introduction to Formal Mathematics

- 0.1 Mathematical Proofs and Formal Mathematics
- 0.2 Theorem Provers and Proof Assistants
- 0.3 Lean 4 Architecture
- 0.4 Lean, Elan, Lake and Mathlib
- 0.5 Basic Lean Workflow
- 0.6 First Formal Definitions and Theorems

Topics: formal versus informal proofs, interactive theorem proving, Lean architecture, compiler and kernel overview, project management, first definitions and theorems.

### Chapter 01 — Lean 4 Language Fundamentals

- 1.1 Expressions and Basic Syntax
- 1.2 Definitions and Functions
- 1.3 Types and Type Annotations
- 1.4 Lambda Expressions and Function Application
- 1.5 Pattern Matching
- 1.6 Inductive Data Types
- 1.7 Namespaces and Modules
- 1.8 Type Inference and Elaboration

Topics: `def`, `theorem`, `example`, `fun`, `match`, `structure`, `inductive`, explicit and implicit parameters, namespaces, modules and basic type inference.

### Chapter 02 — Dependent Type Theory

- 2.1 Simply Typed Lambda Calculus
- 2.2 Dependent Types
- 2.3 Π-types and Dependent Functions
- 2.4 Σ-types and Dependent Pairs
- 2.5 Inductive Types and Their Eliminators
- 2.6 Universes and Universe Hierarchy
- 2.7 Polymorphism and Higher-order Types
- 2.8 Type Inference and Typing Judgments

Topics: typing contexts, typing judgments, context extension, formation rules, introduction and elimination rules, computation rules, dependent functions, dependent pairs, inductive eliminators, universes, predicativity and Type-in-Type paradoxes.

Theoretical depth must include formal typing rules and derivation trees.

### Chapter 03 — Mathematical Logic and Curry–Howard

- 3.1 Propositions and Types
- 3.2 Conjunction and Product Types
- 3.3 Disjunction and Sum Types
- 3.4 Implication and Function Types
- 3.5 Negation and Falsehood
- 3.6 Universal Quantification
- 3.7 Existential Quantification
- 3.8 Constructive and Classical Logic
- 3.9 Classical Choice and Decidability

Topics: propositions-as-types, proofs-as-programs, natural deduction, introduction and elimination rules, constructive logic, excluded middle, double negation, decidability and classical choice.

### Chapter 04 — Proof Terms and the Lean Kernel

- 4.1 Proof Terms and Type Checking
- 4.2 Definitional Equality
- 4.3 Propositional Equality
- 4.4 Reduction Rules: β, δ, ι, ζ
- 4.5 Conversion and Normalization
- 4.6 Elaborator and Kernel
- 4.7 Trusted Computing Base
- 4.8 Axioms and Proof Dependencies
- 4.9 Soundness and Verification Boundaries

Topics: core type checking, reduction, conversion, normalization, elaboration, kernel verification, trusted computing base, `sorry`, `axiom`, `Classical.choice`, `#print axioms` and verification boundaries.

## PART II — Proof Engineering and Mathematical Structures

### Chapter 05 — Tactics and Interactive Proving

- 5.1 Proof States and Tactic Mode
- 5.2 Introduction and Elimination
- 5.3 Rewriting and Simplification
- 5.4 Equality and Substitution
- 5.5 Logical Tactics
- 5.6 Arithmetic Tactics
- 5.7 Automation and Its Limitations
- 5.8 Term Mode and Structured Proofs
- 5.9 Inspecting Generated Proof Terms

Topics: `intro`, `apply`, `exact`, `constructor`, `cases`, `rcases`, `rw`, `simp`, `calc`, `have`, `omega`, `linarith`, `aesop`, proof states and proof-term inspection.

### Chapter 06 — Induction, Recursion and Data Types

- 6.1 Natural Numbers and Peano Arithmetic
- 6.2 Structural Induction
- 6.3 Strong Induction
- 6.4 Well-founded Relations
- 6.5 Structural Recursion
- 6.6 Well-founded Recursion
- 6.7 Lists, Trees and Algebraic Data Types
- 6.8 Correctness of Recursive Functions

Topics: inductive definitions, induction principles, recursive functions, termination, well-foundedness, lists, trees and correctness proofs.

### Chapter 07 — Structures, Typeclasses and Mathlib

- 7.1 Structures and Bundled Objects
- 7.2 Typeclasses and Instances
- 7.3 Algebraic Hierarchies
- 7.4 Coercions and Subtypes
- 7.5 Quotient Types
- 7.6 Mathlib Architecture
- 7.7 Searching and Reusing Lemmas
- 7.8 Mathematical Abstraction and Library Design

Topics: `structure`, `class`, `instance`, typeclass inference, algebraic hierarchies, subtypes, quotients, coercions, Mathlib architecture and reusable mathematical abstractions.

## PART III — Mathematical Formalization

### Chapter 08 — Abstract Algebra and Linear Algebra

- 8.1 Groups and Subgroups
- 8.2 Homomorphisms and Isomorphisms
- 8.3 Normal Subgroups and Quotient Groups
- 8.4 Rings and Fields
- 8.5 Ideals and Polynomial Rings
- 8.6 Vector Spaces and Modules
- 8.7 Linear Maps and Matrices
- 8.8 Eigenvalues and Linear Operators

Mathematical topics and target results:

- Groups, subgroups, normal subgroups, cosets and quotient groups.
- Group homomorphisms and isomorphisms.
- Lagrange's Theorem.
- First Isomorphism Theorem.
- Rings, integral domains, fields and ideals.
- Polynomial rings.
- Vector spaces, modules, bases and dimensions.
- Linear maps, kernels and images.
- Rank–Nullity Theorem.
- Matrices, eigenvalues and eigenvectors.

### Chapter 09 — Real Analysis and Topology

- 9.1 Metric Spaces
- 9.2 Topological Spaces
- 9.3 Sequences and Convergence
- 9.4 Limits and Continuity
- 9.5 Uniform Continuity
- 9.6 Differentiation
- 9.7 Riemann Integration
- 9.8 Compactness and Connectedness
- 9.9 Fundamental Theorems of Analysis

Mathematical topics and target results:

- Metric and topological spaces.
- Open and closed sets.
- Convergence and Cauchy sequences.
- Epsilon-delta definitions.
- Continuity and uniform continuity.
- Differentiation.
- Riemann integration.
- Compactness and connectedness.
- Bolzano–Weierstrass Theorem.
- Intermediate Value Theorem.
- Heine–Borel Theorem.
- Mean Value Theorem.
- Fundamental Theorem of Calculus.

### Chapter 10 — Advanced Geometry, Analysis and Spectral Theory

- 10.1 Multivariable Calculus
- 10.2 Smooth Manifolds and Differential Geometry
- 10.3 Riemannian Geometry
- 10.4 Functional Analysis
- 10.5 Measure Theory
- 10.6 Spectral Theory

Mathematical topics:

**10.1 Multivariable Calculus**

- Multivariable differentiation
- Jacobian and differential
- Inverse and implicit function theorems

**10.2 Differential Geometry**

- Smooth manifolds
- Tangent spaces and tangent bundles
- Vector fields
- Differential forms

**10.3 Riemannian Geometry**

- Riemannian metrics
- Levi-Civita connection
- Geodesics
- Curvature tensors
- Sectional curvature

**10.4 Functional Analysis**

- Normed spaces
- Banach spaces
- Hilbert spaces
- Bounded linear operators
- Dual spaces
- Orthogonal projections

**10.5 Measure Theory**

- Sigma-algebras
- Measurable spaces
- Measures
- Lebesgue integration
- Convergence theorems
- Product measures

**10.6 Spectral Theory**

- Eigenvalues and eigenspaces
- Self-adjoint operators
- Spectrum of operators
- Compact operators
- Spectral theorem

These modules must have explicit prerequisite relationships. Advanced topics may be studied in parallel where mathematically appropriate.

| Module | Prerequisite knowledge |
| --- | --- |
| 10.1 | Linear maps and matrices (8.7), limits and differentiation (9.4, 9.6) |
| 10.2 | Topology (9.2) and multivariable calculus (10.1) |
| 10.3 | Smooth manifolds, tangent bundles and vector fields (10.2) |
| 10.4 | Vector spaces and linear maps (8.6–8.7), metric spaces, convergence and continuity (9.1, 9.3–9.4) |
| 10.5 | Sequences and convergence (9.3), and topology (9.2) for Borel sets |
| 10.6 | Eigenvalues and linear operators (8.8), compactness (9.8), Hilbert spaces and bounded operators (10.4) |

The geometry sequence (10.1 → 10.2 → 10.3) can proceed alongside functional analysis (10.4) and measure theory (10.5) once their prerequisites are met. Use 10.5 before spectral arguments that involve integration.

## PART IV — Advanced Lean and Formal Verification

### Chapter 11 — Lean Metaprogramming and Automation

- 11.1 Metaprogramming Architecture
- 11.2 Syntax and Syntax Trees
- 11.3 Expressions and Environments
- 11.4 Metavariables and Elaboration
- 11.5 Macros and Syntax Extensions
- 11.6 MetaM and TermElabM
- 11.7 Custom Tactics
- 11.8 Proof Automation and Compiler

Topics: `Syntax`, `Expr`, `Environment`, metavariables, elaboration, `MetaM`, `TermElabM`, macros, syntax extensions, custom tactics and compiler architecture.

### Chapter 12 — Formal Verification and Research Projects

- 12.1 Formal Specification
- 12.2 Program Verification
- 12.3 Invariants and Correctness
- 12.4 Verified Algorithms
- 12.5 Mathematical Formalization Projects
- 12.6 Large-scale Formalization
- 12.7 Research-level Formal Mathematics

Topics: formal specifications, program correctness, invariants, termination, verified algorithms, large-scale proof development and research-level formalization.

## Global requirements — Apply to all chapters

1. Mathematics and Lean must be integrated throughout the lessons.
2. Important mathematical theorems must be independently derived from definitions and previously established foundational results.
3. The corresponding final Mathlib theorem must not be used in the independent derivation stage.
4. After independent formalization, compare the result with Mathlib's definitions, theorem statements and proof architecture.
5. Lean foundations in Chapters 02–04 must be treated rigorously, including typing judgments, reduction, proof terms, elaboration and kernel verification.
6. Every important mathematical definition must be accompanied by precise assumptions, examples and counterexamples where appropriate.
7. Distinguish mathematical validity, kernel acceptance and compliance with the project's axiom policy.
8. Never use `sorry`, `admit` or unauthorized axioms in completed solutions.
9. Maintain separate Code Verified and Content Reviewed statuses.
10. All chapters require exercises, solutions and comprehensive tests.
11. Preserve all existing chapter numbering and section numbering.
12. Do not generate substantive lessons in this curriculum-freezing batch.
