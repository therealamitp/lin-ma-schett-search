# How the exact counts were obtained

For an old tree use raw marks x for an even-degree even-level vertex, y for an even-degree odd-level vertex, and z for an odd-degree vertex. The initial one-vertex tree has weight x. Removing every occurrence of the greatest label recovers the unique earlier tree. At each old vertex the new children and their ordered descendants form a greatest-label forest appended after all old children. This gives a reversible decoration at each old vertex. Equal-label siblings may carry different subtrees in either order.

With formal variable q counting added vertices, the decorated site series are
$$
 X=x+qYZ,\quad Y=y+qXZ,\quad Z=z+qXY.
$$
For instance a previously even-degree even-level vertex has a sequence of new children, each with weight qY. An even number of children retains the x mark, and an odd number changes it to z. Its series is (x+zqY)/(1−q²Y²). An originally odd-degree even-level vertex has series (z+xqY)/(1−q²Y²)=z+qYX. The same calculation with x and y exchanged gives the same odd-site series. This proves the displayed system regardless of the level of an old odd vertex. Appending a block of size k substitutes X,Y,Z in the raw polynomial and extracts the coefficient of qᵏ.

[insertion.py](../insertion.py) uses the three-type Lagrange determinant, prior art in Schubr's Theorem 3.1. Starting with source exponents s₁,s₂,s₃, suppose nᵢ sites of type i have been expanded, with sum k. Set dᵢ=sᵢ+k−nᵢ, Fᵢ=binom(dᵢ,nᵢ), and Gᵢ=binom(dᵢ−1,nᵢ−1) for 0<nᵢ≤dᵢ and zero otherwise. The destination exponents are sᵢ+k−2nᵢ. The transition count is
$$
 F_1F_2F_3-G_1G_2F_3-G_1F_2G_3-F_1G_2G_3-2G_1G_2G_3.
$$
To obtain this expression, expand the Lagrange determinant with diagonal ones and off-diagonal entries −uⱼ/(1+uⱼ). Extracting a marked column from (1+uⱼ)ᵈʲ gives Gⱼ in place of Fⱼ. The two three-cycles have the same negative sign. This division-free expression includes empty source classes. Valid raw exponents have parity 1+N, N, N modulo two at total size N, as follows by induction on block insertion. [Schubr, Theorem 3.1](https://doi.org/10.5281/zenodo.24734043)

The original [pilot](../pilot.py) uses a different decomposition, splitting the inventory between the children and later siblings of the first forest root. [controls.py](../controls.py) also explicitly inserts one greatest-label leaf at a time in every admissible position and deduplicates equal plane trees. Repeated removals of greatest-label leaves reach the base tree, proving this construction covers the legal trees. All three agree on every nonempty ordered composition up to size 7. The forest and block engines agree on every one of the 968 pilot rows. The full search checks the paper's product formula at every input. Neither the product formula nor symmetry alone is used as the root test.

[roots.py](../roots.py) first tries an integer sign certificate for a reciprocal polynomial. It strips one exact t+1 factor in odd degree. Each certified sign change strictly within (−1,0) supplies a distinct reciprocal root below −1. If these do not account for its degree, the program uses the exact primitive signed remainder chain. If f and f′ have a common factor, its degree is subtracted from deg f. Dividing the entire chain by that factor preserves endpoint variations, giving the distinct real-root count for the square-free part. Constants pass and zero slices are omitted. The repeated-root control (1+t)²(2+t)² has two distinct real roots. The artificial quartic [1,5,9,5,1] has zero real roots and D=−3.

[search.py](../search.py) traverses full ordered composition layers by prefix without identifying reordered parts. Within each completed composition the rows are visited in ascending slice order. Each manifest includes a SHA-256 of the stream of [parts,index,ascending coefficients], one compact JSON array plus a newline per row, along with degree totals and a quartic ranked by D/B². Ties use lexicographic part order and then the slice index. A first-block shard can be replayed with `python3 search.py --size 16 --first 7 --check results/size16-first7.json`. The separately seeded panel includes mixed repeated blocks, asymmetric prefixes, and 16 pseudorandom draws at each size before deduplication. Its 828 inputs overlap the complete layers where applicable.

The local pilot benchmark ran on CPython 3.8.10 with SymPy 1.13.3. The size-16 and size-17 searches took 7.1 and 13.5 seconds of elapsed time on the development machine while other jobs ran. These observations document throughput, with no hardware-independent runtime claim.
