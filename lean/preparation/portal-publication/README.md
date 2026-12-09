# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ayyer–Mallick maximal degeneracy conjecture for the asymmetric annihilation process

## Original statement

    For all such $L,\alpha,\beta$, is the eigenspace of $M_L$ at each real eigenvalue one-dimensional? The target states the conjecture as
    $$
    \forall \mu\in\mathbb R,\qquad \dim_{\mathbb R}\ker(M_L-\mu I)\le 1.
    $$
    At a real eigenvalue the kernel is nonzero, so the bound says the geometric multiplicity is exactly one.

## Source or original work

    Arvind Ayyer and Kirone Mallick, Exact results for an asymmetric annihilation process with open boundaries, J. Phys. A 43 (2010), 045003, DOI 10.1088/1751-8113/43/4/045003, arXiv:0910.0693v2. §V, p. 14, unnumbered conjecture immediately after Eq. (79), beginning “We also conjecture that the Markov matrices are maximally undiagonalizable”.

## Definitions and assumptions

    Take any integer $L\ge 1$ and real boundary rates $\alpha,\beta>0$. The open chain has sites $1,\ldots,L$, each empty ($0$) or occupied ($1$). Use the paper's specialization $\lambda=1$.
    
    - On each adjacent pair of sites, $10\to 01$ and $11\to 00$ each occur at rate $1$.
    - At the leftmost site, $0\to 1$ and $1\to 0$ each occur at rate $\alpha$.
    - At the rightmost site, $1\to 0$ occurs at rate $\beta$.
    
    For configurations $s\ne t$, the entry $M_L(t,s)$ is the sum of the rates of all transitions from $s$ to $t$. Set $M_L(s,s)=-\sum_{t\ne s}M_L(t,s)$. Write $I$ for the identity on $\mathbb R^{\{0,1\}^{L}}$.
