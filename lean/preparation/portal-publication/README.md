# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eu–Huang–Kao Conjecture 7.1 on zero-run records of Raney numbers

## Original statement

    For positive integers $k$ and $r$, define the Raney number at index $n\ge 0$ by
    $$
    R_{k,r}(n)=\frac{r}{kn+r}\binom{kn+r}{n}.
    $$
    Fix a prime $p$ with $p\nmid kr$. A zero run is a finite interval of consecutive indices on which $R_{k,r}(n)\equiv 0\pmod p$ and which is maximal in the full sequence. Order the runs from left to right. A run of length $L$ is a record if every earlier run has length at most $L$, so ties count.
    
    Show that for each such $k,r,p$ there is a finite set of triples $(a,b,c)$, with $a,b\in\mathbb{Z}$ and $c\in\mathbb{Z}_{>0}$, such that every record length belongs to one of the families
    $$
    L=\frac{ap^m+b}{c},\qquad m=0,1,2,\dots.
    $$

## Source or original work

    Sen-Peng Eu, Zai-Ting Huang, and Louis Kao, Zero-Run Spectra of the (3, 2) Raney Numbers Modulo Primes, arXiv:2609.25742v1 (2026). §7, Conjecture 7.1, p. 13 (PDF p. 13).

## Definitions and assumptions

    The indices run over $0,1,2,\dots$. The quotient defining $R_{k,r}(n)$ is evaluated as an integer before reduction modulo $p$. A finite interval $[i,j]$ has length $j+1-i$. Its maximality requires a nonzero residue at $j+1$ and, if $i>0$, at $i-1$.
