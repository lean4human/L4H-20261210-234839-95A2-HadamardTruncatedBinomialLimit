# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ulgenes’s truncated binomial limit for the Hadamard gamma function

## Original statement

    Prove that there exists an entire function $H\colon\mathbb{C}\to\mathbb{C}$ satisfying the two conditions below and that, for every such $H$ and every $x\in\mathbb{C}$, 
    
    $$\lim_{n\to\infty} \exp\bigl((x+1)\log n\bigr)\sum_{k=0}^{n}\frac{(-1)^k}{n+k}\binom{x}{k}=H(x+1).$$

## Source or original work

    David Ulgenes, OEIS A398064, 2026. The conjecture appears in the fourth paragraph of the Formula field. The first paragraph of the Comments field specifies the entire factorial interpolation.

## Definitions and assumptions

    The function satisfies $H(m+1)=m!$ for every integer $m\ge 0$. For every $y\in\mathbb C$ outside the positive integers it satisfies
    
    $$H(y)=\frac{\psi(1-y/2)-\psi((1-y)/2)}{2\,\Gamma(1-y)}.$$
    
    Here $\Gamma$ is the gamma function and $\psi(z)=\Gamma'(z)/\Gamma(z)$ is the digamma function. The index $n$ tends to infinity through positive integers, $\log n$ is the real logarithm, and the generalized binomial coefficients are defined by
    
    $$\binom{x}{k}=\frac{\prod_{j=0}^{k-1}(x-j)}{k!}, \qquad \binom{x}{0}=1.$$
