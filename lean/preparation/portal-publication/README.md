# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Milne–Jennings–Jevtic–Rudolph Conjecture 1 on the Sharp CHSH Bound from the Steering Ellipsoid Centre

## Original statement

    For every two-qubit density matrix $\rho$, let $c$ be the Euclidean distance of the centre of Alice’s steering ellipsoid from the origin. The Clauser–Horne–Shimony–Holt (CHSH) value satisfies
    $$
    \beta(\rho)\le B(c),\qquad B(t)=\max\{2\sqrt{2(1-t)},\,2\}.
    $$
    For every $t\in[0,1]$ and every $\varepsilon>0$, there is a two-qubit density matrix $\rho$ with centre length exactly $t$ and $\beta(\rho)>B(t)-\varepsilon$.

## Source or original work

    Antony Milne, David Jennings, Sania Jevtic, and Terry Rudolph, Quantum correlations of two-qubit states with one maximally mixed marginal, Phys. Rev. A 90, 024302 (2014), DOI 10.1103/PhysRevA.90.024302. arXiv:1404.3951v2. §V, Conjecture 1, printed and PDF p. 3. Figure 2 (top), p. 4, plots the conjectured envelope.

## Definitions and assumptions

    A two-qubit density matrix is any positive semidefinite matrix of trace one on $\mathbb C^2\otimes\mathbb C^2$. Write $\boldsymbol\sigma=(\sigma_x,\sigma_y,\sigma_z)$ for the Pauli matrices. The Bloch vectors $\mathbf a,\mathbf b$ and the correlation matrix $T$ have entries
    
    $$
    a_i=\operatorname{Re}\operatorname{tr}[\rho(\sigma_i\otimes I)],\qquad
    b_j=\operatorname{Re}\operatorname{tr}[\rho(I\otimes \sigma_j)],\qquad
    T_{ij}=\operatorname{Re}\operatorname{tr}[\rho(\sigma_i\otimes\sigma_j)].
    $$
    
    Alice’s steering ellipsoid consists of the Bloch vectors obtained on Alice’s side by local measurements on Bob’s side. Its centre is
    
    $$
    \mathbf c=
    \begin{cases}
    (\mathbf a-T\mathbf b)/(1-\|\mathbf b\|_2^2), & \|\mathbf b\|_2<1,\\
    \mathbf a, & \|\mathbf b\|_2=1,
    \end{cases}
    \qquad c=\|\mathbf c\|_2.
    $$
    
    When Bob’s marginal is pure, Alice’s ellipsoid is the single point $\mathbf a$. To define $\beta(\rho)$, take the maximum of $|\operatorname{tr}(\rho\mathcal B)|$ over four independent unit directions $\mathbf u,\mathbf u',\mathbf v,\mathbf v'\in\mathbb R^3$, where
    
    $$
    \mathcal B=(\mathbf u\cdot\boldsymbol\sigma)\otimes
     ((\mathbf v+\mathbf v')\cdot\boldsymbol\sigma)
     +(\mathbf u'\cdot\boldsymbol\sigma)\otimes
     ((\mathbf v-\mathbf v')\cdot\boldsymbol\sigma).
    $$
