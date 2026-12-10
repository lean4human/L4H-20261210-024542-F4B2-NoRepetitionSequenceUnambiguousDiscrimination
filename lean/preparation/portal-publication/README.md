# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal unambiguous discrimination of quantum state sequences without repetition (Conjecture 14)

## Original statement

    Let $N\ge 3$, $2\le k\le N$, and let $s\in(0,1)$ be real. Take unit vectors $\psi_1,\ldots,\psi_N\in\mathbb C^N$ with $\langle\psi_i,\psi_j\rangle=s$ whenever $i\ne j$. For each ordered $k$-tuple $x=(x_1,\ldots,x_k)$ of distinct labels, set $\phi_x=\psi_{x_1}\otimes\cdots\otimes\psi_{x_k}$. The ensemble $\mathcal E_{N,k}$ assigns these tuples equal prior probabilities. Party $j$ receives the $j$th subsystem.
    
    An unambiguous measurement has positive semidefinite effects $E_x$ for the conclusive outputs and $E_0$ for the inconclusive output, all summing to the identity. For different tuples $x$ and $y$, the probability $\langle\phi_y,E_x\phi_y\rangle$ of reporting $x$ on input $y$ is zero. Its success probability is the uniform average of $\langle\phi_x,E_x\phi_x\rangle$ over all $x$.
    
    Show that the optimal unambiguous success probability is the same for unrestricted joint measurements and for measurements implementable by local operations and classical communication (LOCC), with value
    
    $$
    v(N,k,s)=
    \begin{cases}
    (1-s)^k, & k<N,\\
    (1-s)^{N-1}\bigl(1+(N-1)s\bigr), & k=N.
    \end{cases}
    $$
    
    Specifically, show that every unambiguous joint measurement has average success at most $v(N,k,s)$ and that the value is attained by applying the same local positive operator-valued measure (POVM) at each position and combining the outcomes with a deterministic classical rule. The local POVM has an outcome for each label and an inconclusive outcome. The rule returns a tuple of distinct labels or an inconclusive output.

## Source or original work

    Murshid et al., arXiv:2506.20560v3, §5.3, Conjecture 14, equations (49)–(50), printed p. 15. The ensemble is defined in equations (39)–(41), printed p. 11.

## Definitions and assumptions

    The $N$ local states are unit vectors in $\mathbb C^N$, and each inner product between distinct states equals the same real $s\in(0,1)$. The prior is uniform over all ordered $k$-tuples of distinct labels, with $N\ge 3$ and $2\le k\le N$.
