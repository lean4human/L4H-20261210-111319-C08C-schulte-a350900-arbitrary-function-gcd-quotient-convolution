# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schulte’s gcd-quotient convolution conjecture for arbitrary arithmetic functions (OEIS A350900)

## Original statement

    For any arithmetic function $f:\mathbb{N}_{>0}\to\mathbb{C}$ and $n\ge 1$, define
    $$
    A_f(n)=\sum_{i=1}^{n}\sum_{k=1}^{n}f\!\left(\frac{\gcd(i,n)}{\gcd(\gcd(i,k),n)}\right).
    $$
    Let $\varphi$ be Euler’s totient function, and let $H(m)=\sum_{e\mid m}e\varphi(e)$ for positive integers $m$ (OEIS A057660). Schulte conjectures that $A_f$ is the Dirichlet convolution of the pointwise product $f\varphi$ with $H$. In other words, for every $f$ and every $n\ge 1$,
    $$
    A_f(n)=\sum_{d\mid n} f(d)\varphi(d)H(n/d).
    $$
    He also conjectures that if $f$ is multiplicative, then $A_f$ is multiplicative. For $f(d)=d$, $A_f(n)$ is the sum of row $n$ of the OEIS A350900 triangle, whose entry $T(n,k)$ is the sum over $i$ of the same gcd quotient.

## Source or original work

    Werner Schulte, OEIS A350900 (entry dated 21 January 2022), COMMENTS in revision 13 (24 May 2024).

## Definitions and assumptions

    Let $\mathbb{N}_{>0}=\{1,2,\ldots\}$. The function $f:\mathbb{N}_{>0}\to\mathbb{C}$ is arbitrary. In the sum, $i$ and $k$ independently run through $1,\ldots,n$, and the greatest common divisor in the denominator divides the one in the numerator, so the argument of $f$ is a positive integer. An arithmetic function $g$ is multiplicative if $g(1)=1$ and $g(ab)=g(a)g(b)$ for all coprime positive integers $a,b$.
