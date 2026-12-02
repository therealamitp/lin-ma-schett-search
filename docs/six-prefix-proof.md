# Every six-element prefix admits an arbitrary final block

**Theorem.** Let π be any ordered composition of 6. For every integer K ≥ 1 and every slice index i, every nonzero reduced multiset Schett slice of (π,K) has only real nonpositive zeros.

This includes all slices of (2,2,2,K). The proof uses the angular insertion formula and the rotation-preservation result of Scott Schubr, edition 2, Lemmas 6.1, 6.2 and 6.5. Below we prove the additional spectral assertion required for six elements. The polynomial inequalities in the proof have a finite, exact certificate valid for unbounded integer parameters. The computational experiments at larger tree sizes are independent evidence. [Schubr, edition 2, PDF](https://research.luminaryoddities.org/real-stability-real-rooted-slices-multiset-schett-polynomials/v/2/files/Real_Stability_and_Real_Rooted_Slices_of_Multiset_Schett_Polynomials_Edition_2.pdf)

## 1. The starting trees

Mark even-degree vertices on even and odd levels by x and y, respectively, and all odd-degree vertices by z. Include the zero root. Set s=y²+z² and p=y²z². For each of the 32 ordered prefixes the raw generating polynomial is

$$
 x(s^3+a s p)+x^3(b s^2+c p)+h x^5 s.
$$

The four integers (a,b,c,h) come from direct counting. Every prefix and its tuple are listed in [the certificate](../results/six-prefix.json). There are 16 distinct tuples. For (2,2,2) the tuple is (65,23,112,9). The nine monomial counts sum to 360. The forest and block insertion algorithms give the same rows, and the explicit plane-tree enumeration checks the counts at this size. The check in the verifier reconstructs the full raw polynomial and compares every monomial, including its support.

## 2. Reduce an arbitrary block to one spectral polynomial

Fix a raw output x-exponent E and put
$$
 L=(7+K-E)/2,\qquad D=K-L+3,\qquad E=D-L+4.
$$
All output x-exponents have the same parity at fixed K, so a reduced slice fixes exactly one raw E. The total degree in the angular variables is L. If L<3, the reduced degree is at most two. Lin and Ma's Theorem 1.7 gives the nonnegative gamma expansion. In degree two this is a nonnegative combination of (1+t)² and t, which has only nonpositive real zeros. The degree-zero and degree-one cases follow immediately. For L≥3 and D<4, the relations E≥0 and K≥1 imply K≤7. All 1,184 nonzero rows for all 32 prefixes and K=1,…,7 pass an exact root count. This covers those boundaries, with overlap. [Lin and Ma, Theorem 1.7](https://arxiv.org/pdf/2104.10539)

Assume L≥3 and D≥4. Rotate with b₀=y²+z², 2yz=iτ and R=b₀∂τ−τ∂b₀. The three old rows have angular forms
$$
 H_0=b_0^3-(a/4)b_0\tau^2,\quad H_1=b b_0^2-(c/4)\tau^2,\quad H_2=h b_0 .
$$
For row j=0,1,2 its old x-exponent is α=1+2j, angular degree r=3−j, inserted angular power L−r, and spectral index D−j. Schubr's coefficient in Lemma 6.1 is proportional to
$$
 (-1/2)^{L-r}(E+L-r-1)!/[E!(L-r)!].
$$
Relative to row zero the three weights are 1, −(D+1)/(2(L−2)), and (D+1)(D+2)/(4(L−2)(L−1)). These relative weights are essential.

Let Pₘ be the coefficient of tᵐ in
$$
 (1+t^2)^{-(L+1)}\exp(2w\arctan t).
$$
Use Pₘ=0 for m<0. The same expression with exponent −L has coefficient Pₘ+Pₘ₋₂. Let Tⱼ(R)τᴸ and Uⱼ(R)τᴸ denote respectively τᴸ⁻ʳHⱼ and τᴸ⁻ʳRHⱼ multiplied by the row's relative weight and by L(L−1)(L−2). To verify these substitutions, R maps b₀ᵐτᴸ⁻ᵐ to (L−m)b₀ᵐ⁺¹τᴸ⁻ᵐ⁻¹−m b₀ᵐ⁻¹τᴸ⁻ᵐ⁺¹. Explicitly,

| j | Tⱼ(w) | Uⱼ(w) |
|---|---|---|
| 0 | w³+(3L−2)w−a(L−1)(L−2)w/4 | aL(L−1)(L−2)/4−(3+a/2)(L−2)(w²+L) |
| 1 | −(D+1)[b(w²+L)−cL(L−1)/4]/2 | (b+c/4)(D+1)(L−1)w |
| 2 | h(D+1)(D+2)w/4 | −h(D+1)(D+2)L/4 |

By Lemma 6.1, the rotated output is a nonzero scalar multiple of p(R)τᴸ, with
$$
 p(w)=\frac{D!}{2^D}\sum_{j=0}^2
 \big[(\alpha P_{D-j}+(\alpha-2r)P_{D-j-2})T_j
       +2P_{D-j-1}U_j\big].
$$
Here α and r take their row-specific values. Thus it suffices to show p has only real roots. Factoring p into real linear terms then allows repeated application of Lemma 6.2. When K is odd, the rotated homogeneous output has a common τ from yz. Removing it preserves real-rootedness before undoing the rotation by Lemma 6.5.

## 3. Isolate the three poles closest to zero

The monic polynomials Mₘ=m!Pₘ/2ᵐ satisfy M₀=1, M₁=w and
$$
 M_m=wM_{m-1}-\frac{(m-1)(m+2L)}4 M_{m-2}.
$$
Put n=D−3≥1. Three substitutions in the expression for p give
$$
 p=A M_n-B M_{n-1},\qquad
 A=w^6+a_4w^4+a_2w^2+a_0,\qquad B=b_5w^5+b_3w^3+b_1w .
$$
The function `tail` in [spectral.py](../proofs/spectral.py) gives these substitutions, retaining the exact scale. Define S=D+L, T=2S, and let m(w)=Mₙ₋₁(w)/Mₙ(w). This is an endpoint entry of the resolvent of the real symmetric tridiagonal matrix with diagonal zero and successive squared off-diagonals (j−1)(j+2L)/4 for j=2,…,n. Its partial fractions have positive residues of total mass one at the poles. Its poles lie strictly between −S and S. Indeed the maximum row sum is at most √((n−1)(n+2L))<S, also valid for n=1. Consequently m(T)≤1/(T−S)=1/S.

Section 4 certifies b₅>0, b₃<0, b₁>0, B(T)<0. The upward-opening quadratic Q(X)=b₅X²+b₃X+b₁ has one zero u in (0,T²) and another v>T². Write C(w)=w(w²−u), so B/C=b₅(w²−v).

We also certify A(0)<0 and A(√u)>0. To see how the second sign is checked without evaluating a radical, let
$$
 J=b_3^2-b_5 b_1-a_4 b_3 b_5+a_2 b_5^2,\quad
 I=b_3 b_1-a_4 b_1 b_5+a_0 b_5^2.
$$
Polynomial division gives b₅² A(√u)=I+Ju. Since −b₁/b₃=uv/(u+v), the number u is strictly between −b₁/b₃ and −2b₁/b₃. The two strict endpoint signs in Section 4 prove I+Ju>0. Therefore all three residues of A/C are positive. At zero, both A(0) and C′(0) are negative. At ±√u both numerator and derivative are positive.

Now divide p by C Mₙ and write
$$
 H(w)=\frac{p(w)}{C(w)M_n(w)}
     =\frac{A(w)}{C(w)}-b_5(w^2-v)m(w).
$$
Every finite pole is real, simple and inside (−T,T). Every residue is positive because w²<v at each pole of m. Coincident poles in the sum add their residues. The function H is odd and its polynomial part is monic cubic. One last certified inequality, B(T)−S A(T)>0, gives A(T)/B(T)>1/S, since B(T)<0. Thus H(T)=(B(T)/C(T))(A(T)/B(T)−m(T))<0.

Consider H(w)/(w²−T²). Its polynomial part is linear with slope one. All its finite poles have strictly negative residues. For an old pole the divisor is negative there. At T the residue is H(T)/(2T)<0 and oddness gives the same residue at −T. At any w with positive imaginary part, the linear term has positive imaginary part and each negative residue divided by w minus a real pole also has positive imaginary part. Conjugation handles the lower half-plane. The real factors of C Mₙ and w²−T² cannot hide a nonreal zero. This proves real-rootedness of p, and hence of the claimed slices.

## 4. The finite symbolic sign certificate

For each seed expand the following eight polynomials over the rationals:
$$
 -B(T),\quad B(T)-S A(T),\quad -a_0,\quad b_1,\quad -b_3,\quad b_5,
 \quad -b_3 I+b_1 J,\quad -b_3 I+2b_1 J.
$$
For each of L=3,4,5,6,7 substitute D=4+x. For L≥8 substitute L=8+y and D=4+x+y. These regions exhaust the parameters because E=D−L+4≥0. Every nonzero coefficient in every expansion is positive and each constant term is strictly positive. Since x,y≥0 this proves the eight signs throughout the required domain. The checker uses exact rational polynomial arithmetic, checks the degrees and parities of A and B, and asserts each coefficient sign. No floating-point approximation enters.

There are 16 × 6 × 8 = **768 inequalities**, with **11,568 positive monomial occurrences** in the expanded certificates. A separate reconstruction of p(R)τᴸ recovers **1,718** enumerated rows up to their common nonzero scalar. These reconstruction checks diagnose normalization mistakes. The quantifier over K follows from the polynomial identities and sign argument above.

Run `python3 replay.py` with the pinned SymPy dependency installed. The certificate includes the finite low-K boundary checks. The general angular insertion and preservation lemmas are used as published in Schubr's public research note. The argument here has not undergone independent peer review.
