((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var C,F,D,E,A={
bC5(d,e,f){return new A.CO(B.hE,f,B.ks,e,B.lb,new A.yg(),d)},
ZB:function ZB(d,e){this.a=d
this.b=e},
azD:function azD(d,e){this.a=d
this.b=e},
a9s:function a9s(d,e){this.a=d
this.b=e},
yg:function yg(){this.b=this.a=0},
LT:function LT(){},
CO:function CO(d,e,f,g,h,i,j){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.w=h
_.x=i
_.b=j
_.a=null},
acN:function acN(){},
Nz:function Nz(){}},B
C=c[0]
F=c[2]
D=c[13]
E=c[16]
A=a.updateHolder(c[12],A)
B=c[20]
A.ZB.prototype={
G(){return"Axis."+this.b}}
A.azD.prototype={
G(){return"MainAxisSize."+this.b}}
A.a9s.prototype={
G(){return"VerticalDirection."+this.b}}
A.yg.prototype={
fi(d){this.a=d.a
this.b=d.b},
bx(d){var y=new A.yg()
y.a=this.a
y.b=this.b
return y},
k(d){return C.I(this).k(0)+" first:"+this.a+" last:"+this.b}}
A.LT.prototype={
Rz(d){switch(this.d.a){case 0:return d.a.d
case 1:return d.a.c}},
RD(d){switch(this.d.a){case 0:return d.a.c
case 1:return d.a.d}},
dB(b2,b3,b4){var y,x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null,a7=a5.d,a8=a7===B.qe?b3.b:b3.d,a9=a8<1/0,b0=a5.x,b1=b0.a
for(y=a5.b,x=F.m.h4(y,b1),w=x.length,v=a7===B.hE,u=a7.a,t=a5.r,s=t===E.a_H,r=b3.b,q=b3.d,p=0,o=0,n=0,m=0;m<x.length;x.length===w||(0,C.z)(x),++m){l=x[m]
k=a6
if(s)switch(u){case 0:k=new D.hv(0,1/0,q,q)
break
case 1:k=new D.hv(r,r,0,1/0)
break}else switch(u){case 0:k=new D.hv(0,1/0,0,q)
break
case 1:k=new D.hv(0,r,0,1/0)
break}l.dB(b2,k,!0)
n+=a5.RD(l)
o=Math.max(o,a5.Rz(l))
if(v&&n>q)break;++b1}b0.b=b1
j=b1-b0.a
Math.max(0,(a9?a8:0)-n)
i=a9&&a5.f===B.ks?a8:n
h=C.cr()
switch(u){case 0:h.b=b3.be(new D.dv(i,o))
g=h.bb().a
o=h.bb().b
break
case 1:h.b=b3.be(new D.dv(o,i))
g=h.bb().b
o=h.bb().a
break
default:g=a6}x=h.bb()
a5.a=new D.eq(0,0,x.a,x.b)
f=Math.max(0,g-n)
e=C.cr()
d=D.y2(b2)
x=a5.w
w=a5.a9x(a7,d,x)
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
a1=e.bb()/2
break
case 5:e.b=j>0?f/(j+1):0
a1=e.bb()
break
default:a1=a6}a2=a0?g-a1:a1
for(b0=F.m.c7(y,b0.a,b0.b),y=b0.length,w=t.a,v=o/2,t=t===E.zb,s=e.a,m=0;m<y;++m){l=b0[m]
switch(w){case 0:case 1:a3=a5.a9x(a5.aWp(a7),d,x)===t?0:o-a5.Rz(l)
break
case 2:a3=v-a5.Rz(l)/2
break
case 3:a3=0
break
default:a3=a6}if(a0)a2-=a5.RD(l)
switch(u){case 0:r=a5.a
q=r.a
r=r.b
a4=l.a
l.a=new D.eq(q+a2,r+a3,a4.c,a4.d)
break
case 1:r=l.a
l.a=new D.eq(a3,a2,r.c,r.d)
break}if(a0){r=e.b
if(r===e)C.V(C.jG(s))
a2-=r}else{r=a5.RD(l)
q=e.b
if(q===e)C.V(C.jG(s))
a2+=r+q}}},
jK(d,e){return this.dB(d,e,!1)},
aWp(d){switch(d.a){case 0:return B.hE
case 1:return B.qe}},
a9x(d,e,f){switch(d.a){case 0:switch(e){case E.iP:return!0
case E.fq:return!1
case null:case void 0:return null}break
case 1:switch(f){case B.lb:return!1
case B.btj:return!0
case null:case void 0:return null}break}},
fN(d){var y,x,w,v,u,t=this
t.lb(d)
y=C.ew()
x=t.a
w=x.a
x=x.b
y.dL(w,x,0,1)
x=d.b
x.fC()
x.ra(0,y)
for(w=t.x,w=F.m.c7(t.b,w.a,w.b),v=w.length,u=0;u<w.length;w.length===v||(0,C.z)(w),++u)w[u].fN(d)
x.pe(0)},
gns(){return this.d===B.hE},
gtx(){return!0},
u_(d,e){this.x.a=e.b},
fC(){return this.x}}
A.CO.prototype={}
A.acN.prototype={}
A.Nz.prototype={}
var z=a.updateTypes([]);(function inheritance(){var y=a.mixin,x=a.inheritMany,w=a.inherit
x(C.pT,[A.ZB,A.azD,A.a9s])
w(A.yg,D.GK)
w(A.Nz,D.cL)
w(A.acN,A.Nz)
w(A.LT,A.acN)
w(A.CO,A.LT)
y(A.acN,D.fo)})()
C.q3(b.typeUniverse,JSON.parse('{"LT":{"fo":[],"cL":[]},"CO":{"fo":[],"cL":[]},"Nz":{"cL":[]}}'));(function constants(){var y=a.makeConstList
B.qe=new A.ZB(0,"horizontal")
B.hE=new A.ZB(1,"vertical")
B.bvT=y([],C.a3("y<cL>"))
B.ks=new A.azD(1,"max")
B.btj=new A.a9s(0,"up")
B.lb=new A.a9s(1,"down")})()};
(a=>{a["ehZtVQ8evGPofCPKK4chGdg0khA="]=a.current})($__dart_deferred_initializers__);