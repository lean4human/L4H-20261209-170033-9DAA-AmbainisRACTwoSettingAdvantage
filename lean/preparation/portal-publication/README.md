# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two-setting quantum advantage for all (n,d) ↦ 1 random access codes

## Original statement

    For every pair of integers $n,d\ge 2$, does there exist an $(n,d)\mapsto 1$ quantum random access code using pure states and at most two projective measurement settings whose average probability of recovering the requested letter is strictly greater than that of every classical $(n,d)\mapsto 1$ code with shared randomness?

## Source or original work

    Andris Ambainis, Dmitry Kravchenko, Sk Sazim, Joonwoo Bae and Ashutosh Rai. Quantum Advantages in (n, d) ↦ 1 Random Access Codes. New Journal of Physics 26 (2024), 123023, DOI 10.1088/1367-2630/ad9bdf. arXiv:1510.03045v4, 20 December 2024. arXiv:1510.03045v4, §5 “Remark”, printed and PDF p. 23, paragraph beginning “We could not consider instances with other values of (n, d)”. The conjecture begins “We conjecture that the quantum advantages would appear” and the next sentence specifies two measurement settings. The general existence question is restated in §6, p. 25.

## Definitions and assumptions

    Let $X=\{0,\ldots,d-1\}$ and $J=\{1,\ldots,n\}$. Alice receives a word $x\in X^n$ and Bob receives an index $j\in J$, sampled independently and uniformly. Alice sends one classical symbol in $X$ or one quantum system of dimension $d$. Bob uses the received system and $j$ to guess $x_j$.
    
    A classical strategy chooses a shared seed $\lambda$ independently of the inputs, with weights $w_\lambda\ge 0$ summing to $1$. Given $\lambda$, the encoder is $E_\lambda:X^n\to X$ and the decoder is $D_\lambda:X\times J\to X$. Finite mixtures suffice because there are finitely many deterministic pairs of maps. Its average success probability is
    $$
    P_{\mathrm C}=\frac{1}{n d^n}\sum_\lambda w_\lambda
      \sum_{x\in X^n}\sum_{j\in J}\mathbf{1}_{\{D_\lambda(E_\lambda(x),j)=x_j\}}.
    $$
    
    The quantum encoder chooses a unit vector $\psi_x\in\mathbb C^d$ for each word. For $i\in\{0,1\}$, let $U_i$ be a unitary matrix with columns $u_{i,a}$ indexed by $a\in X$. Bob measures in the basis chosen by $s:J\to\{0,1\}$ and returns the outcome label. The quantum success probability is
    $$
    P_{\mathrm Q}=\frac{1}{n d^n}\sum_{x\in X^n}\sum_{j\in J}
      \bigl|\langle u_{s(j),x_j},\psi_x\rangle\bigr|^2.
    $$
