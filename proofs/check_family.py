"""Replay the all-k coefficient inequalities and compare spectral slices to trees."""
if not __debug__:
    raise RuntimeError("Run with Python assertions enabled for exact verification.")

import json
from math import comb
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from insertion import rows_for, states_for
from roots import sturm
from spectral import QQ, ring, tail, symbolic


def rotated_row(k, e, seed):
    L=(7+k-e)//2
    D=k-L+3
    assert L>=3 and D>=4
    R,w=ring('w',QQ)
    a,b=tail(R(D),R(L),w,seed)
    m0,m1=R.one,w
    for n in range(2,D-2):
        m0,m1=m1,w*m1-QQ((n-1)*(n+2*L),4)*m0
    p=a*m1-b*m0
    # Apply p(rotation) to tau^L in the basis b^j tau^(L-j).
    power=[QQ(1)]+[QQ(0)]*L
    h=[QQ(0)]*(L+1)
    for j in range(p.degree()+1):
        for i,coef in enumerate(power):
            h[i]+=p.get((j,),0)*coef
        power=[(L-i+1)*(power[i-1] if i else 0)
               -(i+1)*(power[i+1] if i<L else 0) for i in range(L+1)]
    row=[QQ(0)]*(L+1-k%2)
    for i,c in enumerate(h):
        if not c:continue
        assert (L-i)%2==k%2
        exp=(L-i)//2
        for t in range(i+1):
            row[t+exp]+=c*(-4)**exp*comb(i,t)
    return row


def seeds():
    for mask in range(32):
        cuts=[0]+[j for j in range(1,6) if mask & (1<<(j-1))]+[6]
        parts=tuple(b-a for a,b in zip(cuts,cuts[1:]))
        states=states_for(parts)
        a=states[1,4,2]-3
        b=states[3,4,0]
        c=states[3,2,2]-2*b
        h=states[5,2,0]
        assert states=={(1,6,0):1,(1,0,6):1,(1,4,2):a+3,(1,2,4):a+3,
                        (3,4,0):b,(3,0,4):b,(3,2,2):2*b+c,(5,2,0):h,(5,0,2):h}
        yield parts,(a,b,c,h)


def check():
    table=list(seeds())
    assert len(table)==32 and len(set(seed for _,seed in table))==16
    distinct=sorted(set(seed for _,seed in table))
    monomials=0
    for seed in distinct:
        for low in [3,4,5,6,7,None]:
            monomials+=sum(symbolic(low,seed))
    boundaries=compared=0
    for parts,seed in table:
        # The target family also carries a deeper independent agreement check.
        max_k=40 if parts==(2,2,2) else 12
        for k in range(1,max_k+1):
            for i,row in rows_for(parts+(k,)).items():
                e=2*i+(1-k%2)
                L=(7+k-e)//2
                D=k-L+3
                if k<=7:
                    degree,real=sturm(row)
                    assert degree==real
                    boundaries+=1
                if L>=3 and D>=4:
                    spectral=rotated_row(k,e,seed)
                    assert spectral[0] and len(spectral)==len(row)
                    assert all(a*row[0]==b*spectral[0] for a,b in zip(spectral,row)), (parts,k,i)
                    compared+=1
    return dict(prefixes=len(table), distinct_seeds=len(distinct),
                symbolic_inequalities=8*6*len(distinct), positive_monomial_occurrences=monomials,
                boundary_rows=boundaries,spectral_rows_compared=compared,
                parameters=[{'prefix':p,'seed':s} for p,s in table])


if __name__=='__main__':
    result=json.loads(json.dumps(check()))
    dest=Path(__file__).resolve().parents[1]/'results'/'six-prefix.json'
    if '--record' in sys.argv:
        dest.write_text(json.dumps(result,indent=2)+'\n')
    else:
        assert result==json.loads(dest.read_text())
    print({k:v for k,v in result.items() if k!='parameters'})
