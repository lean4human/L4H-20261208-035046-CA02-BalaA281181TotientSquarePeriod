# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bala’s totient-square eventual period conjecture for OEIS A281181

## Original statement

    Let $H,C\in\mathbb{Q}[[x]]$ satisfy $H(0)=0$, $H'=C^3$, and $C=\cosh H$. The exponential generating series of OEIS A281181 is
    $$C(x)=\sum_{n\ge 0}a(n)\frac{x^{2n}}{(2n)!}=1+\frac{x^2}{2!}+13\frac{x^4}{4!}+493\frac{x^6}{6!}+\cdots.$$
    Thus $a(n)=(2n)![x^{2n}]C(x)$ and $a(0)=1$. For every positive integer $k$, prove that the integer sequence $a(n)\bmod k$ is eventually periodic with a positive period dividing $\varphi(k)^2$, where $\varphi$ is Euler’s totient function. Equivalently, for each $k\ge 1$ there exists $N\ge 0$ such that
    $$a(n+\varphi(k)^2)\equiv a(n)\pmod{k}\qquad(n\ge N).$$

## Source or original work

    OEIS A281181, Peter Bala’s %C entry dated February 16, 2026, beginning “More generally, we conjecture”. The %N line and %F (3.b) give the defining equation. The first %e expansion, %O (0,3), and Manyama’s coefficient formula in %F specify the indexing and normalization.
    
    Lien-Hung Su, Quadratic Derivations and Uniform Modular Periods for Six Inverse-Function Sequences (October 31, 2026, DOI 10.5281/zenodo.23835577), gives a written proof for A281181 in Corollary 3.3 (p. 5), applying Theorem 3.2 to the even derivatives of the a=4 hyperbolic flow. The TrureTuring result cited below provides a Lean proof of the original totient-square bound.

## Definitions and assumptions

    Formal power series over $\mathbb Q$ with the zero-constant primitive $H$. The fixed proposition includes the existence of $H,C$ and an integer sequence of factorial-scaled even coefficients. Use every $k\ge 1$, including $k=1,2$.
