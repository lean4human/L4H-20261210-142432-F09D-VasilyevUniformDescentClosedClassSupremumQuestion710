# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.10 on the supremum of effective up-frequencies under uniform descent

## Original statement

    Is the supremum of $\pi_C(S)$ over all uniformly descending periodic sets $S$ modulo $2^k$, with $k\ge1$, and all closed classes $C$ of their residue graphs equal to $\log_3 2$?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.10 under “Typical and periodic sets,” printed and PDF p. 33. The same question is posed in §5.4, the paragraph before Table 5.3, p. 26. Definitions 5.3 (p. 21), 5.8 (p. 23), and 5.10 (pp. 24–25) give the residue graph, closed-class frequencies, and uniform descent.

## Definitions and assumptions

    Let $k\ge 1$ be an integer and $M=2^k$. Identify each periodic set of positive integers modulo $M$ with its set $S\subseteq\mathbb Z/M\mathbb Z$ of up residues. The map on positive integers is
    $$
    T_S(x)=\begin{cases}
    \lceil 3x/2\rceil & x\bmod M\in S,\\
    \lceil x/2\rceil & x\bmod M\notin S.
    \end{cases}
    $$
    For each residue $r$, let $\widehat r\in\{1,\ldots,M\}$ be its positive representative. Put $g(r)=T_S(\widehat r)\bmod M$. The directed residue graph $R_k(S)$ has vertex set $\mathbb Z/M\mathbb Z$ and the two edges
    $$
    r\to g(r),\qquad r\to g(r)+M/2
    $$
    at each vertex $r$, with the second successor also interpreted modulo $M$. The associated Markov chain takes either edge with probability $1/2$. Write $P(r,s)=1/2$ when $r\to s$ is an edge and $P(r,s)=0$ otherwise. The two successors are distinct for $k\ge1$.
    
    The set $S$ is uniformly descending if for every simple directed cycle $r_0\to r_1\to\cdots\to r_\ell=r_0$ in the entire graph $R_k(S)$, of length $\ell\ge1$ with $r_0,\ldots,r_{\ell-1}$ pairwise distinct, its number of up vertices $a$ satisfies
    $$
    a=\#\{i:0\le i<\ell,\ r_i\in S\},\qquad 3^a<2^\ell.
    $$
    The final vertex is omitted from the count. Checking simple cycles suffices, since each nonempty directed closed walk decomposes into simple cycles.
    
    A closed class $C$ is a nonempty strongly connected set of vertices with no edge leaving it. On each such class the finite chain has a unique stationary probability distribution $\mu_C$. Its defining equations, with $\mu_C$ extended by zero outside $C$, are
    $$
    \mu_C(r)\ge0,\qquad \sum_{r\in C}\mu_C(r)=1,\qquad
    \mu_C(s)=\sum_{r\in C}\mu_C(r)P(r,s)\quad(s\in C).
    $$
    The effective up-frequency on this class is
    $$
    \pi_C(S)=\sum_{r\in C\cap S}\mu_C(r).
    $$
    All the frequencies are real numbers, and $\log_3 2=\log 2/\log 3$.
