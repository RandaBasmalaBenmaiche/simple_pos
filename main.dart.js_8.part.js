((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var C,F,D,E,A={
bAH(d,e,f){return new A.Cw(B.hD,f,B.ko,e,B.l6,new A.y_(),d)},
Za:function Za(d,e){this.a=d
this.b=e},
az7:function az7(d,e){this.a=d
this.b=e},
a9_:function a9_(d,e){this.a=d
this.b=e},
y_:function y_(){this.b=this.a=0},
Ly:function Ly(){},
Cw:function Cw(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.b=j
_.a=null},
acl:function acl(){},
Nc:function Nc(){}},B
C=c[0]
F=c[2]
D=c[13]
E=c[16]
A=a.updateHolder(c[12],A)
B=c[20]
A.Za.prototype={
G(){return"Axis."+this.b}}
A.az7.prototype={
G(){return"MainAxisSize."+this.b}}
A.a9_.prototype={
G(){return"VerticalDirection."+this.b}}
A.y_.prototype={
fA(d){this.a=d.a
this.b=d.b},
bx(d){var y=new A.y_()
y.a=this.a
y.b=this.b
return y},
k(d){return C.I(this).k(0)+" first:"+this.a+" last:"+this.b}}
A.Ly.prototype={
Rk(d){switch(this.d.a){case 0:return d.a.d
case 1:return d.a.c}},
Ro(d){switch(this.d.a){case 0:return d.a.c
case 1:return d.a.d}},
dw(b2,b3,b4){var y,x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null,a7=a5.d,a8=a7===B.qb?b3.b:b3.d,a9=a8<1/0,b0=a5.x,b1=b0.a
for(y=a5.b,x=F.m.h2(y,b1),w=x.length,v=a7===B.hD,u=a7.a,t=a5.r,s=t===E.a_q,r=b3.b,q=b3.d,p=0,o=0,n=0,m=0;m<x.length;x.length===w||(0,C.z)(x),++m){l=x[m]
k=a6
if(s)switch(u){case 0:k=new D.hs(0,1/0,q,q)
break
case 1:k=new D.hs(r,r,0,1/0)
break}else switch(u){case 0:k=new D.hs(0,1/0,0,q)
break
case 1:k=new D.hs(0,r,0,1/0)
break}l.dw(b2,k,!0)
n+=a5.Ro(l)
o=Math.max(o,a5.Rk(l))
if(v&&n>q)break;++b1}b0.b=b1
j=b1-b0.a
Math.max(0,(a9?a8:0)-n)
i=a9&&a5.f===B.ko?a8:n
h=C.cw()
switch(u){case 0:h.b=b3.bj(new D.ds(i,o))
g=h.be().a
o=h.be().b
break
case 1:h.b=b3.bj(new D.ds(o,i))
g=h.be().b
o=h.be().a
break
default:g=a6}x=h.be()
a5.a=new D.em(0,0,x.a,x.b)
f=Math.max(0,g-n)
e=C.cw()
d=D.xM(b2)
x=a5.w
w=a5.a95(a7,d,x)
a0=w===!1
a1=0
switch(a5.e.a){case 0:e.b=0
break
case 1:e.b=0
a1=f
break
case 2:a1=f/2
e.b=0
break
case 3:e.b=j>1?f/(j-1):0
break
case 4:e.b=j>0?f/j:0
a1=e.be()/2
break
case 5:e.b=j>0?f/(j+1):0
a1=e.be()
break
default:a1=a6}a2=a0?g-a1:a1
for(b0=F.m.c2(y,b0.a,b0.b),y=b0.length,w=t.a,v=o/2,t=t===E.z4,s=e.a,m=0;m<y;++m){l=b0[m]
switch(w){case 0:case 1:a3=a5.a95(a5.aVx(a7),d,x)===t?0:o-a5.Rk(l)
break
case 2:a3=v-a5.Rk(l)/2
break
case 3:a3=0
break
default:a3=a6}if(a0)a2-=a5.Ro(l)
switch(u){case 0:r=a5.a
q=r.a
r=r.b
a4=l.a
l.a=new D.em(q+a2,r+a3,a4.c,a4.d)
break
case 1:r=l.a
l.a=new D.em(a3,a2,r.c,r.d)
break}if(a0){r=e.b
if(r===e)C.W(C.jB(s))
a2-=r}else{r=a5.Ro(l)
q=e.b
if(q===e)C.W(C.jB(s))
a2+=r+q}}},
jE(d,e){return this.dw(d,e,!1)},
aVx(d){switch(d.a){case 0:return B.hD
case 1:return B.qb}},
a95(d,e,f){switch(d.a){case 0:switch(e){case E.iL:return!0
case E.fl:return!1
case null:case void 0:return null}break
case 1:switch(f){case B.l6:return!1
case B.bsz:return!0
case null:case void 0:return null}break}},
fL(d){var y,x,w,v,u,t=this
t.l5(d)
y=C.et()
x=t.a
w=x.a
x=x.b
y.dH(w,x,0,1)
x=d.b
x.fw()
x.r2(0,y)
for(w=t.x,w=F.m.c2(t.b,w.a,w.b),v=w.length,u=0;u<w.length;w.length===v||(0,C.z)(w),++u)w[u].fL(d)
x.pa(0)},
gnn(){return this.d===B.hD},
gtm(){return!0},
tR(d,e){this.x.a=e.b},
fw(){return this.x}}
A.Cw.prototype={}
A.acl.prototype={}
A.Nc.prototype={}
var z=a.updateTypes([]);(function inheritance(){var y=a.mixin,x=a.inheritMany,w=a.inherit
x(C.pJ,[A.Za,A.az7,A.a9_])
w(A.y_,D.Gs)
w(A.Nc,D.cI)
w(A.acl,A.Nc)
w(A.Ly,A.acl)
w(A.Cw,A.Ly)
y(A.acl,D.fk)})()
C.pU(b.typeUniverse,JSON.parse('{"Ly":{"fk":[],"cI":[]},"Cw":{"fk":[],"cI":[]},"Nc":{"cI":[]}}'));(function constants(){var y=a.makeConstList
B.qb=new A.Za(0,"horizontal")
B.hD=new A.Za(1,"vertical")
B.bv5=y([],C.a5("y<cI>"))
B.ko=new A.az7(1,"max")
B.bsz=new A.a9_(0,"up")
B.l6=new A.a9_(1,"down")})()};
(a=>{a["h/4lcB//hp4UtG80JZWf06Y/d3o="]=a.current})($__dart_deferred_initializers__);