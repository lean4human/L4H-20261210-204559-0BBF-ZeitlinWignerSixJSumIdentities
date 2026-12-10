# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lichtenfelz–Modin–Preston Conjecture 1 on four Wigner six-j identities for the Zeitlin model

## Original statement

    Let $s=(N-1)/2$, $\lambda_i=i(i+1)$, and $H_j=\sum_{k=1}^{j}1/k$. Write the two Wigner six-j symbols as follows.
    
    $$
    \mathcal W^{ij\ell}=\left\{\begin{matrix}i&j&\ell\\ s&s&s\end{matrix}\right\},
    \qquad
    \mathcal W_j^i=\left\{\begin{matrix}i&s&s\\ j&s&s\end{matrix}\right\}.
    $$
    
    For every integer $N\ge 2$, prove the four identities below. In (2.10)–(2.12), $j$ and $\ell$ are integers with $1\le j,\ell\le N-1$. In (2.13), $j$ is an integer with $1\le j\le N-1$.
    
    $$
    \sum_{i=1}^{N-1}\frac{2i+1}{\lambda_i}(\mathcal W^{ij\ell})^2
    =\frac{1}{N|j-\ell|(j+\ell+1)}
    \qquad (j\ne\ell). \tag{2.10}
    $$
    
    $$
    \sum_{i=1}^{N-1}(-1)^i\lambda_i(2i+1)(\mathcal W^{ij\ell})^2
    =(-1)^{N+1}(\lambda_j+\lambda_\ell)\mathcal W_j^\ell. \tag{2.11}
    $$
    
    $$
    \sum_{i=1}^{N-1}\lambda_i(2i+1)(\mathcal W^{ij\ell})^2
    =\frac{(N^2-1)(\lambda_j+\lambda_\ell)-2\lambda_j\lambda_\ell}{N(N^2-1)}. \tag{2.12}
    $$
    
    $$
    \sum_{i=1}^{N-1}\frac{2i+1}{\lambda_i}
      \left(\frac{1}{N}+(-1)^{i+j+N}\mathcal W_j^i\right)
    =\frac{2H_j}{N}. \tag{2.13}
    $$

## Source or original work

    Leandro Lichtenfelz, Klas Modin, and Stephen C. Preston. Ricci curvature for hydrodynamics on the sphere. arXiv:2508.09833v1, 13 August 2025. Section 2.2, page 6, Conjecture 1, equations (2.10)–(2.13). Notation on page 5, equation (2.6).

## Definitions and assumptions

    Use the standard Racah convention for Wigner six-j symbols. The symbol is zero if any of its four spin triples fails the triangle inequalities or has a noninteger total spin. Equation (2.10) is asserted for $j\ne\ell$.
