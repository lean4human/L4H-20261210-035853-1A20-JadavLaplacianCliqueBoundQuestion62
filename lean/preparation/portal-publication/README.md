# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jadav–Mallik–Pant–Singh Section 6, Question 2, on Laplacian clique bounds in G(n,p)

## Original statement

    Fix any real $p\in(0,1)$ before letting $n\to\infty$. For $G\sim G(n,p)$, is the Laplacian quotient $B_L(G)$ asymptotically almost surely defined and a valid lower bound for the clique number $\omega(G)$? For which fixed $p$ is it asymptotically almost surely strictly larger than both the Wilf quotient $B_W(G)$ and the Elphick–Wocjan quotient $B_A(G)$?
    
    The Lean target asserts that the following joint event has probability tending to $1$ for every fixed $p\in(0,1)$.
    
    $$
    d_W(G)>0,\qquad d_A(G)>0,\qquad d_L(G)>0,\qquad
    B_L(G)\le \omega(G),\qquad B_L(G)>B_W(G),\qquad B_L(G)>B_A(G).
    $$

## Source or original work

    Hareshkumar Jadav, Sudipta Mallik, Priyanshu Pant, Ranveer Singh, A Laplacian Spectral Approach to the Clique Number, arXiv:2612.08737v1 (5 December 2026). Section 6, Open problems, item 2, p. 19, beginning “For a fixed p ∈ (0, 1)”.

## Definitions and assumptions

    For $n\ge 1$, the binomial random graph $G(n,p)$ is the finite simple undirected graph on $[n]=\{1,\ldots,n\}$ with each unordered pair of distinct vertices included independently as an edge with probability $p$. Write $m=|E(G)|$, $\bar d=2m/n$, and let $\omega(G)$ be the maximum number of vertices in a clique. Let $\lambda_1\ge\cdots\ge\lambda_n$ be the eigenvalues of the adjacency matrix $A$, and let $\mu_1\ge\cdots\ge\mu_n=0$ be the eigenvalues of the combinatorial Laplacian $L=D-A$, where $D$ is the diagonal degree matrix. Both spectra are counted with multiplicity. The square sums are
    
    $$
    s^+(G)=\sum_{\lambda_i>0}\lambda_i^2,\qquad
    s_L^+(G)=\sum_{\mu_i<\bar d}(\bar d-\mu_i)^2.
    $$
    
    The denominators are
    
    $$
    d_W(G)=n-\lambda_1,\qquad d_A(G)=n-\sqrt{s^+(G)},\qquad
    d_L(G)=n-\sqrt{s_L^+(G)}.
    $$
    
    The corresponding quotients are
    
    $$
    B_W(G)=\frac{n}{d_W(G)},\qquad B_A(G)=\frac{n}{d_A(G)},\qquad
    B_L(G)=\frac{n}{d_L(G)}.
    $$
    
    The first two are the left-hand sides of equations (1) and (2). When $d_L(G)>0$, the inequality $B_L(G)\le\omega(G)$ is equivalent to equation (3), $\sqrt{s_L^+(G)}\le n(1-1/\omega(G))$. An event holds asymptotically almost surely if its probability tends to $1$ as $n\to\infty$. The Lean event is empty at $n=0$.
