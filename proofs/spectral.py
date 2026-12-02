"""Jacobi recurrence and exact polynomial inequalities for six-element prefixes."""
from sympy import QQ
from sympy.polys.rings import ring
from fractions import Fraction


TARGET = (65,23,112,9)


def tail(d,l,w,seed=TARGET):
    # d and l are rational scalars or polynomial-ring elements.
    q = Fraction(1,4)
    a,b,c,h=seed
    T = [w**3+(3*l-2)*w-a*q*(l-1)*(l-2)*w,
         -(d+1)*2*q*(b*(w*w+l)-c*q*l*(l-1)),
         h*q*(d+1)*(d+2)*w]
    U = [a*q*l*(l-1)*(l-2)-(3+2*a*q)*(l-2)*(w*w+l),
         (b+c*q)*(d+1)*(l-1)*w, -h*q*(d+1)*(d+2)*l]
    raw = [0*w for _ in range(5)]
    for s in range(3):
        alpha,r = 1+2*s,3-s
        raw[s] += alpha*T[s]
        raw[s+1] += 2*U[s]
        raw[s+2] += (alpha-2*r)*T[s]
    # D! / 2^D times P_(D-j) equals fall(D,j)/2^j times M_(D-j).
    factor = 1
    for j in range(5):
        raw[j] *= factor
        factor = factor*(d-j)*2*q
    # Back-substitute the monic recurrence down to M_(D-3), M_(D-4).
    for j in range(3):
        raw[j+1] += w*raw[j]
        raw[j+2] -= (d-j-1)*(d-j+2*l)*q*raw[j]
    return raw[3],-raw[4]


def symbolic(low=None,seed=TARGET):
    base,u,v=ring('u,v',QQ)
    outer,w=ring('w',base)
    d,l = (outer.ground_new(u+4+v),outer.ground_new(v+8)) if low is None else (outer.ground_new(u+4),outer(low))
    a,b=tail(d,l,w,seed)
    coeff=lambda f,j:f.get((j,),base.zero)
    bound=2*(d+l)
    evaluate=lambda p:sum(coeff(p,i)*((bound.get((0,),base.zero))**i) for i in range(p.degree()+1))
    av,bv=evaluate(a),evaluate(b)
    gap=(d+l).get((0,),base.zero)
    a0,a2,a4,a6=[coeff(a,j) for j in (0,2,4,6)]
    b1,b3,b5=[coeff(b,j) for j in (1,3,5)]
    slope=a6*(b3*b3-b5*b1)-a4*b3*b5+a2*b5*b5
    offset=a6*b3*b1-a4*b1*b5+a0*b5*b5
    assert a.degree()==6 and a6==1 and b.degree()==5
    assert all(j%2==0 for j, in a) and all(j%2==1 for j, in b)
    tests=[-bv,bv-gap*av,-a0,b1,-b3,b5,-b3*offset+b1*slope,-b3*offset+2*b1*slope]
    for j,test in enumerate(tests):
        assert test.get((0,0),0)>0 and all(c>0 for c in test.values()), (seed,low,j)
    return [len(test) for test in tests]
