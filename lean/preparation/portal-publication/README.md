# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Surjectivity of the symplectic brick wall circuits on three to five qubits

## Original statement

    For each $n\in\{3,4,5\}$, let $F_n$ be the matrix of the fixed circuit from table four of Wierichs, Kottmann, and Killoran, with one independent real angle per rotation. Write $d_3=36$, $d_4=136$, and $d_5=528$.
    
    Is each of these three circuits surjective onto its corresponding compact symplectic group? In other words, is it true that
    $$
    \forall n\in\{3,4,5\},\quad
    \forall Q\in\operatorname{Sp}^{*}(2^n),\quad
    \exists\theta\in\mathbb R^{d_n}\quad F_n(\theta)=Q \, ?
    $$

## Source or original work

    David Wierichs, Korbinian Kottmann, Nathan Killoran. Unitary synthesis with optimal brick wall circuits. arXiv preprint 2511.16736, version one, 2025. Section Six, first paragraph, page 9. The general layout is in Section Two, page 3. The group and the three specific circuits are in Appendix B, pages 11 and 12, equation B one and table four.

## Definitions and assumptions

    Use the computational basis ordered by wires $0,\ldots,n-1$, with wire $0$ as the first tensor factor. Let $Y=\begin{pmatrix}0&-i\\ i&0\end{pmatrix}$, $Z=\operatorname{diag}(1,-1)$, and $J_n=iY\otimes I_{2^{n-1}}$. The compact symplectic group in the conjecture is
    $$
    \operatorname{Sp}^{*}(2^n)=\{Q\in U(2^n):QJ_nQ^{\mathsf T}=J_n\},
    \qquad U(2^n)=\{Q\in\mathbb C^{2^n\times 2^n}:Q^\dagger Q=I_{2^n}\}.
    $$
    
    For $P=Y,Z$, use $R_P(t)=\cos(t/2)I_2-i\sin(t/2)P$. Each rotation acts on its indicated wire and as the identity elsewhere. Let $C_j$ apply $iY$ to wire $0$ when wire $j$ is in state $1$ and act as the identity when wire $j$ is in state $0$. Write $B_j$ for the following gates in time order.
    $$
    C_j,\quad R_Z\text{ on wire }0,\quad R_Y\text{ on wire }0,\quad R_Y\text{ on wire }j.
    $$
    
    Every circuit first applies $R_Z,R_Y,R_Z$ in that order on wire $0$ and an $R_Y$ on each other wire. It then repeats the layer $B_1,\ldots,B_{n-1}$ in that order and appends the indicated final gates.
    
    | Qubits | Layer repetitions | Final gates in time order |
    | --- | --- | --- |
    | Three | Five | $C_1$, then $R_Z$ on wire $0$ |
    | Four | Fourteen | $B_1$, then $C_2$, then $R_Z$ on wire $0$ |
    | Five | Forty-three | $B_1$, then $C_2$, then $R_Z$ and $R_Y$ on wire $0$ |
    
    If $G_1,\ldots,G_m$ are the resulting gate matrices in time order, then $F_n(\theta)=G_m\cdots G_1$. Each angle has period $4\pi$, so using real angles gives the same image as using the corresponding product of circles.
