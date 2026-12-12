# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weinstein’s Conjecture 9.1 on convex hulls of Fibonacci partition counts

## Original statement

    For a natural number $i>7$, put $L_i=f_i-1$ and $R_i=f_{i+1}-1$. Define the integer abscissas and their reflections by
    
    $$
    \begin{aligned}
    I_i&=[L_i,R_i]\cap\mathbb Z, &
    \rho_i(n)&=f_{i+2}-2-n=L_i+R_i-n,\\
    Q_i&=\left\{q\in\mathbb Z:1\le q\le\left\lfloor\frac i2\right\rfloor-2\right\},\\
    b_1(i,q)&=L_i+f_q^2, &
    b_2(i,q)&=L_i+f_qf_{q+1}+2(-1)^{q+1},\\
    B_r(i)&=\{b_r(i,q):q\in Q_i\}\cup\{\rho_i(b_r(i,q)):q\in Q_i\},
    & r&\in\{1,2\}.
    \end{aligned}
    $$
    
    Let
    
    $$
    D_i=\begin{cases}
    \{L_i,R_i\}\cup B_1(i),&\text{if }i\text{ is odd},\\
    \{L_i,R_i\}\cup B_1(i)\cup B_2(i),&\text{if }i\text{ is even}.
    \end{cases}
    $$
    
    Does the following equality of convex hulls in $\mathbb R^2$ hold for every natural number $i>7$?
    
    $$
    \operatorname{conv}\{(n,F(n)):n\in I_i\}
    =\operatorname{conv}\{(c,F(c)):c\in D_i\}.
    $$

## Source or original work

    F. V. Weinstein, Notes on Fibonacci Partitions, thirteenth arXiv revision, 12 May 2018. Section Nine, Conjecture Nine dot One, with partition definitions and parity in Section One and the reflection in Lemma Two dot Twenty-One.

## Definitions and assumptions

    Let $f_0=f_1=1$ and $f_{j+2}=f_{j+1}+f_j$ for every integer $j\ge 0$. For each nonnegative integer $n$, let $F(n)$ count unordered partitions into distinct Fibonacci parts with indices at least one. Equivalently,
    
    $$
    F(n)=\#\left\{S\subseteq\mathbb Z_{\ge 1}\ \middle|\ S\text{ finite},\ \sum_{j\in S}f_j=n\right\}.
    $$

## Source attribution

Authors: F. V. Weinstein

Location: Section Nine, Conjecture Nine dot One, with partition definitions and parity in Section One and the reflection in Lemma Two dot Twenty-One.

F. V. Weinstein posed the conjecture in the cited revision. The cited Trureturing formalization gives a counterexample on the interval of index nine. Historical priority of the refutation is unverified.

Previous manuscript commit: `96cd7e57359e5b5642823e1af15985f6152a16d9`

## 中文题面

对自然数 $i>7$，令 $L_i=f_i-1$ 及 $R_i=f_{i+1}-1$。定义整数横坐标及其反射

$$
\begin{aligned}
I_i&=[L_i,R_i]\cap\mathbb Z, &
\rho_i(n)&=f_{i+2}-2-n=L_i+R_i-n,\\
Q_i&=\left\{q\in\mathbb Z:1\le q\le\left\lfloor\frac i2\right\rfloor-2\right\},\\
b_1(i,q)&=L_i+f_q^2, &
b_2(i,q)&=L_i+f_qf_{q+1}+2(-1)^{q+1},\\
B_r(i)&=\{b_r(i,q):q\in Q_i\}\cup\{\rho_i(b_r(i,q)):q\in Q_i\},
& r&\in\{1,2\}.
\end{aligned}
$$

令

$$
D_i=\begin{cases}
\{L_i,R_i\}\cup B_1(i),& i\equiv 1\pmod 2,\\
\{L_i,R_i\}\cup B_1(i)\cup B_2(i),& i\equiv 0\pmod 2.
\end{cases}
$$

凸包均在 $\mathbb R^2$ 中取。下列等式是否对每个自然数 $i>7$ 都成立？

$$
\operatorname{conv}\{(n,F(n)):n\in I_i\}
=\operatorname{conv}\{(c,F(c)):c\in D_i\}.
$$

## 中文假设

令 $f_0=f_1=1$，并对每个整数 $j\ge 0$ 令 $f_{j+2}=f_{j+1}+f_j$。对每个非负整数 $n$，令 $F(n)$ 为将其分拆为下标至少为一的互异斐波那契项的方式数，分拆不计顺序。等价地，

$$
F(n)=\#\left\{S\subseteq\mathbb Z_{\ge 1}\ \middle|\ \left|S\right|<\infty,\ \sum_{j\in S}f_j=n\right\}.
$$
