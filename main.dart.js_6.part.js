((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,D,B,F,A={Z7:function Z7(d,e){this.d=d
this.b=e
this.a=null},a_1:function a_1(d){this.a=d},aof:function aof(){},Cj:function Cj(d,e,f){this.a=d
this.b=e
this.c=f},JO:function JO(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
bgK(d,e,f,g,h,i,j){var y,x,w,v,u,t,s
if(g==null)y=null
else y=g
x=j==null
if(!x||h!=null){if(f==null)x=null
else{w=f.a
v=x?w:D.n.ao(j,w,f.b)
u=f.b
x=x?u:D.n.ao(j,w,u)
w=h==null
u=f.c
t=w?u:D.n.ao(h,u,f.d)
s=f.d
x=new B.hv(v,x,t,w?s:D.n.ao(h,u,s))}if(x==null)x=B.aog(h,j)}else x=f
return new A.a_Q(e,d,i,y,x)},
a_Q:function a_Q(d,e,f,g,h){var _=this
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
A.Z7.prototype={
dB(d,e,f){var y,x=this,w=e.b,v=w===1/0,u=e.d,t=u===1/0,s=x.b
if(s!=null){s.dB(d,new B.hv(0,w,0,u),!0)
if(v)w=s.a.c
else w=1/0
if(t)u=s.a.d
else u=1/0
x.a=e.Le(u,w)
B.y2(d)
w=s.a
u=w.c
w=w.d
y=x.a
y.toString
s.a=x.d.tC(new B.dv(u,w),y)}else{w=v?0:1/0
x.a=e.Le(t?0:1/0,w)}},
jK(d,e){return this.dB(d,e,!1)},
fN(d){this.lb(d)
this.Yd(d)}}
A.a_1.prototype={
px(d){},
qW(d){}}
A.aof.prototype={}
A.Cj.prototype={
l(d,e){var y=this
if(e==null)return!1
if(y===e)return!0
if(J.af(e)!==C.I(y))return!1
return e instanceof A.Cj&&e.a.l(0,y.a)&&e.b===y.b&&e.c===y.c},
gv(d){return this.a.B(0)+D.n.gv(this.b)+C.eH(this.c)}}
A.JO.prototype={
ahE(d,e,f,g){var y,x,w,v=this,u="0 j ",t=v.a,s=v.b
if(t.l(0,s)){y=v.c
y=s.l(0,y)&&y.l(0,v.d)}else y=!1
if(y){s=t.c
if(s===E.VQ)return
switch(g.a){case 0:s.px(d)
y=d.b
y.n2(t.a)
y.n1(t.b)
t=e.c/2
x=e.d/2
y.aVi(e.a+t,e.b+x,t,x)
y.la()
s.qW(d)
break
case 1:if(f!=null){s.px(d)
y=d.b
y.e.bN(new C.b0(u))
y.P3(4)
y.n2(t.a)
y.n1(t.b)
f.aU(d,e)
y.la()
s.qW(d)
return}s.px(d)
y=d.b
y.e.bN(new C.b0(u))
y.P3(4)
y.n2(t.a)
y.n1(t.b)
y.Ec(e)
y.la()
s.qW(d)
break}return}y=d.b
x=y.e
x.bN(new C.b0("2 J "))
y.P3(4)
x.bN(new C.b0(u))
x=t.c
if(x.a){x.px(d)
y.n2(t.a)
y.n1(t.b)
t=e.a
w=e.b+e.d
y.kX(0,t,w)
y.jL(0,t+e.c,w)
y.la()
x.qW(d)}t=v.d
x=t.c
if(x.a){x.px(d)
y.n2(t.a)
y.n1(t.b)
t=e.a+e.c
w=e.b
y.kX(0,t,w+e.d)
y.jL(0,t,w)
y.la()
x.qW(d)}t=s.c
if(t.a){t.px(d)
y.n2(s.a)
y.n1(s.b)
s=e.a
x=e.b
y.kX(0,s+e.c,x)
y.jL(0,s,x)
y.la()
t.qW(d)}t=v.c
s=t.c
if(s.a){s.px(d)
y.n2(t.a)
y.n1(t.b)
t=e.a
x=e.b
y.kX(0,t,x+e.d)
y.jL(0,t,x)
y.la()
s.qW(d)}}}
A.a_Q.prototype={
K(d){var y=this,x=y.d,w=y.e
if(w!=null)x=new A.Z7(w,x)
x=new B.a4x(y.f,x)
w=y.r
if(w!=null)x=new B.a0j(w,F.zp,x)
w=y.x
if(w!=null)x=new B.Ku(w,x)
return x}}
var z=a.updateTypes([]);(function aliases(){var y=A.JO.prototype
y.anx=y.ahE})();(function inheritance(){var y=a.inherit,x=a.inheritMany
y(A.Z7,B.FA)
x(C.M,[A.a_1,A.aof,A.Cj])
y(A.JO,A.aof)
y(A.a_Q,B.FK)})()
C.q3(b.typeUniverse,JSON.parse('{"Z7":{"fo":[],"cL":[]},"a_Q":{"fo":[],"cL":[]}}'));(function constants(){E.VQ=new A.a_1(!1)
E.qm=new A.a_1(!0)
E.xF=new B.hv(0,1/0,0,1/0)})()};
(a=>{a["pui9TXZ8vJXUOtXYiKwJuTfhirA="]=a.current})($__dart_deferred_initializers__);