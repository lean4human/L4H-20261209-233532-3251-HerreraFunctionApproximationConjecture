# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Herrera’s function-approximation conjecture (Conjecture 1.10)

## Original statement

    For every nonnegative operator-monotone function $f:[0,\infty)\to[0,\infty)$ and every real $c>0$, the approximation error $E_f(c)$ satisfies $E_f(c)\le f(c)$.

## Source or original work

    David Herrera, “On the commutator modulus of continuity for operator monotone functions”, arXiv:2311.17448v1 (2023). Introduction, printed and PDF p. 7, Conjecture 1.10. Section 5, p. 16, Eq. (28) defines the approximation error.

## Definitions and assumptions

    A real-valued $g\in C^1(\mathbb R)$ is admissible if there is a finite positive Borel measure $\mu$ on $\mathbb R$ with
    $$g'(x)=\int_{\mathbb R} e^{-itx}\,d\mu(t)\qquad (x\in\mathbb R).$$
    
    The infimum ranges over all admissible $g$.
    $$E_f(c)=\inf_{g\,\mathrm{admissible}}
    \left(\sup_{x\ge 0}(f(x)-g(x))-\inf_{x\ge 0}(f(x)-g(x))+c\,g'(0)\right).$$
    
    In Lean, $f$ is represented by a real-valued function on $\mathbb R$, with nonnegativity required on $[0,\infty)$. Operator monotonicity is expressed in the Löwner order for positive semidefinite complex matrices of every finite size. An unbounded residual $f-g$ contributes infinite cost. The Lean inequality uses the real infimum of the finite costs and requires at least one finite cost.
