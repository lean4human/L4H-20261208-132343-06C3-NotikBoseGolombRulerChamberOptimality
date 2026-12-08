# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Notik’s chamber optimality question for Bose Golomb rulers

## Original statement

    Let $F\subseteq K$ be finite fields of sizes $q$ and $q^2$, set $N=q^2-1$, and choose a generator $\theta$ of $K^\times$ and a multiplier $u$ with $\gcd(u,N)=1$. Form the scaled Bose residues
    $$
    S=\{ue\bmod N\mid e\in\{0,\ldots,N-1\},\ \exists a\in F,\ \theta^e=\theta+a\}.
    $$
    Cut the cycle at any largest gap between consecutive residues of $S$, including the wraparound gap among the gaps considered. Read the $q$ residues in forward cyclic order starting immediately after the cut and translate the first mark to zero, obtaining $0=x_0<\cdots<x_{q-1}$.
    
    For a label $p=(i,j)$ with $0\le i<j<q$, write $d_x(p)=x_j-x_i$ and $d_y(p)=y_j-y_i$. Use the strict order of the distinct labelled differences $d_x(p)$ to define the chamber. Its real points are $0=y_0<\cdots<y_{q-1}$ satisfying the following conditions for all labels $p,r$.
    $$
    d_y(p)\ge 1,\qquad d_x(p)<d_x(r)\ \Longrightarrow\ d_y(p)+1\le d_y(r).
    $$
    
    Is every such $x$ the unique shortest point of its chamber? That is, does $x$ belong to the chamber, and does every chamber point with $y_{q-1}\le x_{q-1}$ satisfy $y=x$?

## Source or original work

    Esther Notik, Golomb rulers with real marks: the real and integer optima agree up to ten marks, arXiv:2611.22656v1 (2026), DOI 10.48550/arXiv.2611.22656. arXiv:2611.22656v1, §10, p. 8, final bullet, Bose analogue of the §7 conjecture. Notik asks the analogue for the Bose construction in reference [4]. Section 7, pp. 6–7, defines the largest-gap cut and poses unique chamber optimality for Singer rulers. Definition 1 and §2, pp. 1–2, give the real unit-separation and chamber conditions.

## Definitions and assumptions

    The claim quantifies over every prime power $q\ge 2$, every such field extension, every generator $\theta$, every unit $u$ modulo $N$, and every choice of a largest cyclic gap. The comparison marks are real and both rulers have first mark zero.
