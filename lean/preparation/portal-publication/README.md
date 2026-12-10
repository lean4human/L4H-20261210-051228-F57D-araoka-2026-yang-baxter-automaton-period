# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Araoka–Tokihiro Conjecture 9 on Periods of Yang–Baxter Cellular Automata

## Original statement

    Let \(F\) be a finite field of characteristic two, with \(q=|F|\). Let \(f:F\to F\) be a bijection satisfying
    $$
    f(x)+f(x+f(y))=f(x+f(y+f(x)))\qquad(x,y\in F).
    $$
    Define \(R(x,y)=(y+f(x+y),\,x-f(x+y))\). For \(N\ge 1\), take a state \((x_1,\ldots,x_N,b)\in F^N\times F\), where \(b\) is the boundary value. Set \(y_0=b\) and compute
    $$
    (x_i',y_i)=R(x_i,y_{i-1})\qquad (i=1,\ldots,N).
    $$
    The helical update is \(T(x_1,\ldots,x_N,b)=(x_1',\ldots,x_N',y_N)\). Must \(T^q=\mathrm{id}\) for every such \(F\), \(f\), and \(N\)? Equivalently, must the least positive period of every state divide \(q\)?

## Source or original work

    Aoi Araoka and Tetsuji Tokihiro. Integrable cellular automata on finite fields of order 2^n. arXiv:2602.17148v1, 19 February 2026. arXiv:2602.17148v1, §3.2, Conjecture 9, PDF p. 13. The R-map and its functional equation are (10) and (12) on p. 5. The helical update is defined in §3.1 on p. 10.

## Definitions and assumptions

    The equation on \(f\) is the characteristic-two form of the Yang–Baxter equation for \(R\), as in Proposition 1. The Lean target also allows the empty row \(N=0\), for which the update is the identity.
