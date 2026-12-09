# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bojić’s local semisimple-order identity for Rule 150 with a Mersenne odd part

## Original statement

    Let $k,m$ be nonnegative integers, set $q=2^k-1$ and $n=2^m q$, and assume $3\nmid q$. Consider Rule 150 on a cycle of $n$ sites over $\mathbb F_2$, with multiplier $G(X)=1+X+X^{n-1}$. For every distinct monic irreducible factor $f$ of $X^q-1$ other than $X+1$, let $R_f=\mathbb F_2[X]/(f^{2^m})$ and write the image of $G$ in $R_f$ as $u_f(1+\nu_f)$, where $u_f$ is the odd-order unit and $\nu_f$ is nilpotent and reduces to zero modulo $f$. Write $m_f$ for the multiplicative order of $u_f$ in $R_f^\times$.
    
    Does $\operatorname{lcm}_{f} m_f=q$ hold for every such $k,m$?

## Source or original work

    Ana Bojić, arXiv:2611.33216v1 (23 November 2026), §2.3, “The Gap Addressed by This Paper,” p. 5, in the paragraph beginning “Kaneko’s (6) result is, in this respect, an elementary special case.” Theorems 8.8 and 8.19 specify the local parts and the orders in the LCM.

## Definitions and assumptions

    The boundary is periodic. The assumption $3\nmid q$ is equivalent to $3\nmid n$ and implies $k\geq 1$. Every primary factor has thickness $2^m$. The LCM ranges over the factors other than $X+1$. For $q=1$ this index set is empty, with LCM $1$.
