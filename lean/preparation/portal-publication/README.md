# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girling–Cîrstoiu–Jennings conjecture on the overlap of unital blocks of quantum channels

## Original statement

    Let \(d\ge 1\) and let \(\Phi,\Psi\colon M_d(\mathbb C)\to M_d(\mathbb C)\) be completely positive, trace-preserving complex-linear maps. Choose any common Hilbert–Schmidt orthonormal operator basis \(X_0,\ldots,X_{d^2-1}\) with \(X_0=I_d/\sqrt d\). For \(\mathcal E\in\{\Phi,\Psi\}\), let \(T_{\mathcal E}\) be its Liouville unital block, with entries
    \[
    (T_{\mathcal E})_{ij}=\operatorname{tr}\!\bigl(X_i^\dagger\mathcal E(X_j)\bigr),
    \qquad 1\le i,j\le d^2-1.
    \]
    For every such dimension, pair of channels and common basis, does the Hilbert–Schmidt overlap satisfy
    \[
    \operatorname{Re}\operatorname{tr}\!\bigl(T_\Phi^\dagger T_\Psi\bigr)\ge -1\,?
    \]

## Source or original work

    Matthew Girling, Cristina Cîrstoiu, and David Jennings, Estimation of correlations and non-separability in quantum channels via unitarity benchmarking, arXiv:2104.04352v3 (1 May 2022), Physical Review Research 4, 023041 (2022), DOI 10.1103/PhysRevResearch.4.023041. Appendix C.5, printed and PDF p. 21, the paragraph immediately after Lemma C.3 and Eq. (C12), beginning “We shall use this lemma”. See §II.C, p. 5, for the basis and Liouville block, and Eq. (C17), p. 22, for the overlap.

## Definitions and assumptions

    Both channels act on the same finite-dimensional system. Complete positivity means that \(\mathcal E\otimes\mathrm{id}_{M_n(\mathbb C)}\) preserves positive semidefiniteness for every finite ancilla dimension \(n\). Trace preservation holds on all complex matrices. The basis is orthonormal for \(\langle X,Y\rangle=\operatorname{tr}(X^\dagger Y)\), so every positive-index basis element is traceless. The overlap is real in a Hermitian operator basis and invariant under a common orthonormal change of basis fixing \(X_0\).
