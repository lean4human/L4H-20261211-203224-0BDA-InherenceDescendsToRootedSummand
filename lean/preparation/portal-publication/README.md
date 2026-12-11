# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does inherence descend to the rooted summand of a disjoint union?

## Original statement

    Let $H$ and $J$ be arbitrary finite simple graphs, and let $s,t\in V(H)$ be roots, possibly coincident, with $d_H(s)\le d_H(t)$. Form the disjoint union $H\sqcup J$, keeping both roots in the copy of $H$. If $(H\sqcup J,s,t)$ is inherent in the not necessarily induced sense, must $(H,s,t)$ be inherent?

## Source or original work

    Vladimir Gurvich, Matjaž Krnc, Martin Milanič and Mikhail Vyalyi. Non-induced inherent graphs. 2026. Section Six, Conjecture Six dot One, page twenty, and the discussion of its forward direction on page twenty-one.

## Definitions and assumptions

    All graphs, including host graphs, are finite, simple, and undirected. The added graph $J$ may be empty, and graphs need not be connected.
    
    For a two-rooted graph $(K,s,t)$ and a host $G$, a copy is an injection $f\colon V(K)\to V(G)$ that preserves adjacency, with roots $f(s)$ and $f(t)$. An extension chooses distinct vertices $x,y\in V(G)\setminus f(V(K))$ with $x$ adjacent to $f(s)$ and $y$ adjacent to $f(t)$. The extension is closable if an $x$–$y$ path in $G$ avoids every vertex of $f(V(K))$. The copy is avoidable if every extension is closable. The rooted graph is inherent if every host containing a copy of $K$ contains an avoidable copy of $(K,s,t)$.
