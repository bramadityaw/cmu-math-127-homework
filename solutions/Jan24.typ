#show link: it => underline(it)
#let truth-table(headers: (), ..rows) = {
  show table.cell: it => {
    set text(size: 11pt)
    if it.y > 0 {
      align(left, it)
    } else {
      align(center, strong(it))
    }
  }
  table(
    stroke: (x: none, y: none),
    columns: headers.len(),
    inset: 0.525em,
    table.hline(stroke: 0.5pt + black),
    table.header(..headers),
    table.hline(stroke: 0.5pt + black),
    ..rows.pos().map(row => if row [T] else [F]),
    table.hline(stroke: 0.5pt + black),
  )
}

Solutions for #link("https://www.math.cmu.edu/~mradclif/teaching/127S19/Homework/Jan24.pdf", [Homework 1]).
If you think I made a mistake, please
#link("https://github.com/bramadityaw/cmu-math-127-homework/issues", [open an issue]).

1. Prove De Morgan’s Laws as stated in Theorem 2 in the Propositional Logic notes.

  Answer:

  _Proof_. To prove Theorem 2.1, consider the following truth table:

  #let headers = ($p$, $q$, $not p$, $not q$, $p and q$, $not (p and q)$, $(not p) or (not q)$)
  #figure(
    truth-table(
      headers: headers,
      true, true, false, false, true, false, false,
      true, false, false, true, false, true, true,
      false, true, true, false, false, true, true,
      false, false, true, true, false, true, true,
    )
  )

  Notice how the truth values of the columns corresponding to $not (p and q)$, $(not p) or (not q)$ are identical.
  To prove Theorem 2.2, we construct another truth table:

  #let headers = (
    $p$,   $q$,   $not p$, $not q$, $p or q$, $not (p or q)$, $(not p) and (not q)$
  )
  #figure(
    truth-table(
      headers: headers,
      true,  true,  false,   false,   true,      false,          false,
      true,  false, false,   true,    true,      false,          false,
      false, true,  true,    false,   true,      false,          false,
      false, false, true,    true,    false,     true,           true,
    )
  )

  Notice again how the truth values of the columns corresponding to $not (p or q)$, $(not p) and (not q)$
  are identical. $ballot$

2. Prove that $p arrow.l.r.double.long q$ is logically equivalent to
   $(p arrow.r.double q) and (q arrow.r.double p)$.

  TODO

3. Write the following statement as a proposition using propositional variables and logical operators.
   You may assume that “x is odd” is the logical negation of “x is even.”

  #quote(block: true,box(width: 80%)[
    Let $x$ be a positive integer. Then $x = 2$, or $x$ is even and $x > 2$, or $x$ is odd and prime, or
    $x$ is odd and composite
  ])

  TODO

7. Prove the following proposition:
  #quote(block: true,box(width: 80%)[
    Let $d, a, b, u, v$ be positive integers. If $a$ is divisible by $d$ and $b$ is divisible by $d$, then
    $a u plus b v$ is divisible by $d$.
  ])

  Answer:

  _Proof_. Let $m$ be the quotient of $a$ divided by $d$ and $n$ be the quotient of $b$ divided by $d$.
  From there, we have $a eq m d$ and $b eq n d$.
  We prove the proposition by first substituting $a$ with $m d$ and $b$ with $n d$. After simplifying,
  we apply the distributive law.

  #figure[
    $a u plus b v eq (m d) u plus (n d) v$

    $a u plus b v eq m d u plus n d v$

    $a u plus b v eq d (m u plus n v)$
  ]

  As $d$ is a factor of $a u plus b v$, $a u plus b v$ is divisible by $d$. $ballot$
