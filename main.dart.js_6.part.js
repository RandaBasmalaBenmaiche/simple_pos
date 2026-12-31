((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,D,B,F,A={YH:function YH(d,e){this.d=d
this.b=e
this.a=null},ZB:function ZB(d){this.a=d},anJ:function anJ(){},C1:function C1(d,e,f){this.a=d
this.b=e
this.c=f},Ju:function Ju(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
bfm(d,e,f,g,h,i,j){var y,x,w,v,u,t,s
if(g==null)y=null
else y=g
x=j==null
if(!x||h!=null){if(f==null)x=null
else{w=f.a
v=x?w:D.n.an(j,w,f.b)
u=f.b
x=x?u:D.n.an(j,w,u)
w=h==null
u=f.c
t=w?u:D.n.an(h,u,f.d)
s=f.d
x=new B.hs(v,x,t,w?s:D.n.an(h,u,s))}if(x==null)x=B.anK(h,j)}else x=f
return new A.a_p(e,d,i,y,x)},
a_p:function a_p(d,e,f,g,h){var _=this
_.d=d
_.e=e
_.f=f
_.r=g
_.x=h
_.a=_.b=null}},E
J=c[1]
C=c[0]
D=c[2]
B=c[13]
F=c[16]
A=a.updateHolder(c[11],A)
E=c[18]
A.YH.prototype={
dw(d,e,f){var y,x=this,w=e.b,v=w===1/0,u=e.d,t=u===1/0,s=x.b
if(s!=null){s.dw(d,new B.hs(0,w,0,u),!0)
if(v)w=s.a.c
else w=1/0
if(t)u=s.a.d
else u=1/0
x.a=e.KW(u,w)
B.xM(d)
w=s.a
u=w.c
w=w.d
y=x.a
y.toString
s.a=x.d.ts(new B.ds(u,w),y)}else{w=v?0:1/0
x.a=e.KW(t?0:1/0,w)}},
jE(d,e){return this.dw(d,e,!1)},
fL(d){this.l5(d)
this.XY(d)}}
A.ZB.prototype={
pt(d){},
qR(d){}}
A.anJ.prototype={}
A.C1.prototype={
l(d,e){var y=this
if(e==null)return!1
if(y===e)return!0
if(J.af(e)!==C.I(y))return!1
return e instanceof A.C1&&e.a.l(0,y.a)&&e.b===y.b&&e.c===y.c},
gv(d){return this.a.B(0)+D.n.gv(this.b)+C.eG(this.c)}}
A.Ju.prototype={
ah8(d,e,f,g){var y,x,w,v=this,u="0 j ",t=v.a,s=v.b
if(t.l(0,s)){y=v.c
y=s.l(0,y)&&y.l(0,v.d)}else y=!1
if(y){s=t.c
if(s===E.Vy)return
switch(g.a){case 0:s.pt(d)
y=d.b
y.mV(t.a)
y.mU(t.b)
t=e.c/2
x=e.d/2
y.aUr(e.a+t,e.b+x,t,x)
y.l4()
s.qR(d)
break
case 1:if(f!=null){s.pt(d)
y=d.b
y.e.bK(new C.aZ(u))
y.OO(4)
y.mV(t.a)
y.mU(t.b)
f.aU(d,e)
y.l4()
s.qR(d)
return}s.pt(d)
y=d.b
y.e.bK(new C.aZ(u))
y.OO(4)
y.mV(t.a)
y.mU(t.b)
y.E2(e)
y.l4()
s.qR(d)
break}return}y=d.b
x=y.e
x.bK(new C.aZ("2 J "))
y.OO(4)
x.bK(new C.aZ(u))
x=t.c
if(x.a){x.pt(d)
y.mV(t.a)
y.mU(t.b)
t=e.a
w=e.b+e.d
y.kR(0,t,w)
y.jF(0,t+e.c,w)
y.l4()
x.qR(d)}t=v.d
x=t.c
if(x.a){x.pt(d)
y.mV(t.a)
y.mU(t.b)
t=e.a+e.c
w=e.b
y.kR(0,t,w+e.d)
y.jF(0,t,w)
y.l4()
x.qR(d)}t=s.c
if(t.a){t.pt(d)
y.mV(s.a)
y.mU(s.b)
s=e.a
x=e.b
y.kR(0,s+e.c,x)
y.jF(0,s,x)
y.l4()
t.qR(d)}t=v.c
s=t.c
if(s.a){s.pt(d)
y.mV(t.a)
y.mU(t.b)
t=e.a
x=e.b
y.kR(0,t,x+e.d)
y.jF(0,t,x)
y.l4()
s.qR(d)}}}
A.a_p.prototype={
K(d){var y=this,x=y.d,w=y.e
if(w!=null)x=new A.YH(w,x)
x=new B.a47(y.f,x)
w=y.r
if(w!=null)x=new B.a_U(w,F.zh,x)
w=y.x
if(w!=null)x=new B.Ka(w,x)
return x}}
var z=a.updateTypes([]);(function aliases(){var y=A.Ju.prototype
y.an_=y.ah8})();(function inheritance(){var y=a.inherit,x=a.inheritMany
y(A.YH,B.Fj)
x(C.K,[A.ZB,A.anJ,A.C1])
y(A.Ju,A.anJ)
y(A.a_p,B.Ft)})()
C.pU(b.typeUniverse,JSON.parse('{"YH":{"fk":[],"cI":[]},"a_p":{"fk":[],"cI":[]}}'));(function constants(){E.Vy=new A.ZB(!1)
E.qj=new A.ZB(!0)
E.xz=new B.hs(0,1/0,0,1/0)})()};
(a=>{a["3xuMJqt6CLhlJKLKQRy3eoKk+Mc="]=a.current})($__dart_deferred_initializers__);