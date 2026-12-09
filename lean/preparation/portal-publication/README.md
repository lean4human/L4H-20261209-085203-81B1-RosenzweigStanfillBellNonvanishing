# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rosenzweig–Stanfill Open Problem 1.3 on Bell polynomial nonvanishing

## Original statement

    Show that $p_{2m,S_1}(\tfrac12-m)\ne0$ for every positive integer $m$.

## Source or original work

    Bart Rosenzweig and Jonathan Stanfill. On the fundamental solutions of two nonlocal parabolic equations related to logarithmic Laplacians. arXiv:2606.04225v1, 2 June 2026. §1, p. 2, Open Problem 1.3.

## Definitions and assumptions

    Let $B_k$ be the Bernoulli numbers with $B_1=-\tfrac12$. For every positive integer $k$, fix $s_k^{(1)}=(1-2^{1-k})\,2B_k/k$ and write $S_1=(s_k^{(1)})_{k\ge1}$.
    
    Use the partial ordinary Bell polynomial
    $$
    \widehat B_{n,k}(s_1,\ldots,s_{n-k+1})=
    \sum_{\substack{j_1+\cdots+j_{n-k+1}=k\\ \sum_{i=1}^{n-k+1}i\,j_i=n}}
    \frac{k!}{\prod_{i=1}^{n-k+1}j_i!}\prod_{i=1}^{n-k+1}s_i^{j_i},
    \qquad j_i\in\mathbb Z_{\ge0},
    $$
    and define
    $$
    p_{n,S}(t)=\sum_{k=0}^{n}\frac{(-1)^k}{k!}\widehat B_{n,k}(s_1,\ldots,s_{n-k+1})t^k.
    $$
