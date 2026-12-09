# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does EPR steering guarantee atemporality for two qubits? (Song et al.)

## Original statement

    Prove or disprove that every two-qubit density operator that is Einstein–Podolsky–Rosen (EPR) steerable by a finite family of binary projective measurements in at least one direction is atemporal.

## Source or original work

    Minjeong Song, Varun Narasimhachar, Bartosz Regula, Thomas J. Elliott, and Mile Gu, Causal Classification of Spatiotemporal Quantum Correlations, Phys. Rev. Lett. 133, 110202 (2024), DOI 10.1103/PhysRevLett.133.110202. arXiv:2306.09336v2. Discussion, printed and PDF p. 5, upper right column, the steering clause of “And if so, is it guaranteed by steering or Bell non-locality [48]?”

## Definitions and assumptions

    A two-qubit density operator $R$ is positive semidefinite with trace one on $\mathbb C^2\otimes\mathbb C^2$. Write $S$ for the swap operator and $\rho_A=\operatorname{tr}_B R$. By Eq. (3), $R$ is temporally compatible from $A$ to $B$ if some completely positive trace-preserving qubit map $\Lambda$ satisfies
    
    $$
    R=(\operatorname{id}_A\otimes\Lambda)(K),\qquad
    K=(\rho_A\otimes I_B/2)S+S(\rho_A\otimes I_B/2).
    $$
    
    Compatibility from $B$ to $A$ is the same criterion after exchanging the subsystems. Atemporality means incompatibility in both directions.
    
    For steering from $B$ to $A$, use a finite family of projective pairs $(P_{0|x},P_{1|x})$ on $B$ with $P_{0|x}+P_{1|x}=I_B$. The unnormalized conditional state on $A$ is $\sigma_{b|x}=\operatorname{tr}_B[(I_A\otimes P_{b|x})R]$. This family witnesses steering if there are no positive semidefinite matrices $H_f$ indexed by deterministic response functions $f$ from the settings to $\{0,1\}$ such that $\sigma_{b|x}=\sum_{f:f(x)=b}H_f$ for every $x,b$. Steering from $A$ to $B$ exchanges the subsystems.
