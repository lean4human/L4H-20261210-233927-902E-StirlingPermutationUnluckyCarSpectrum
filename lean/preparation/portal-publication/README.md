# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The unlucky-car spectrum of Stirling permutations

## Original statement

    Is it true that for every positive integer $n$ and every integer $i$ with $n\le i\le 2n-1$, there is a Stirling permutation $w\in Q_n$ for which $\operatorname{dis}(w)$ has exactly $i$ nonzero entries? Equivalently, can each such $i$ occur as the number of unlucky cars?

## Source or original work

    Laura Colmenarejo, Aleyah Dawkins, Jennifer Elder, Pamela E. Harris, Kimberly J. Harry, Selvi Kara, Dorian Smith, and Bridget Eileen Tenner. On the lucky and displacement statistics of Stirling permutations. arXiv:2403.03280v1 (2024). Section 6, Problem 3, p. 14. The fixed Trureturing dossier locates the same question as Problem 48 in Journal of Integer Sequences 27 (2024), Article 24.6.7.

## Definitions and assumptions

    A Stirling permutation of order $n$ is a word $w=w(1)\cdots w(2n)$ containing each of $1,\ldots,n$ exactly twice, with every entry between the two copies of any value $v$ strictly greater than $v$. Write $Q_n$ for the set of these words.
    
    Read $w$ as the preference list of $2n$ cars entering an initially empty one-way street with spots $1,\ldots,2n$. In order, car $r$ takes the first free spot $p(r)$ at or after its preference $w(r)$. Every Stirling permutation is a parking function, so every car parks. Its displacement is $d(r)=p(r)-w(r)$, and $\operatorname{dis}(w)=(d(1),\ldots,d(2n))$. Car $r$ is unlucky exactly when $d(r)>0$.
