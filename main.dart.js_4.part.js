((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,E,D,F,B={
bg_(d){return new C.fh(B.bFk(d),x.e)},
bFk(d){return function(){var w=d
var v=0,u=1,t=[],s,r
return function $async$bg_(e,f,g){if(f===1){t.push(g)
v=u}for(;;)switch(v){case 0:s=w.length,r=0
case 2:if(!(r<s)){v=4
break}v=5
return e.b=w[r],1
case 5:case 3:++r
v=2
break
case 4:return 0
case 1:return e.c=t.at(-1),3}}}},
lu:function lu(d,e){this.a=d
this.b=e},
alI:function alI(){this.d=this.c=null},
N:function N(d,e,f){this.a=d
this.b=e
this.c=f},
alJ:function alJ(){},
YG:function YG(){},
amb(d){return new B.YH(d)},
YH:function YH(d){this.a=d},
YI:function YI(d,e){this.a=d
this.b=e},
wE:function wE(d,e,f,g,h,i){var _=this
_.e=d
_.f=e
_.a=f
_.b=g
_.c=h
_.d=i},
am9:function am9(){},
ama:function ama(d){this.a=d},
a9l:function a9l(d,e,f,g,h,i,j){var _=this
_.b=d
_.c=e
_.d=f
_.e=g
_.f=h
_.r=i
_.w=j
_.a=null},
YJ:function YJ(d,e,f,g){var _=this
_.d=d
_.f=e
_.z=f
_.Q=g
_.a=_.b=null},
aPX:function aPX(d,e){this.a=d
this.b=e},
aPY:function aPY(d,e){this.a=d
this.b=e},
UY:function UY(d,e,f){this.a=d
this.b=e
this.c=f},
a8J:function a8J(){this.b=this.a=0},
a8I:function a8I(d,e,f,g){var _=this
_.f=d
_.w=e
_.z=f
_.b=g
_.a=null},
aiM:function aiM(){},
ake(d){var w,v,u
try{w=new B.alI().b1h(d)
v=C.eR(B.bO3(w),0,null)
return v}catch(u){return d}},
I7(d){var w=0,v=C.r(x.H),u,t,s,r,q
var $async$I7=C.n(function(e,f){if(e===1)return C.o(f,v)
for(;;)switch(w){case 0:if(d.length===0){w=1
break}t=D
s=C
r=B.bOq()
q=C
w=5
return C.d(D.bhj(),$async$I7)
case 5:w=4
return C.d(s.ako(r,new q.aeS(f,d),null,x.I,x.D),$async$I7)
case 4:w=3
return C.d(t.bhn(f),$async$I7)
case 3:case 1:return C.p(u,v)}})
return C.q($async$I7,v)},
bJn(d){var w=C.wR(d.a),v=D.be4()
v.Ua(D.beX(new B.b96(d,new D.FF(w,null)),F.oO))
return v.hC(0)},
b96:function b96(d,e){this.a=d
this.b=e},
bMC(d,e){var w
if(!e.a3(0,d))return!1
w=e.h(0,d)
return w[3].length!==0||w[2].length!==0},
bMB(d,e){var w
if(!e.a3(0,d))return!1
w=e.h(0,d)
return w[1].length!==0||w[2].length!==0},
bMD(d,e){if(!e.a3(0,d))return!1
return e.h(0,d)[2].length!==0},
bO3(d){var w,v,u,t,s,r=D.bjR(d).a,q=C.b([],x.t)
for(w=r.length,v=0;v<r.length;r.length===w||(0,C.z)(r),++v){u=r[v]
t=u.c
s=C.b(t.slice(0),C.a3(t))
t=u.a
if(t!==65535)s.push(t)
E.m.N(q,s)}return q}},A
J=c[1]
C=c[0]
E=c[2]
D=c[9]
F=c[12]
B=a.updateHolder(c[6],B)
A=c[16]
B.lu.prototype={}
B.alI.prototype={
aEt(){var w,v,u,t,s=this
if(s.c!=null)return
w=C.b([],x.s)
s.d=C.x(x.S,x.h)
for(v=0,u=0;u<286;++u){t=A.aWB[u]
if(A.We.aXq(t.a)){w.push("("+t.b+")")
s.d.j(0,v,t.c);++v}}if(w.length!==0)s.c=C.bS(E.m.bu(w,"|"),!0,!0)},
azn(d){var w=this.d
if(w==null)return null
return w.h(0,d)},
b1h(a3){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=this
if(a3.length===0)return""
w=C.b([],x.L)
for(v=0;v<B.bg_(a3).gp(0);++v){u=B.bg_(a3).bU(0,v)
t=$.bij()
if(t.b.test(u))continue
if(!A.ic.a3(0,u))w.push(new B.lu(u,-1))
else if(w.length===0)w.push(new B.lu(u,0))
else{s=E.m.gai(w)
if(s.b===-1)w.push(new B.lu(u,0))
else if(!B.bMC(u,A.ic))w.push(new B.lu(u,0))
else{t=s.a
if(!B.bMB(t,A.ic))w.push(new B.lu(u,0))
else if(s.b===3&&!B.bMD(t,A.ic))w.push(new B.lu(u,0))
else if(s.b===0){s.b=1
w.push(new B.lu(u,3))}else{s.b=2
w.push(new B.lu(u,3))}}}t=w.length
t=t>1&&w[t-2].a==="\u200d"
if(t)E.m.e2(w,w.length-2)}if(w.length!==0&&E.m.gai(w).a==="\u200d")w.pop()
a2.aEt()
if(a2.c!=null){t=$.bij()
r=C.ea(a3,t,"")
t=a2.c.va(0,r)
q=C.F(t,C.m(t).i("u.E"))
for(t=C.a3(q).i("cg<1>"),p=new C.cg(q,t),p=new C.bp(p,p.gp(0),t.i("bp<ab.E>")),t=t.i("ab.E");p.q();){o=p.d
o=(o==null?t.a(o):o).b
m=o.length-1
l=0
for(;;){if(!(l<m)){n=-1
break}k=l+1
if(o[k]!=null){n=l
break}l=k}if(n===-1)continue
j=a2.azn(n)
if(j==null)continue
i=o.index
h=i+o[0].length
o=w.length
if(i>=o||h>o)continue
g=w[i].b
f=w[h-1].b
if(g===0||g===1)e=f===0||f===3?0:1
else e=f===0||f===3?3:2
o=j[e]
if(o.length===0)continue
w[i]=new B.lu(o,-1)
for(d=i+1;d<h;++d)w[d]=new B.lu("",-1)}}a0=new C.db("")
for(v=0;v<w.length;++v){a1=w[v]
t=a1.a
if(t.length!==0){p=a1.b
if(p===-1||p===255)a0.a+=t
else if(A.ic.a3(0,t)){t=A.ic.h(0,t)[a1.b]
a0.a+=t}else a0.a+=t}}t=a0.a
return t.charCodeAt(0)==0?t:t}}
B.N.prototype={}
B.alJ.prototype={
aXq(d){var w
if(A.M_.a3(0,d)){w=A.M_.h(0,d)
w.toString
return w}if(A.M2.a3(0,d)){w=A.M2.h(0,d)
w.toString
return w}return!1}}
B.YG.prototype={
Mi(d,e,f,g,h,i){return new C.fh(this.aYd(d,e,f,g,h,i),x.Z)},
aYd(d,e,f,g,h,i){var w=this
return function(){var v=d,u=e,t=f,s=g,r=h,q=i
var p=0,o=2,n=[],m,l,k,j,a0,a1,a2,a3
return function $async$Mi(a4,a5,a6){if(a5===1){n.push(a6)
p=o}for(;;)switch(p){case 0:if(t==null)t=0
if(r==null)r=0
m=E.dj.bB(v)
l=w.bB(m)
k=C.F(l,l.$ti.i("u.E"))
l=k.length
if(l===0){p=1
break}j=w.afZ(0,u,q,s,t,r)
a0=(q-j-w.ag_(0,u,q,s,t,r))/l
a1=E.m.ga8(k)
a2=1,a3=1
case 3:if(!(l=k.length,a3<l)){p=5
break}if(a1===k[a3]){++a2
p=4
break}l=a3-a2
p=6
return a4.b=new C.pS(a1,j+l*a0,0,a2*a0,w.FW(l,a2,q,s,t,r,u)),1
case 6:a1=k[a3]
a2=1
case 4:++a3
p=3
break
case 5:l-=a2
p=7
return a4.b=new C.pS(a1,j+l*a0,0,a2*a0,w.FW(l,a2,q,s,t,r,u)),1
case 7:p=u?8:9
break
case 8:p=10
return a4.rF(w.afX(m,q,s,t,r,a0))
case 10:case 9:case 1:return 0
case 2:return a4.c=n.at(-1),3}}}},
FW(d,e,f,g,h,i,j){return g-(j?h+i:0)},
lf(d,e,f){return new C.fh(this.aPB(0,e,f),x.P)},
aPB(d,e,f){return function(){var w=d,v=e,u=f
var t=0,s=1,r=[],q
return function $async$lf(g,h,i){if(h===1){r.push(i)
t=s}for(;;)switch(t){case 0:q=0
case 2:if(!(q<u)){t=4
break}t=5
return g.b=(E.k.dr(v,q)&1)===1,1
case 5:case 3:++q
t=2
break
case 4:return 0
case 1:return g.c=r.at(-1),3}}}}}
B.YH.prototype={
k(d){return C.H(this).k(0)+": "+this.a},
$ibo:1}
B.YI.prototype={
G(){return"BarcodeTextAlign."+this.b}}
B.wE.prototype={
k(d){var w=this
return C.H(w).k(0)+' "'+w.e+'" '+C.h(w.a)+" "+C.h(w.b)+" "+C.h(w.c)+" "+C.h(w.d)+" "+w.f.k(0)},
gb9(d){return this.e}}
B.am9.prototype={
abN(d,e){var w,v,u='Unable to encode "',t=d.length,s=e-1
if(t===s)d+=this.abO(d)
else{if(t!==e)throw C.c(B.amb(u+d+'" to EAN 13 Barcode, it is not '+e+" digits"))
w=E.q.cs(d,s)
v=this.abO(E.q.ad(d,0,s))
if(w!==v)throw C.c(B.amb(u+d+'" to EAN 13 Barcode, checksum "'+w+'" should be "'+v+'"'))}return d},
abO(d){var w,v,u,t,s=d.length
for(w=new C.aY(d),v=x.V,w=new C.bp(w,w.gp(0),v.i("bp<ai.E>")),v=v.i("ai.E"),u=0;w.q();){t=w.d
if(t==null)t=v.a(t)
t-=48
u=E.k.aB(s,2)===0?u+t:u+t*3;--s}w=E.k.aB(u,10)
if(w===0)return"0"
else return C.hc(10-w+48)}}
B.ama.prototype={
gmA(d){return"EAN 13"},
bB(d){return new C.fh(this.aRy(d),x.P)},
aRy(d){var w=this
return function(){var v=d
var u=0,t=1,s=[],r,q,p,o,n,m,l
return function $async$bB(e,f,g){if(f===1){s.push(g)
u=t}for(;;)switch(u){case 0:v=w.abN(v,13)
u=2
return e.rF(w.lf(0,5,3))
case 2:r=new C.aY(v)
q=A.b81.h(0,r.ga8(r))
if(q==null){r=C.bkl(v)
throw C.c(B.amb('Unable to encode "'+C.a7f(r.ga8(r))+'" to EAN 13 Barcode'))}r=new C.aY(v),r=r.h0(r,1),p=r.length,o=0,n=0
case 3:if(!(n<r.length)){u=5
break}m=r[n]
l=A.b82.h(0,m)
if(l==null)throw C.c(B.amb('Unable to encode "'+C.a7f(m)+'" to EAN 13 Barcode'))
u=o===6?6:7
break
case 6:u=8
return e.rF(w.lf(0,10,5))
case 8:case 7:u=o<6?9:11
break
case 9:u=12
return e.rF(w.lf(0,l[E.k.dr(q,o)&1],7))
case 12:u=10
break
case 11:u=13
return e.rF(w.lf(0,l[2],7))
case 13:case 10:++o
case 4:r.length===p||(0,C.z)(r),++n
u=3
break
case 5:u=14
return e.rF(w.lf(0,5,3))
case 14:return 0
case 1:return e.c=s.at(-1),3}}}},
afZ(d,e,f,g,h,i){if(!e)return 0
return h},
ag_(d,e,f,g,h,i){return 0},
FW(d,e,f,g,h,i,j){var w,v
if(!j)return this.amp(d,e,f,g,h,i,!1)
w=g-h-i
if(d>=3)v=d>45&&d<49||d>91
else v=!0
if(v)return w+h/2+i
return w},
afX(d,e,f,g,h,i){return new C.fh(this.aYg(d,e,f,g,h,i),x.Z)},
aYg(d,e,f,g,h,i){var w=this
return function(){var v=d,u=e,t=f,s=g,r=h,q=i
var p=0,o=1,n=[],m,l,k,j,a0,a1,a2,a3
return function $async$afX(a4,a5,a6){if(a5===1){n.push(a6)
p=o}for(;;)switch(p){case 0:a1=w.abN(v,13)
a2=q*7
a3=w.afZ(0,!0,u,t,s,r)
w.ag_(0,!0,u,t,s,r)
m=t-s
p=2
return a4.b=new B.wE(a1[0],A.UE,0,m,a3-q,s),1
case 2:l=a3+q*3
k=a1.length,j=q*5,a0=1
case 3:if(!(a0<k)){p=5
break}p=6
return a4.b=new B.wE(a1[a0],A.UD,l,m,a2,s),1
case 6:l+=a2
if(a0===6)l+=j
case 4:++a0
p=3
break
case 5:return 0
case 1:return a4.c=n.at(-1),3}}}}}
B.a9l.prototype={
dS(d,e,f){this.a=new D.ey(0,0,E.k.ar(1/0,e.a,e.b),E.k.ar(1/0,e.c,e.d))},
kd(d,e){return this.dS(d,e,!1)},
hb(a0){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this
d.lQ(a0)
w=C.b([],x.B)
v=d.a
u=v.c
v=v.d
t=d.r
s=t.w
s.toString
u=d.d.afV(d.b,!0,s,v,d.w,u)
v=new C.eq(u.a(),u.$ti.i("eq<1>"))
u=a0.b
r=x.a
while(v.q()){q=v.b
if(q instanceof C.pS){if(q.e){u.toString
p=d.a
o=p.a
n=q.a
m=p.b
p=p.d
l=q.b
k=q.d
j=u.e
new D.fc(C.b([o+n,m+p-l-k,q.c,k],r)).ec(u.d,j)
k=new C.aY(" re ")
j.cY(k.gp(0))
E.E.eR(j.a,j.b,k)
j.b=j.b+k.gp(0)}}else if(q instanceof B.wE)w.push(q)}u.Or(d.e)
u.aUE()
i=t.goK(0).wC(a0)
for(v=w.length,t=t.b,h=0;h<w.length;w.length===v||(0,C.z)(w),++h){g=w[h]
r=g.e
f=i.OK(r)
q=d.a
p=q.b
o=q.d
n=g.d
switch(g.f.a){case 0:e=g.a+q.a
break
case 1:e=g.a+q.a+(g.c-(f.d-f.a)*n)/2
break
case 2:e=g.a+q.a+(g.c-(f.d-f.a)*n)
break
default:e=null}u.Or(t)
u.aTN(i,n,r,e,p+o-g.b-f.f*s-n)}}}
B.YJ.prototype={
K(d){var w,v,u=this,t=x.Y.a(d.c.h(0,C.c9(x.w)))
t.toString
w=u.Q
v=t.a.aSI(new D.jp(F.oZ),new D.jp(F.w9),new D.jp(F.wa),new D.jp(F.wb),new D.jp(F.oZ),w*0.2,1).bb(null)
return new D.le(u.z,w,new B.a9l(u.d,null,u.f,F.od,!0,v,0))}}
B.aPX.prototype={
G(){return"WrapAlignment."+this.b}}
B.aPY.prototype={
G(){return"WrapCrossAlignment."+this.b}}
B.UY.prototype={}
B.a8J.prototype={
fv(d){this.a=d.a
this.b=d.b},
bz(d){var w=new B.a8J()
w.a=this.a
w.b=this.b
return w},
k(d){return C.H(this).k(0)+" first:"+this.a+" last:"+this.b}}
B.a8I.prototype={
gnj(){return!0},
gtc(){return this.z.b<this.b.length},
a3X(d){switch(0){case 0:return d.a.c}},
a3G(d){switch(0){case 0:return d.a.d}},
azs(d,e){switch(0){case 0:return new D.dV(d,e)}},
ayZ(d,e,f){var w=e-f
switch(0){case 0:return d?w:0}},
dS(b4,b5,b6){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=this,b2=b1.b,b3=b2.length
if(b3===0||b1.z.a>=b3){b1.a=new D.ey(0,0,E.k.ar(0,b5.a,b5.b),E.k.ar(0,b5.c,b5.d))
return}w=D.Kh(b4)
switch(0){case 0:v=b5.b
u=new D.hE(0,v,0,1/0)
t=w===F.iB
break}s=C.b([],x.q)
r=C.x(x.l,x.S)
for(b3=b1.z,q=E.m.h0(b2,b3.a),p=q.length,o=b1.f,n=b1.w,m=0,l=0,k=0,j=0,i=0,h=0;h<q.length;q.length===p||(0,C.z)(q),++h){g=q[h]
g.dS(b4,u,!0)
f=b1.a3X(g)
f.toString
e=b1.a3G(g)
e.toString
if(i>0&&k+o+f>v){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.UY(k,j,i))
k=0
j=0
i=0}k+=f
if(i>0)k+=o
j=Math.max(j,e);++i
r.j(0,g,s.length)}if(i>0){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.UY(k,j,i))}d=s.length
switch(0){case 0:q=b5.bj(new D.dV(m,l))
a0=q.a
a1=q.b
b1.a=new D.ey(0,0,a0,a1)
break}Math.max(0,a1-l)
switch(0){case 0:break}q=b3.a
b3.b=q
for(p=a1+0.01,a2=q,a3=a1,a4=0;a4<d;++a4){a5=s[a4]
j=a5.b
Math.max(0,a0-a5.a)
switch(0){case 0:break}a6=t?a0:0
a7=a3-j
a3=a7
if(a3<-0.01||a3+j>p)break
for(q=E.m.h0(b2,a2),f=q.length,h=0;h<q.length;q.length===f||(0,C.z)(q),++h){g=q[h]
if(r.h(0,g)!==a4)break;++a2
a8=b1.a3X(g)
e=b1.a3G(g)
e.toString
a9=b1.ayZ(!0,j,e)
if(t){a8.toString
a6-=a8}e=b1.azs(a6,a3+a9)
b0=g.a
g.a=new D.ey(e.a,e.b,b0.c,b0.d)
if(t)a6-=o
else{a8.toString
a6+=a8+o}}a3-=n
a3=a3
b3.b=a2}},
kd(d,e){return this.dS(d,e,!1)},
hb(d){var w,v,u,t,s,r=this
r.lQ(d)
w=d.b
w.fN()
v=C.eo()
u=r.a
t=u.a
u=u.b
v.dN(t,u,0,1)
w.u8(0,v)
for(u=r.z,u=E.m.c3(r.b,u.a,u.b),t=u.length,s=0;s<u.length;u.length===t||(0,C.z)(u),++s)u[s].hb(d)
w.qE(0)},
tF(d,e){var w=this.z
w.a=e.a
w.b=e.b
w.a=e.b},
fN(){return this.z}}
B.aiM.prototype={}
var z=a.updateTypes(["A<dq>(lL)","a7<bH>(+font,labels(bH,A<+code,name(k,k)>))"])
B.b96.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=x.p,o=C.b([],p)
for(w=J.aB(this.a.b),v=this.b;w.q();){u=w.gJ(w)
t=D.pq(B.ake(u.b),D.ll(q,q,q,q,q,q,v,q,q,F.cU,q,q,12,q,F.d5,q,!0,q,q,q,q),q,q)
s=u.a
r=s.length===13?E.q.ad(s,0,12):s
o.push(new D.JA(F.j2,F.LN,F.o_,F.yU,F.pc,new D.CT(),C.b([t,new B.YJ(r,new B.ama(!1),100,50),D.pq(s,A.bjf,q,q)],p)))}return C.b([new B.a8I(20,20,new B.a8J(),o)],p)},
$S:z+0};(function aliases(){var w=B.YG.prototype
w.amp=w.FW})();(function installTearOffs(){var w=a._static_1
w(B,"bOq","bJn",1)})();(function inheritance(){var w=a.mixin,v=a.inheritMany,u=a.inherit
v(C.K,[B.lu,B.alI,B.N,B.alJ,B.YH,B.UY])
u(B.YG,C.YF)
v(C.rI,[B.YI,B.aPX,B.aPY])
u(B.wE,C.tv)
u(B.am9,B.YG)
u(B.ama,B.am9)
u(B.a9l,D.dq)
u(B.YJ,D.F3)
u(B.a8J,D.R9)
u(B.aiM,D.MB)
u(B.a8I,B.aiM)
u(B.b96,C.jW)
w(B.aiM,D.fp)})()
C.B1(b.typeUniverse,JSON.parse('{"YH":{"bo":[]},"wE":{"tv":[]},"a9l":{"dq":[]},"YJ":{"fp":[],"dq":[]},"a8I":{"fp":[],"dq":[]}}'))
var y={y:"ARABIC LIGATURE AIN WITH MEEM WITH ALEF MAKSURA",k:"ARABIC LIGATURE ALEF MAKSURA WITH SUPERSCRIPT ALEF",z:"ARABIC LIGATURE BISMILLAH AR-RAHMAN AR-RAHEEM",P:"ARABIC LIGATURE DAD WITH HAH WITH ALEF MAKSURA",h:"ARABIC LIGATURE GHAIN WITH MEEM WITH ALEF MAKSURA",Y:"ARABIC LIGATURE GHAIN WITH MEEM WITH MEEM",t:"ARABIC LIGATURE HAH WITH MEEM WITH ALEF MAKSURA",c:"ARABIC LIGATURE HEH WITH SUPERSCRIPT ALEF",s:"ARABIC LIGATURE JEEM WITH HAH WITH ALEF MAKSURA",_:"ARABIC LIGATURE JEEM WITH MEEM WITH ALEF MAKSURA",B:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA ABOVE",E:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA BELOW",N:"ARABIC LIGATURE LAM WITH ALEF WITH MADDA ABOVE",C:"ARABIC LIGATURE LAM WITH HAH WITH ALEF MAKSURA",d:"ARABIC LIGATURE NOON WITH HAH WITH ALEF MAKSURA",w:"ARABIC LIGATURE NOON WITH JEEM WITH ALEF MAKSURA",J:"ARABIC LIGATURE NOON WITH MEEM WITH ALEF MAKSURA",m:"ARABIC LIGATURE QALA USED AS KORANIC STOP SIGN",G:"ARABIC LIGATURE REH WITH SUPERSCRIPT ALEF",K:"ARABIC LIGATURE SALLA USED AS KORANIC STOP SIGN",l:"ARABIC LIGATURE SALLALLAHOU ALAYHE WASALLAM",i:"ARABIC LIGATURE SEEN WITH JEEM WITH ALEF MAKSURA",v:"ARABIC LIGATURE SEEN WITH KHAH WITH ALEF MAKSURA",F:"ARABIC LIGATURE SHADDA WITH DAMMA ISOLATED FORM",r:"ARABIC LIGATURE SHADDA WITH DAMMA MEDIAL FORM",H:"ARABIC LIGATURE SHADDA WITH DAMMATAN ISOLATED FORM",n:"ARABIC LIGATURE SHADDA WITH FATHA ISOLATED FORM",e:"ARABIC LIGATURE SHADDA WITH FATHA MEDIAL FORM",Q:"ARABIC LIGATURE SHADDA WITH KASRA ISOLATED FORM",T:"ARABIC LIGATURE SHADDA WITH KASRA MEDIAL FORM",x:"ARABIC LIGATURE SHADDA WITH KASRATAN ISOLATED FORM",p:"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF",b:"ARABIC LIGATURE SHEEN WITH MEEM WITH KHAH",f:"ARABIC LIGATURE SHEEN WITH MEEM WITH MEEM",g:"ARABIC LIGATURE TEH WITH JEEM WITH ALEF MAKSURA",L:"ARABIC LIGATURE TEH WITH KHAH WITH ALEF MAKSURA",u:"ARABIC LIGATURE TEH WITH MEEM WITH ALEF MAKSURA",I:"ARABIC LIGATURE THAL WITH SUPERSCRIPT ALEF",M:"ARABIC LIGATURE UIGHUR KIRGHIZ YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",A:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH AE",j:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF",R:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",O:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH E",V:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HAH",U:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HEH",q:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH JEEM",S:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH KHAH",o:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH MEEM",D:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH NOON",W:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH OE",a:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH REH",X:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH U",aK:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH WAW",cN:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YEH",aQ:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YU",Z:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ZAIN"}
var x=(function rtii(){var w=C.a6
return{V:w("aY"),o:w("c6<k,D>"),B:w("y<wE>"),s:w("y<k>"),p:w("y<dq>"),L:w("y<lu>"),q:w("y<UY>"),t:w("y<t>"),a:w("y<ap>"),h:w("A<k>"),I:w("+font,labels(bH,A<+code,name(k,k)>)"),w:w("vz"),D:w("bH"),l:w("dq"),Z:w("fh<tv>"),e:w("fh<k>"),P:w("fh<D>"),S:w("t"),Y:w("vz?"),H:w("~")}})();(function constants(){var w=a.makeConstList
A.UD=new B.YI(1,"center")
A.UE=new B.YI(2,"right")
A.M_=new C.c6(E.c4,[],x.o)
A.We=new B.alJ()
A.b5d=w(["\ufdfd","","",""],x.s)
A.a5Q=new B.N(y.z,"\u0628\u0633\u0645 \u0627\u0644\u0644\u0647 \u0627\u0644\u0631\u062d\u0645\u0646 \u0627\u0644\u0631\u062d\u064a\u0645",A.b5d)
A.b5a=w(["\ufdfb","","",""],x.s)
A.a6R=new B.N("ARABIC LIGATURE JALLAJALALOUHOU","\u062c\u0644 \u062c\u0644\u0627\u0644\u0647",A.b5a)
A.b34=w(["\ufdfa","","",""],x.s)
A.a58=new B.N(y.l,"\u0635\u0644\u0649 \u0627\u0644\u0644\u0647 \u0639\u0644\u064a\u0647 \u0648\u0633\u0644\u0645",A.b34)
A.aUX=w(["\ufdf2","","",""],x.s)
A.a56=new B.N("ARABIC LIGATURE ALLAH","\u0627\u0644\u0644\u0647",A.aUX)
A.alG=w(["\ufdf3","","",""],x.s)
A.a5i=new B.N("ARABIC LIGATURE AKBAR","\u0623\u0643\u0628\u0631",A.alG)
A.aJZ=w(["\ufdf7","","",""],x.s)
A.a8B=new B.N("ARABIC LIGATURE ALAYHE","\u0639\u0644\u064a\u0647",A.aJZ)
A.b1R=w(["\ufdf4","","",""],x.s)
A.a7f=new B.N("ARABIC LIGATURE MOHAMMAD","\u0645\u062d\u0645\u062f",A.b1R)
A.aZf=w(["\ufdf6","","",""],x.s)
A.a6T=new B.N("ARABIC LIGATURE RASOUL","\u0631\u0633\u0648\u0644",A.aZf)
A.a9_=w(["\ufdf5","","",""],x.s)
A.a5D=new B.N("ARABIC LIGATURE SALAM","\u0635\u0644\u0639\u0645",A.a9_)
A.aGK=w(["\ufdf9","","",""],x.s)
A.a7l=new B.N("ARABIC LIGATURE SALLA","\u0635\u0644\u0649",A.aGK)
A.aX0=w(["\ufdf8","","",""],x.s)
A.a4H=new B.N("ARABIC LIGATURE WASALLAM","\u0648\u0633\u0644\u0645",A.aX0)
A.b56=w(["\ufdfc","","",""],x.s)
A.a4T=new B.N("RIAL SIGN","\u0631[\u06cc\u064a]\u0627\u0644",A.b56)
A.aTw=w(["\ufcf7","","","\ufd13"],x.s)
A.a5I=new B.N("ARABIC LIGATURE AIN WITH ALEF MAKSURA","\u0639\u0649",A.aTw)
A.aY8=w(["\ufc29","\ufcba","",""],x.s)
A.a4p=new B.N("ARABIC LIGATURE AIN WITH JEEM","\u0639\u062c",A.aY8)
A.aXY=w(["","\ufdc4","","\ufd75"],x.s)
A.a7T=new B.N("ARABIC LIGATURE AIN WITH JEEM WITH MEEM","\u0639\u062c\u0645",A.aXY)
A.aU3=w(["\ufc2a","\ufcbb","",""],x.s)
A.a6H=new B.N("ARABIC LIGATURE AIN WITH MEEM","\u0639\u0645",A.aU3)
A.b3I=w(["","","","\ufd78"],x.s)
A.a6w=new B.N(y.y,"\u0639\u0645\u0649",A.b3I)
A.aV8=w(["","\ufd77","","\ufd76"],x.s)
A.a6Z=new B.N("ARABIC LIGATURE AIN WITH MEEM WITH MEEM","\u0639\u0645\u0645",A.aV8)
A.aWw=w(["","","","\ufdb6"],x.s)
A.a4C=new B.N("ARABIC LIGATURE AIN WITH MEEM WITH YEH","\u0639\u0645\u064a",A.aWw)
A.aZw=w(["\ufcf8","","","\ufd14"],x.s)
A.a4w=new B.N("ARABIC LIGATURE AIN WITH YEH","\u0639\u064a",A.aZw)
A.ayb=w(["\ufc5d","","","\ufc90"],x.s)
A.a5k=new B.N(y.k,"\u0649\u0670",A.ayb)
A.aZU=w(["\ufd3d","","","\ufd3c"],x.s)
A.a7g=new B.N("ARABIC LIGATURE ALEF WITH FATHATAN","\u0627\u064b",A.aZU)
A.b3R=w(["\ufc09","","","\ufc6e"],x.s)
A.a8q=new B.N("ARABIC LIGATURE BEH WITH ALEF MAKSURA","\u0628\u0649",A.b3R)
A.ayg=w(["\ufc06","\ufc9d","",""],x.s)
A.a5T=new B.N("ARABIC LIGATURE BEH WITH HAH","\u0628\u062d",A.ayg)
A.b14=w(["","","","\ufdc2"],x.s)
A.a74=new B.N("ARABIC LIGATURE BEH WITH HAH WITH YEH","\u0628\u062d\u064a",A.b14)
A.b_w=w(["","\ufca0","\ufce2",""],x.s)
A.a5z=new B.N("ARABIC LIGATURE BEH WITH HEH","\u0628\u0647",A.b_w)
A.b_P=w(["\ufc05","\ufc9c","",""],x.s)
A.a5E=new B.N("ARABIC LIGATURE BEH WITH JEEM","\u0628\u062c",A.b_P)
A.ay4=w(["\ufc07","\ufc9e","",""],x.s)
A.a4W=new B.N("ARABIC LIGATURE BEH WITH KHAH","\u0628\u062e",A.ay4)
A.aTc=w(["","","","\ufd9e"],x.s)
A.a6X=new B.N("ARABIC LIGATURE BEH WITH KHAH WITH YEH","\u0628\u062e\u064a",A.aTc)
A.aWm=w(["\ufc08","\ufc9f","\ufce1","\ufc6c"],x.s)
A.a4r=new B.N("ARABIC LIGATURE BEH WITH MEEM","\u0628\u0645",A.aWm)
A.aZ3=w(["","","","\ufc6d"],x.s)
A.a8T=new B.N("ARABIC LIGATURE BEH WITH NOON","\u0628\u0646",A.aZ3)
A.b5s=w(["","","","\ufc6a"],x.s)
A.a6K=new B.N("ARABIC LIGATURE BEH WITH REH","\u0628\u0631",A.b5s)
A.aVp=w(["\ufc0a","","","\ufc6f"],x.s)
A.a6O=new B.N("ARABIC LIGATURE BEH WITH YEH","\u0628\u064a",A.aVp)
A.aXb=w(["","","","\ufc6b"],x.s)
A.a8f=new B.N("ARABIC LIGATURE BEH WITH ZAIN","\u0628\u0632",A.aXb)
A.b3M=w(["\ufd07","","","\ufd23"],x.s)
A.a6k=new B.N("ARABIC LIGATURE DAD WITH ALEF MAKSURA","\u0636\u0649",A.b3M)
A.b1j=w(["\ufc23","\ufcb5","",""],x.s)
A.a5b=new B.N("ARABIC LIGATURE DAD WITH HAH","\u0636\u062d",A.b1j)
A.b53=w(["","","","\ufd6e"],x.s)
A.a7I=new B.N(y.P,"\u0636\u062d\u0649",A.b53)
A.aGv=w(["","","","\ufdab"],x.s)
A.a89=new B.N("ARABIC LIGATURE DAD WITH HAH WITH YEH","\u0636\u062d\u064a",A.aGv)
A.aXT=w(["\ufc22","\ufcb4","",""],x.s)
A.a5o=new B.N("ARABIC LIGATURE DAD WITH JEEM","\u0636\u062c",A.aXT)
A.a93=w(["\ufc24","\ufcb6","",""],x.s)
A.a7y=new B.N("ARABIC LIGATURE DAD WITH KHAH","\u0636\u062e",A.a93)
A.aUs=w(["","\ufd70","","\ufd6f"],x.s)
A.a4I=new B.N("ARABIC LIGATURE DAD WITH KHAH WITH MEEM","\u0636\u062e\u0645",A.aUs)
A.aVR=w(["\ufc25","\ufcb7","",""],x.s)
A.a4K=new B.N("ARABIC LIGATURE DAD WITH MEEM","\u0636\u0645",A.aVR)
A.aOT=w(["\ufd10","","","\ufd2c"],x.s)
A.a8e=new B.N("ARABIC LIGATURE DAD WITH REH","\u0636\u0631",A.aOT)
A.aUO=w(["\ufd08","","","\ufd24"],x.s)
A.a8z=new B.N("ARABIC LIGATURE DAD WITH YEH","\u0636\u064a",A.aUO)
A.aVM=w(["\ufc31","","","\ufc7c"],x.s)
A.a68=new B.N("ARABIC LIGATURE FEH WITH ALEF MAKSURA","\u0641\u0649",A.aVM)
A.b4q=w(["\ufc2e","\ufcbf","",""],x.s)
A.a7X=new B.N("ARABIC LIGATURE FEH WITH HAH","\u0641\u062d",A.b4q)
A.aIC=w(["\ufc2d","\ufcbe","",""],x.s)
A.a6o=new B.N("ARABIC LIGATURE FEH WITH JEEM","\u0641\u062c",A.aIC)
A.aZu=w(["\ufc2f","\ufcc0","",""],x.s)
A.a6v=new B.N("ARABIC LIGATURE FEH WITH KHAH","\u0641\u062e",A.aZu)
A.b3c=w(["","\ufd7d","","\ufd7c"],x.s)
A.a7Q=new B.N("ARABIC LIGATURE FEH WITH KHAH WITH MEEM","\u0641\u062e\u0645",A.b3c)
A.aXO=w(["\ufc30","\ufcc1","",""],x.s)
A.a6P=new B.N("ARABIC LIGATURE FEH WITH MEEM","\u0641\u0645",A.aXO)
A.aTL=w(["","","","\ufdc1"],x.s)
A.a5U=new B.N("ARABIC LIGATURE FEH WITH MEEM WITH YEH","\u0641\u0645\u064a",A.aTL)
A.b1K=w(["\ufc32","","","\ufc7d"],x.s)
A.a8r=new B.N("ARABIC LIGATURE FEH WITH YEH","\u0641\u064a",A.b1K)
A.asB=w(["\ufcf9","","","\ufd15"],x.s)
A.a7k=new B.N("ARABIC LIGATURE GHAIN WITH ALEF MAKSURA","\u063a\u0649",A.asB)
A.aTI=w(["\ufc2b","\ufcbc","",""],x.s)
A.a7L=new B.N("ARABIC LIGATURE GHAIN WITH JEEM","\u063a\u062c",A.aTI)
A.aUp=w(["\ufc2c","\ufcbd","",""],x.s)
A.a84=new B.N("ARABIC LIGATURE GHAIN WITH MEEM","\u063a\u0645",A.aUp)
A.aWj=w(["","","","\ufd7b"],x.s)
A.a5t=new B.N(y.h,"\u063a\u0645\u0649",A.aWj)
A.aYG=w(["","","","\ufd79"],x.s)
A.a6N=new B.N(y.Y,"\u063a\u0645\u0645",A.aYG)
A.aE2=w(["","","","\ufd7a"],x.s)
A.a8H=new B.N("ARABIC LIGATURE GHAIN WITH MEEM WITH YEH","\u063a\u0645\u064a",A.aE2)
A.aVo=w(["\ufcfa","","","\ufd16"],x.s)
A.a6x=new B.N("ARABIC LIGATURE GHAIN WITH YEH","\u063a\u064a",A.aVo)
A.aUu=w(["\ufcff","","","\ufd1b"],x.s)
A.a7z=new B.N("ARABIC LIGATURE HAH WITH ALEF MAKSURA","\u062d\u0649",A.aUu)
A.aYp=w(["\ufc17","\ufca9","",""],x.s)
A.a6G=new B.N("ARABIC LIGATURE HAH WITH JEEM","\u062d\u062c",A.aYp)
A.aW6=w(["","","","\ufdbf"],x.s)
A.a6u=new B.N("ARABIC LIGATURE HAH WITH JEEM WITH YEH","\u062d\u062c\u064a",A.aW6)
A.aWZ=w(["\ufc18","\ufcaa","",""],x.s)
A.a67=new B.N("ARABIC LIGATURE HAH WITH MEEM","\u062d\u0645",A.aWZ)
A.b1Y=w(["","","","\ufd5b"],x.s)
A.a5M=new B.N(y.t,"\u062d\u0645\u0649",A.b1Y)
A.aXt=w(["","","","\ufd5a"],x.s)
A.a8J=new B.N("ARABIC LIGATURE HAH WITH MEEM WITH YEH","\u062d\u0645\u064a",A.aXt)
A.aYe=w(["\ufd00","","","\ufd1c"],x.s)
A.a7V=new B.N("ARABIC LIGATURE HAH WITH YEH","\u062d\u064a",A.aYe)
A.aUS=w(["\ufc53","","",""],x.s)
A.a7C=new B.N("ARABIC LIGATURE HEH WITH ALEF MAKSURA","\u0647\u0649",A.aUS)
A.aTT=w(["\ufc51","\ufcd7","",""],x.s)
A.a8i=new B.N("ARABIC LIGATURE HEH WITH JEEM","\u0647\u062c",A.aTT)
A.aIE=w(["\ufc52","\ufcd8","",""],x.s)
A.a57=new B.N("ARABIC LIGATURE HEH WITH MEEM","\u0647\u0645",A.aIE)
A.aXU=w(["","\ufd93","",""],x.s)
A.a8c=new B.N("ARABIC LIGATURE HEH WITH MEEM WITH JEEM","\u0647\u0645\u062c",A.aXU)
A.b_E=w(["","\ufd94","",""],x.s)
A.a5W=new B.N("ARABIC LIGATURE HEH WITH MEEM WITH MEEM","\u0647\u0645\u0645",A.b_E)
A.aXC=w(["","\ufcd9","",""],x.s)
A.a7n=new B.N(y.c,"\u0647\u0670",A.aXC)
A.alp=w(["\ufc54","","",""],x.s)
A.a7x=new B.N("ARABIC LIGATURE HEH WITH YEH","\u0647\u064a",A.alp)
A.b4C=w(["\ufd01","","","\ufd1d"],x.s)
A.a54=new B.N("ARABIC LIGATURE JEEM WITH ALEF MAKSURA","\u062c\u0649",A.b4C)
A.b4V=w(["\ufc15","\ufca7","",""],x.s)
A.a50=new B.N("ARABIC LIGATURE JEEM WITH HAH","\u062c\u062d",A.b4V)
A.b4B=w(["","","","\ufda6"],x.s)
A.a7S=new B.N(y.s,"\u062c\u062d\u0649",A.b4B)
A.aT5=w(["","","","\ufdbe"],x.s)
A.a5x=new B.N("ARABIC LIGATURE JEEM WITH HAH WITH YEH","\u062c\u062d\u064a",A.aT5)
A.aIz=w(["\ufc16","\ufca8","",""],x.s)
A.a4m=new B.N("ARABIC LIGATURE JEEM WITH MEEM","\u062c\u0645",A.aIz)
A.b1h=w(["","","","\ufda7"],x.s)
A.a5_=new B.N(y._,"\u062c\u0645\u0649",A.b1h)
A.aX3=w(["","\ufd59","","\ufd58"],x.s)
A.a4s=new B.N("ARABIC LIGATURE JEEM WITH MEEM WITH HAH","\u062c\u0645\u062d",A.aX3)
A.b5u=w(["","","","\ufda5"],x.s)
A.a4J=new B.N("ARABIC LIGATURE JEEM WITH MEEM WITH YEH","\u062c\u0645\u064a",A.b5u)
A.b4a=w(["\ufd02","","","\ufd1e"],x.s)
A.a6q=new B.N("ARABIC LIGATURE JEEM WITH YEH","\u062c\u064a",A.b4a)
A.b1v=w(["\ufc37","","","\ufc80"],x.s)
A.a69=new B.N("ARABIC LIGATURE KAF WITH ALEF","\u0643\u0627",A.b1v)
A.aWd=w(["\ufc3d","","","\ufc83"],x.s)
A.a4q=new B.N("ARABIC LIGATURE KAF WITH ALEF MAKSURA","\u0643\u0649",A.aWd)
A.aVt=w(["\ufc39","\ufcc5","",""],x.s)
A.a5P=new B.N("ARABIC LIGATURE KAF WITH HAH","\u0643\u062d",A.aVt)
A.aZ_=w(["\ufc38","\ufcc4","",""],x.s)
A.a6z=new B.N("ARABIC LIGATURE KAF WITH JEEM","\u0643\u062c",A.aZ_)
A.aTk=w(["\ufc3a","\ufcc6","",""],x.s)
A.a6_=new B.N("ARABIC LIGATURE KAF WITH KHAH","\u0643\u062e",A.aTk)
A.aTv=w(["\ufc3b","\ufcc7","\ufceb","\ufc81"],x.s)
A.a5J=new B.N("ARABIC LIGATURE KAF WITH LAM","\u0643\u0644",A.aTv)
A.b41=w(["\ufc3c","\ufcc8","\ufcec","\ufc82"],x.s)
A.a8t=new B.N("ARABIC LIGATURE KAF WITH MEEM","\u0643\u0645",A.b41)
A.b1O=w(["","\ufdc3","","\ufdbb"],x.s)
A.a7M=new B.N("ARABIC LIGATURE KAF WITH MEEM WITH MEEM","\u0643\u0645\u0645",A.b1O)
A.aUo=w(["","","","\ufdb7"],x.s)
A.a4y=new B.N("ARABIC LIGATURE KAF WITH MEEM WITH YEH","\u0643\u0645\u064a",A.aUo)
A.b3z=w(["\ufc3e","","","\ufc84"],x.s)
A.a7t=new B.N("ARABIC LIGATURE KAF WITH YEH","\u0643\u064a",A.b3z)
A.aGB=w(["\ufd03","","","\ufd1f"],x.s)
A.a8n=new B.N("ARABIC LIGATURE KHAH WITH ALEF MAKSURA","\u062e\u0649",A.aGB)
A.aW1=w(["\ufc1a","","",""],x.s)
A.a4N=new B.N("ARABIC LIGATURE KHAH WITH HAH","\u062e\u062d",A.aW1)
A.b18=w(["\ufc19","\ufcab","",""],x.s)
A.a7U=new B.N("ARABIC LIGATURE KHAH WITH JEEM","\u062e\u062c",A.b18)
A.b0G=w(["\ufc1b","\ufcac","",""],x.s)
A.a5s=new B.N("ARABIC LIGATURE KHAH WITH MEEM","\u062e\u0645",A.b0G)
A.b2q=w(["\ufd04","","","\ufd20"],x.s)
A.a8d=new B.N("ARABIC LIGATURE KHAH WITH YEH","\u062e\u064a",A.b2q)
A.aW9=w(["\ufefb","","","\ufefc"],x.s)
A.a81=new B.N("ARABIC LIGATURE LAM WITH ALEF","\u0644\u0627",A.aW9)
A.b_5=w(["\ufc43","","","\ufc86"],x.s)
A.a4E=new B.N("ARABIC LIGATURE LAM WITH ALEF MAKSURA","\u0644\u0649",A.b_5)
A.aU7=w(["\ufef7","","","\ufef8"],x.s)
A.a79=new B.N(y.B,"\u0644\u0623",A.aU7)
A.a8Z=w(["\ufef9","","","\ufefa"],x.s)
A.a5F=new B.N(y.E,"\u0644\u0625",A.a8Z)
A.b4y=w(["\ufef5","","","\ufef6"],x.s)
A.a7m=new B.N(y.N,"\u0644\u0622",A.b4y)
A.aZN=w(["\ufc40","\ufcca","",""],x.s)
A.a8p=new B.N("ARABIC LIGATURE LAM WITH HAH","\u0644\u062d",A.aZN)
A.aVB=w(["","","","\ufd82"],x.s)
A.a4S=new B.N(y.C,"\u0644\u062d\u0649",A.aVB)
A.as9=w(["","\ufdb5","","\ufd80"],x.s)
A.a5l=new B.N("ARABIC LIGATURE LAM WITH HAH WITH MEEM","\u0644\u062d\u0645",A.as9)
A.aTP=w(["","","","\ufd81"],x.s)
A.a6E=new B.N("ARABIC LIGATURE LAM WITH HAH WITH YEH","\u0644\u062d\u064a",A.aTP)
A.aWp=w(["","\ufccd","",""],x.s)
A.a5e=new B.N("ARABIC LIGATURE LAM WITH HEH","\u0644\u0647",A.aWp)
A.aYI=w(["\ufc3f","\ufcc9","",""],x.s)
A.a5c=new B.N("ARABIC LIGATURE LAM WITH JEEM","\u0644\u062c",A.aYI)
A.aYK=w(["","\ufd83","","\ufd84"],x.s)
A.a6W=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH JEEM","\u0644\u062c\u062c",A.aYK)
A.b3Y=w(["","\ufdba","","\ufdbc"],x.s)
A.a7H=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH MEEM","\u0644\u062c\u0645",A.b3Y)
A.aWf=w(["","","","\ufdac"],x.s)
A.a4R=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH YEH","\u0644\u062c\u064a",A.aWf)
A.alE=w(["\ufc41","\ufccb","",""],x.s)
A.a5Y=new B.N("ARABIC LIGATURE LAM WITH KHAH","\u0644\u062e",A.alE)
A.aVU=w(["","\ufd86","","\ufd85"],x.s)
A.a5a=new B.N("ARABIC LIGATURE LAM WITH KHAH WITH MEEM","\u0644\u062e\u0645",A.aVU)
A.aU5=w(["\ufc42","\ufccc","\ufced","\ufc85"],x.s)
A.a6L=new B.N("ARABIC LIGATURE LAM WITH MEEM","\u0644\u0645",A.aU5)
A.b3S=w(["","\ufd88","","\ufd87"],x.s)
A.a5R=new B.N("ARABIC LIGATURE LAM WITH MEEM WITH HAH","\u0644\u0645\u062d",A.b3S)
A.aUL=w(["","","","\ufdad"],x.s)
A.a5r=new B.N("ARABIC LIGATURE LAM WITH MEEM WITH YEH","\u0644\u0645\u064a",A.aUL)
A.b3p=w(["\ufc44","","","\ufc87"],x.s)
A.a5q=new B.N("ARABIC LIGATURE LAM WITH YEH","\u0644\u064a",A.b3p)
A.b3n=w(["","","","\ufc88"],x.s)
A.a76=new B.N("ARABIC LIGATURE MEEM WITH ALEF","\u0645\u0627",A.b3n)
A.b3m=w(["\ufc49","","",""],x.s)
A.a5G=new B.N("ARABIC LIGATURE MEEM WITH ALEF MAKSURA","\u0645\u0649",A.b3m)
A.b5n=w(["\ufc46","\ufccf","",""],x.s)
A.a8k=new B.N("ARABIC LIGATURE MEEM WITH HAH","\u0645\u062d",A.b5n)
A.b2Z=w(["","\ufd89","",""],x.s)
A.a6n=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH JEEM","\u0645\u062d\u062c",A.b2Z)
A.b_b=w(["","\ufd8a","",""],x.s)
A.a7q=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH MEEM","\u0645\u062d\u0645",A.b_b)
A.b36=w(["","","","\ufd8b"],x.s)
A.a5L=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH YEH","\u0645\u062d\u064a",A.b36)
A.aIy=w(["\ufc45","\ufcce","",""],x.s)
A.a8v=new B.N("ARABIC LIGATURE MEEM WITH JEEM","\u0645\u062c",A.aIy)
A.b3y=w(["","\ufd8c","",""],x.s)
A.a8L=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH HAH","\u0645\u062c\u062d",A.b3y)
A.aUY=w(["","\ufd92","",""],x.s)
A.a8R=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH KHAH","\u0645\u062c\u062e",A.aUY)
A.aT6=w(["","\ufd8d","",""],x.s)
A.a6S=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH MEEM","\u0645\u062c\u0645",A.aT6)
A.aVP=w(["","","","\ufdc0"],x.s)
A.a7E=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH YEH","\u0645\u062c\u064a",A.aVP)
A.b4v=w(["\ufc47","\ufcd0","",""],x.s)
A.a52=new B.N("ARABIC LIGATURE MEEM WITH KHAH","\u0645\u062e",A.b4v)
A.b1r=w(["","\ufd8e","",""],x.s)
A.a4X=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH JEEM","\u0645\u062e\u062c",A.b1r)
A.aOI=w(["","\ufd8f","",""],x.s)
A.a5C=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH MEEM","\u0645\u062e\u0645",A.aOI)
A.aWh=w(["","","","\ufdb9"],x.s)
A.a4Y=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH YEH","\u0645\u062e\u064a",A.aWh)
A.aGw=w(["\ufc48","\ufcd1","","\ufc89"],x.s)
A.a7R=new B.N("ARABIC LIGATURE MEEM WITH MEEM","\u0645\u0645",A.aGw)
A.aZs=w(["","","","\ufdb1"],x.s)
A.a7o=new B.N("ARABIC LIGATURE MEEM WITH MEEM WITH YEH","\u0645\u0645\u064a",A.aZs)
A.b2Q=w(["\ufc4a","","",""],x.s)
A.a75=new B.N("ARABIC LIGATURE MEEM WITH YEH","\u0645\u064a",A.b2Q)
A.b0Y=w(["\ufc4f","","","\ufc8e"],x.s)
A.a4F=new B.N("ARABIC LIGATURE NOON WITH ALEF MAKSURA","\u0646\u0649",A.b0Y)
A.aXa=w(["\ufc4c","\ufcd3","",""],x.s)
A.a8_=new B.N("ARABIC LIGATURE NOON WITH HAH","\u0646\u062d",A.aXa)
A.b3v=w(["","","","\ufd96"],x.s)
A.a4L=new B.N(y.d,"\u0646\u062d\u0649",A.b3v)
A.ash=w(["","\ufd95","",""],x.s)
A.a8S=new B.N("ARABIC LIGATURE NOON WITH HAH WITH MEEM","\u0646\u062d\u0645",A.ash)
A.aWi=w(["","","","\ufdb3"],x.s)
A.a80=new B.N("ARABIC LIGATURE NOON WITH HAH WITH YEH","\u0646\u062d\u064a",A.aWi)
A.b_F=w(["","\ufcd6","\ufcef",""],x.s)
A.a7j=new B.N("ARABIC LIGATURE NOON WITH HEH","\u0646\u0647",A.b_F)
A.aY0=w(["\ufc4b","\ufcd2","",""],x.s)
A.a4A=new B.N("ARABIC LIGATURE NOON WITH JEEM","\u0646\u062c",A.aY0)
A.b0O=w(["","","","\ufd99"],x.s)
A.a7r=new B.N(y.w,"\u0646\u062c\u0649",A.b0O)
A.aXW=w(["","\ufdb8","","\ufdbd"],x.s)
A.a61=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH HAH","\u0646\u062c\u062d",A.aXW)
A.b5_=w(["","\ufd98","","\ufd97"],x.s)
A.a7Y=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH MEEM","\u0646\u062c\u0645",A.b5_)
A.aZW=w(["","","","\ufdc7"],x.s)
A.a5N=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH YEH","\u0646\u062c\u064a",A.aZW)
A.b2M=w(["\ufc4d","\ufcd4","",""],x.s)
A.a8u=new B.N("ARABIC LIGATURE NOON WITH KHAH","\u0646\u062e",A.b2M)
A.b1U=w(["\ufc4e","\ufcd5","\ufcee","\ufc8c"],x.s)
A.a6Q=new B.N("ARABIC LIGATURE NOON WITH MEEM","\u0646\u0645",A.b1U)
A.b46=w(["","","","\ufd9b"],x.s)
A.a8s=new B.N(y.J,"\u0646\u0645\u0649",A.b46)
A.b5k=w(["","","","\ufd9a"],x.s)
A.a6l=new B.N("ARABIC LIGATURE NOON WITH MEEM WITH YEH","\u0646\u0645\u064a",A.b5k)
A.aYz=w(["","","","\ufc8d"],x.s)
A.a8A=new B.N("ARABIC LIGATURE NOON WITH NOON","\u0646\u0646",A.aYz)
A.aYL=w(["","","","\ufc8a"],x.s)
A.a60=new B.N("ARABIC LIGATURE NOON WITH REH","\u0646\u0631",A.aYL)
A.asb=w(["\ufc50","","","\ufc8f"],x.s)
A.a6I=new B.N("ARABIC LIGATURE NOON WITH YEH","\u0646\u064a",A.asb)
A.b40=w(["","","","\ufc8b"],x.s)
A.a7a=new B.N("ARABIC LIGATURE NOON WITH ZAIN","\u0646\u0632",A.b40)
A.b_H=w(["\ufc35","","","\ufc7e"],x.s)
A.a4O=new B.N("ARABIC LIGATURE QAF WITH ALEF MAKSURA","\u0642\u0649",A.b_H)
A.aVH=w(["\ufc33","\ufcc2","",""],x.s)
A.a8x=new B.N("ARABIC LIGATURE QAF WITH HAH","\u0642\u062d",A.aVH)
A.aWQ=w(["\ufc34","\ufcc3","",""],x.s)
A.a7i=new B.N("ARABIC LIGATURE QAF WITH MEEM","\u0642\u0645",A.aWQ)
A.b0N=w(["","\ufdb4","","\ufd7e"],x.s)
A.a7c=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH HAH","\u0642\u0645\u062d",A.b0N)
A.b5v=w(["","","","\ufd7f"],x.s)
A.a6m=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH MEEM","\u0642\u0645\u0645",A.b5v)
A.b3D=w(["","","","\ufdb2"],x.s)
A.a4U=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH YEH","\u0642\u0645\u064a",A.b3D)
A.aWH=w(["\ufc36","","","\ufc7f"],x.s)
A.a8o=new B.N("ARABIC LIGATURE QAF WITH YEH","\u0642\u064a",A.aWH)
A.b1n=w(["\ufdf1","","",""],x.s)
A.a6F=new B.N(y.m,"\u0642\u0644\u06d2",A.b1n)
A.aU9=w(["\ufc5c","","",""],x.s)
A.a7b=new B.N(y.G,"\u0631\u0670",A.aU9)
A.aX8=w(["\ufd05","","","\ufd21"],x.s)
A.a6p=new B.N("ARABIC LIGATURE SAD WITH ALEF MAKSURA","\u0635\u0649",A.aX8)
A.aBW=w(["\ufc20","\ufcb1","",""],x.s)
A.a4v=new B.N("ARABIC LIGATURE SAD WITH HAH","\u0635\u062d",A.aBW)
A.aQ3=w(["","\ufd65","","\ufd64"],x.s)
A.a53=new B.N("ARABIC LIGATURE SAD WITH HAH WITH HAH","\u0635\u062d\u062d",A.aQ3)
A.aCw=w(["","","","\ufda9"],x.s)
A.a63=new B.N("ARABIC LIGATURE SAD WITH HAH WITH YEH","\u0635\u062d\u064a",A.aCw)
A.b_D=w(["","\ufcb2","",""],x.s)
A.a6d=new B.N("ARABIC LIGATURE SAD WITH KHAH","\u0635\u062e",A.b_D)
A.b1A=w(["\ufc21","\ufcb3","",""],x.s)
A.a8G=new B.N("ARABIC LIGATURE SAD WITH MEEM","\u0635\u0645",A.b1A)
A.b2f=w(["","\ufdc5","","\ufd66"],x.s)
A.a73=new B.N("ARABIC LIGATURE SAD WITH MEEM WITH MEEM","\u0635\u0645\u0645",A.b2f)
A.afT=w(["\ufd0f","","","\ufd2b"],x.s)
A.a8w=new B.N("ARABIC LIGATURE SAD WITH REH","\u0635\u0631",A.afT)
A.aGz=w(["\ufd06","","","\ufd22"],x.s)
A.a77=new B.N("ARABIC LIGATURE SAD WITH YEH","\u0635\u064a",A.aGz)
A.asf=w(["\ufdf0","","",""],x.s)
A.a55=new B.N(y.K,"\u0635\u0644\u06d2",A.asf)
A.b50=w(["\ufcfb","","","\ufd17"],x.s)
A.a71=new B.N("ARABIC LIGATURE SEEN WITH ALEF MAKSURA","\u0633\u0649",A.b50)
A.aTr=w(["\ufc1d","\ufcae","\ufd35",""],x.s)
A.a8M=new B.N("ARABIC LIGATURE SEEN WITH HAH","\u0633\u062d",A.aTr)
A.aYo=w(["","\ufd5c","",""],x.s)
A.a8b=new B.N("ARABIC LIGATURE SEEN WITH HAH WITH JEEM","\u0633\u062d\u062c",A.aYo)
A.b1V=w(["","\ufd31","\ufce8",""],x.s)
A.a7W=new B.N("ARABIC LIGATURE SEEN WITH HEH","\u0633\u0647",A.b1V)
A.b1s=w(["\ufc1c","\ufcad","\ufd34",""],x.s)
A.a6B=new B.N("ARABIC LIGATURE SEEN WITH JEEM","\u0633\u062c",A.b1s)
A.b52=w(["","","","\ufd5e"],x.s)
A.a5V=new B.N(y.i,"\u0633\u062c\u0649",A.b52)
A.b55=w(["","\ufd5d","",""],x.s)
A.a5S=new B.N("ARABIC LIGATURE SEEN WITH JEEM WITH HAH","\u0633\u062c\u062d",A.b55)
A.aYD=w(["\ufc1e","\ufcaf","\ufd36",""],x.s)
A.a82=new B.N("ARABIC LIGATURE SEEN WITH KHAH","\u0633\u062e",A.aYD)
A.aZK=w(["","","","\ufda8"],x.s)
A.a4Z=new B.N(y.v,"\u0633\u062e\u0649",A.aZK)
A.aEk=w(["","","","\ufdc6"],x.s)
A.a4B=new B.N("ARABIC LIGATURE SEEN WITH KHAH WITH YEH","\u0633\u062e\u064a",A.aEk)
A.b1_=w(["\ufc1f","\ufcb0","\ufce7",""],x.s)
A.a6s=new B.N("ARABIC LIGATURE SEEN WITH MEEM","\u0633\u0645",A.b1_)
A.b0a=w(["","\ufd60","","\ufd5f"],x.s)
A.a5d=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH HAH","\u0633\u0645\u062d",A.b0a)
A.b0L=w(["","\ufd61","",""],x.s)
A.a65=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH JEEM","\u0633\u0645\u062c",A.b0L)
A.a9e=w(["","\ufd63","","\ufd62"],x.s)
A.a5u=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH MEEM","\u0633\u0645\u0645",A.a9e)
A.b2h=w(["\ufd0e","","","\ufd2a"],x.s)
A.a7O=new B.N("ARABIC LIGATURE SEEN WITH REH","\u0633\u0631",A.b2h)
A.aZS=w(["\ufcfc","","","\ufd18"],x.s)
A.a7J=new B.N("ARABIC LIGATURE SEEN WITH YEH","\u0633\u064a",A.aZS)
A.aWY=w(["\ufc5e","\ufc5e","\ufc5e","\ufc5e"],x.s)
A.a5y=new B.N(y.H,"(?:\u064c\u0651|\u0651\u064c)",A.aWY)
A.aTU=w(["\ufc5f","\ufc5f","\ufc5f","\ufc5f"],x.s)
A.a7G=new B.N(y.x,"(?:\u064d\u0651|\u0651\u064d)",A.aTU)
A.aJ2=w(["\ufc60","\ufc60","\ufc60","\ufc60"],x.s)
A.a4o=new B.N(y.n,"(?:\u064e\u0651|\u0651\u064e)",A.aJ2)
A.aGC=w(["\ufc61","\ufc61","\ufc61","\ufc61"],x.s)
A.a8m=new B.N(y.F,"(?:\u064f\u0651|\u0651\u064f)",A.aGC)
A.b0I=w(["\ufc62","\ufc62","\ufc62","\ufc62"],x.s)
A.a6e=new B.N(y.Q,"(?:\u0650\u0651|\u0651\u0650)",A.b0I)
A.b2g=w(["\ufc63","","",""],x.s)
A.a8D=new B.N(y.p,"(?:\u0651\u0670|\u0670\u0651)",A.b2g)
A.FR=w(["\ufcf2","\ufcf2","\ufcf2","\ufcf2"],x.s)
A.a4M=new B.N(y.e,"\u0640(?:\u064e\u0651|\u0651\u064e)",A.FR)
A.Gs=w(["\ufcf3","\ufcf3","\ufcf3","\ufcf3"],x.s)
A.a6c=new B.N(y.r,"\u0640(?:\u064f\u0651|\u0651\u064f)",A.Gs)
A.GS=w(["\ufcf4","\ufcf4","\ufcf4","\ufcf4"],x.s)
A.a7Z=new B.N(y.T,"\u0640(?:\u0650\u0651|\u0651\u0650)",A.GS)
A.a6a=new B.N("ARABIC LIGATURE SHADDA WITH FATHA","\u0640(?:\u064e\u0651|\u0651\u064e)",A.FR)
A.a66=new B.N("ARABIC LIGATURE SHADDA WITH DAMMA","\u0640(?:\u064f\u0651|\u0651\u064f)",A.Gs)
A.a5m=new B.N("ARABIC LIGATURE SHADDA WITH KASRA","\u0640(?:\u0650\u0651|\u0651\u0650)",A.GS)
A.b31=w(["\ufcfd","","","\ufd19"],x.s)
A.a6Y=new B.N("ARABIC LIGATURE SHEEN WITH ALEF MAKSURA","\u0634\u0649",A.b31)
A.aXJ=w(["\ufd0a","\ufd2e","\ufd38","\ufd26"],x.s)
A.a4V=new B.N("ARABIC LIGATURE SHEEN WITH HAH","\u0634\u062d",A.aXJ)
A.aY9=w(["","\ufd68","","\ufd67"],x.s)
A.a6V=new B.N("ARABIC LIGATURE SHEEN WITH HAH WITH MEEM","\u0634\u062d\u0645",A.aY9)
A.aU8=w(["","","","\ufdaa"],x.s)
A.a7s=new B.N("ARABIC LIGATURE SHEEN WITH HAH WITH YEH","\u0634\u062d\u064a",A.aU8)
A.aTx=w(["","\ufd32","\ufcea",""],x.s)
A.a7v=new B.N("ARABIC LIGATURE SHEEN WITH HEH","\u0634\u0647",A.aTx)
A.b3b=w(["\ufd09","\ufd2d","\ufd37","\ufd25"],x.s)
A.a5p=new B.N("ARABIC LIGATURE SHEEN WITH JEEM","\u0634\u062c",A.b3b)
A.aVi=w(["","","","\ufd69"],x.s)
A.a85=new B.N("ARABIC LIGATURE SHEEN WITH JEEM WITH YEH","\u0634\u062c\u064a",A.aVi)
A.aVh=w(["\ufd0b","\ufd2f","\ufd39","\ufd27"],x.s)
A.a4Q=new B.N("ARABIC LIGATURE SHEEN WITH KHAH","\u0634\u062e",A.aVh)
A.aD0=w(["\ufd0c","\ufd30","\ufce9","\ufd28"],x.s)
A.a5h=new B.N("ARABIC LIGATURE SHEEN WITH MEEM","\u0634\u0645",A.aD0)
A.aWv=w(["","\ufd6b","","\ufd6a"],x.s)
A.a6U=new B.N(y.b,"\u0634\u0645\u062e",A.aWv)
A.b5y=w(["","\ufd6d","","\ufd6c"],x.s)
A.a6r=new B.N(y.f,"\u0634\u0645\u0645",A.b5y)
A.aX1=w(["\ufd0d","","","\ufd29"],x.s)
A.a7p=new B.N("ARABIC LIGATURE SHEEN WITH REH","\u0634\u0631",A.aX1)
A.aYP=w(["\ufcfe","","","\ufd1a"],x.s)
A.a6f=new B.N("ARABIC LIGATURE SHEEN WITH YEH","\u0634\u064a",A.aYP)
A.b0E=w(["\ufcf5","","","\ufd11"],x.s)
A.a7h=new B.N("ARABIC LIGATURE TAH WITH ALEF MAKSURA","\u0637\u0649",A.b0E)
A.b4b=w(["\ufc26","\ufcb8","",""],x.s)
A.a7d=new B.N("ARABIC LIGATURE TAH WITH HAH","\u0637\u062d",A.b4b)
A.aYC=w(["\ufc27","\ufd33","\ufd3a",""],x.s)
A.a5O=new B.N("ARABIC LIGATURE TAH WITH MEEM","\u0637\u0645",A.aYC)
A.b3f=w(["","\ufd72","","\ufd71"],x.s)
A.a4P=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH HAH","\u0637\u0645\u062d",A.b3f)
A.b2X=w(["","\ufd73","",""],x.s)
A.a88=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH MEEM","\u0637\u0645\u0645",A.b2X)
A.aOJ=w(["","","","\ufd74"],x.s)
A.a4n=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH YEH","\u0637\u0645\u064a",A.aOJ)
A.asz=w(["\ufcf6","","","\ufd12"],x.s)
A.a78=new B.N("ARABIC LIGATURE TAH WITH YEH","\u0637\u064a",A.asz)
A.alD=w(["\ufc0f","","","\ufc74"],x.s)
A.a7_=new B.N("ARABIC LIGATURE TEH WITH ALEF MAKSURA","\u062a\u0649",A.alD)
A.b__=w(["\ufc0c","\ufca2","",""],x.s)
A.a6C=new B.N("ARABIC LIGATURE TEH WITH HAH","\u062a\u062d",A.b__)
A.b17=w(["","\ufd52","","\ufd51"],x.s)
A.a7u=new B.N("ARABIC LIGATURE TEH WITH HAH WITH JEEM","\u062a\u062d\u062c",A.b17)
A.aGl=w(["","\ufd53","",""],x.s)
A.a8O=new B.N("ARABIC LIGATURE TEH WITH HAH WITH MEEM","\u062a\u062d\u0645",A.aGl)
A.b0K=w(["","\ufca5","\ufce4",""],x.s)
A.a8I=new B.N("ARABIC LIGATURE TEH WITH HEH","\u062a\u0647",A.b0K)
A.aVm=w(["\ufc0b","\ufca1","",""],x.s)
A.a5X=new B.N("ARABIC LIGATURE TEH WITH JEEM","\u062a\u062c",A.aVm)
A.b2O=w(["","","","\ufda0"],x.s)
A.a5j=new B.N(y.g,"\u062a\u062c\u0649",A.b2O)
A.aX5=w(["","\ufd50","",""],x.s)
A.a59=new B.N("ARABIC LIGATURE TEH WITH JEEM WITH MEEM","\u062a\u062c\u0645",A.aX5)
A.aVg=w(["","","","\ufd9f"],x.s)
A.a8j=new B.N("ARABIC LIGATURE TEH WITH JEEM WITH YEH","\u062a\u062c\u064a",A.aVg)
A.ay8=w(["\ufc0d","\ufca3","",""],x.s)
A.a7D=new B.N("ARABIC LIGATURE TEH WITH KHAH","\u062a\u062e",A.ay8)
A.b2U=w(["","","","\ufda2"],x.s)
A.a5v=new B.N(y.L,"\u062a\u062e\u0649",A.b2U)
A.b4Q=w(["","\ufd54","",""],x.s)
A.a64=new B.N("ARABIC LIGATURE TEH WITH KHAH WITH MEEM","\u062a\u062e\u0645",A.b4Q)
A.aXd=w(["","","","\ufda1"],x.s)
A.a5B=new B.N("ARABIC LIGATURE TEH WITH KHAH WITH YEH","\u062a\u062e\u064a",A.aXd)
A.b4c=w(["\ufc0e","\ufca4","\ufce3","\ufc72"],x.s)
A.a8C=new B.N("ARABIC LIGATURE TEH WITH MEEM","\u062a\u0645",A.b4c)
A.b4J=w(["","","","\ufda4"],x.s)
A.a5g=new B.N(y.u,"\u062a\u0645\u0649",A.b4J)
A.aGp=w(["","\ufd56","",""],x.s)
A.a7w=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH HAH","\u062a\u0645\u062d",A.aGp)
A.aZt=w(["","\ufd55","",""],x.s)
A.a7N=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH JEEM","\u062a\u0645\u062c",A.aZt)
A.b3i=w(["","\ufd57","",""],x.s)
A.a70=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH KHAH","\u062a\u0645\u062e",A.b3i)
A.aY6=w(["","","","\ufda3"],x.s)
A.a8E=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH YEH","\u062a\u0645\u064a",A.aY6)
A.b_h=w(["","","","\ufc73"],x.s)
A.a6y=new B.N("ARABIC LIGATURE TEH WITH NOON","\u062a\u0646",A.b_h)
A.b1u=w(["","","","\ufc70"],x.s)
A.a7K=new B.N("ARABIC LIGATURE TEH WITH REH","\u062a\u0631",A.b1u)
A.b_J=w(["\ufc10","","","\ufc75"],x.s)
A.a8y=new B.N("ARABIC LIGATURE TEH WITH YEH","\u062a\u064a",A.b_J)
A.aZz=w(["","","","\ufc71"],x.s)
A.a8P=new B.N("ARABIC LIGATURE TEH WITH ZAIN","\u062a\u0632",A.aZz)
A.b13=w(["\ufc5b","","",""],x.s)
A.a5H=new B.N(y.I,"\u0630\u0670",A.b13)
A.aMt=w(["\ufc13","","","\ufc7a"],x.s)
A.a4t=new B.N("ARABIC LIGATURE THEH WITH ALEF MAKSURA","\u062b\u0649",A.aMt)
A.aVz=w(["","","\ufce6",""],x.s)
A.a6J=new B.N("ARABIC LIGATURE THEH WITH HEH","\u062b\u0647",A.aVz)
A.aVY=w(["\ufc11","","",""],x.s)
A.a86=new B.N("ARABIC LIGATURE THEH WITH JEEM","\u062b\u062c",A.aVY)
A.aF0=w(["\ufc12","\ufca6","\ufce5","\ufc78"],x.s)
A.a8Q=new B.N("ARABIC LIGATURE THEH WITH MEEM","\u062b\u0645",A.aF0)
A.b3r=w(["","","","\ufc79"],x.s)
A.a8a=new B.N("ARABIC LIGATURE THEH WITH NOON","\u062b\u0646",A.b3r)
A.aWG=w(["","","","\ufc76"],x.s)
A.a8F=new B.N("ARABIC LIGATURE THEH WITH REH","\u062b\u0631",A.aWG)
A.b1x=w(["\ufc14","","","\ufc7b"],x.s)
A.a8N=new B.N("ARABIC LIGATURE THEH WITH YEH","\u062b\u064a",A.b1x)
A.b25=w(["","","","\ufc77"],x.s)
A.a6g=new B.N("ARABIC LIGATURE THEH WITH ZAIN","\u062b\u0632",A.b25)
A.b4o=w(["\ufbf9","\ufbfb","","\ufbfa"],x.s)
A.a5w=new B.N(y.M,"\u0626\u0649",A.b4o)
A.aUm=w(["\ufc59","","","\ufc95"],x.s)
A.a62=new B.N("ARABIC LIGATURE YEH WITH ALEF MAKSURA","\u064a\u0649",A.aUm)
A.b15=w(["\ufc56","\ufcdb","",""],x.s)
A.a8g=new B.N("ARABIC LIGATURE YEH WITH HAH","\u064a\u062d",A.b15)
A.aYu=w(["","","","\ufdae"],x.s)
A.a87=new B.N("ARABIC LIGATURE YEH WITH HAH WITH YEH","\u064a\u062d\u064a",A.aYu)
A.b4f=w(["\ufbec","","","\ufbed"],x.s)
A.a4u=new B.N(y.A,"\u0626\u06d5",A.b4f)
A.b5p=w(["\ufbea","","","\ufbeb"],x.s)
A.a8h=new B.N(y.j,"\u0626\u0627",A.b5p)
A.b3G=w(["\ufc03","","","\ufc68"],x.s)
A.a7F=new B.N(y.R,"\u0626\u0649",A.b3G)
A.asd=w(["\ufbf6","\ufbf8","","\ufbf7"],x.s)
A.a4D=new B.N(y.O,"\u0626\u06d0",A.asd)
A.aXB=w(["\ufc01","\ufc98","",""],x.s)
A.a7A=new B.N(y.V,"\u0626\u062d",A.aXB)
A.b2Y=w(["","\ufc9b","\ufce0",""],x.s)
A.a7e=new B.N(y.U,"\u0626\u0647",A.b2Y)
A.b_S=w(["\ufc00","\ufc97","",""],x.s)
A.a6M=new B.N(y.q,"\u0626\u062c",A.b_S)
A.b4G=w(["","\ufc99","",""],x.s)
A.a8K=new B.N(y.S,"\u0626\u062e",A.b4G)
A.b4X=w(["\ufc02","\ufc9a","\ufcdf","\ufc66"],x.s)
A.a83=new B.N(y.o,"\u0626\u0645",A.b4X)
A.aZA=w(["","","","\ufc67"],x.s)
A.a6j=new B.N(y.D,"\u0626\u0646",A.aZA)
A.b0S=w(["\ufbf2","","","\ufbf3"],x.s)
A.a6h=new B.N(y.W,"\u0626\u06c6",A.b0S)
A.aEm=w(["","","","\ufc64"],x.s)
A.a7P=new B.N(y.a,"\u0626\u0631",A.aEm)
A.aWo=w(["\ufbf0","","","\ufbf1"],x.s)
A.a6t=new B.N(y.X,"\u0626\u06c7",A.aWo)
A.aUF=w(["\ufbee","","","\ufbef"],x.s)
A.a7B=new B.N(y.aK,"\u0626\u0648",A.aUF)
A.aEn=w(["\ufc04","","","\ufc69"],x.s)
A.a5K=new B.N(y.cN,"\u0626\u064a",A.aEn)
A.b2y=w(["\ufbf4","","","\ufbf5"],x.s)
A.a5n=new B.N(y.aQ,"\u0626\u06c8",A.b2y)
A.b1w=w(["","","","\ufc65"],x.s)
A.a6D=new B.N(y.Z,"\u0626\u0632",A.b1w)
A.b2L=w(["","\ufcde","\ufcf1",""],x.s)
A.a72=new B.N("ARABIC LIGATURE YEH WITH HEH","\u064a\u0647",A.b2L)
A.b3Q=w(["\ufc55","\ufcda","",""],x.s)
A.a6A=new B.N("ARABIC LIGATURE YEH WITH JEEM","\u064a\u062c",A.b3Q)
A.b4n=w(["","","","\ufdaf"],x.s)
A.a4G=new B.N("ARABIC LIGATURE YEH WITH JEEM WITH YEH","\u064a\u062c\u064a",A.b4n)
A.b_4=w(["\ufc57","\ufcdc","",""],x.s)
A.a5f=new B.N("ARABIC LIGATURE YEH WITH KHAH","\u064a\u062e",A.b_4)
A.aYs=w(["\ufc58","\ufcdd","\ufcf0","\ufc93"],x.s)
A.a4z=new B.N("ARABIC LIGATURE YEH WITH MEEM","\u064a\u0645",A.aYs)
A.b4j=w(["","\ufd9d","","\ufd9c"],x.s)
A.a5Z=new B.N("ARABIC LIGATURE YEH WITH MEEM WITH MEEM","\u064a\u0645\u0645",A.b4j)
A.aln=w(["","","","\ufdb0"],x.s)
A.a8l=new B.N("ARABIC LIGATURE YEH WITH MEEM WITH YEH","\u064a\u0645\u064a",A.aln)
A.b2o=w(["","","","\ufc94"],x.s)
A.a6i=new B.N("ARABIC LIGATURE YEH WITH NOON","\u064a\u0646",A.b2o)
A.aWa=w(["","","","\ufc91"],x.s)
A.a5A=new B.N("ARABIC LIGATURE YEH WITH REH","\u064a\u0631",A.aWa)
A.b2T=w(["\ufc5a","","","\ufc96"],x.s)
A.a4x=new B.N("ARABIC LIGATURE YEH WITH YEH","\u064a\u064a",A.b2T)
A.b3V=w(["","","","\ufc92"],x.s)
A.a51=new B.N("ARABIC LIGATURE YEH WITH ZAIN","\u064a\u0632",A.b3V)
A.aXE=w(["\ufc28","\ufcb9","\ufd3b",""],x.s)
A.a6b=new B.N("ARABIC LIGATURE ZAH WITH MEEM","\u0638\u0645",A.aXE)
A.aWB=w([A.a5Q,A.a6R,A.a58,A.a56,A.a5i,A.a8B,A.a7f,A.a6T,A.a5D,A.a7l,A.a4H,A.a4T,A.a5I,A.a4p,A.a7T,A.a6H,A.a6w,A.a6Z,A.a4C,A.a4w,A.a5k,A.a7g,A.a8q,A.a5T,A.a74,A.a5z,A.a5E,A.a4W,A.a6X,A.a4r,A.a8T,A.a6K,A.a6O,A.a8f,A.a6k,A.a5b,A.a7I,A.a89,A.a5o,A.a7y,A.a4I,A.a4K,A.a8e,A.a8z,A.a68,A.a7X,A.a6o,A.a6v,A.a7Q,A.a6P,A.a5U,A.a8r,A.a7k,A.a7L,A.a84,A.a5t,A.a6N,A.a8H,A.a6x,A.a7z,A.a6G,A.a6u,A.a67,A.a5M,A.a8J,A.a7V,A.a7C,A.a8i,A.a57,A.a8c,A.a5W,A.a7n,A.a7x,A.a54,A.a50,A.a7S,A.a5x,A.a4m,A.a5_,A.a4s,A.a4J,A.a6q,A.a69,A.a4q,A.a5P,A.a6z,A.a6_,A.a5J,A.a8t,A.a7M,A.a4y,A.a7t,A.a8n,A.a4N,A.a7U,A.a5s,A.a8d,A.a81,A.a4E,A.a79,A.a5F,A.a7m,A.a8p,A.a4S,A.a5l,A.a6E,A.a5e,A.a5c,A.a6W,A.a7H,A.a4R,A.a5Y,A.a5a,A.a6L,A.a5R,A.a5r,A.a5q,A.a76,A.a5G,A.a8k,A.a6n,A.a7q,A.a5L,A.a8v,A.a8L,A.a8R,A.a6S,A.a7E,A.a52,A.a4X,A.a5C,A.a4Y,A.a7R,A.a7o,A.a75,A.a4F,A.a8_,A.a4L,A.a8S,A.a80,A.a7j,A.a4A,A.a7r,A.a61,A.a7Y,A.a5N,A.a8u,A.a6Q,A.a8s,A.a6l,A.a8A,A.a60,A.a6I,A.a7a,A.a4O,A.a8x,A.a7i,A.a7c,A.a6m,A.a4U,A.a8o,A.a6F,A.a7b,A.a6p,A.a4v,A.a53,A.a63,A.a6d,A.a8G,A.a73,A.a8w,A.a77,A.a55,A.a71,A.a8M,A.a8b,A.a7W,A.a6B,A.a5V,A.a5S,A.a82,A.a4Z,A.a4B,A.a6s,A.a5d,A.a65,A.a5u,A.a7O,A.a7J,A.a5y,A.a7G,A.a4o,A.a8m,A.a6e,A.a8D,A.a4M,A.a6c,A.a7Z,A.a6a,A.a66,A.a5m,A.a6Y,A.a4V,A.a6V,A.a7s,A.a7v,A.a5p,A.a85,A.a4Q,A.a5h,A.a6U,A.a6r,A.a7p,A.a6f,A.a7h,A.a7d,A.a5O,A.a4P,A.a88,A.a4n,A.a78,A.a7_,A.a6C,A.a7u,A.a8O,A.a8I,A.a5X,A.a5j,A.a59,A.a8j,A.a7D,A.a5v,A.a64,A.a5B,A.a8C,A.a5g,A.a7w,A.a7N,A.a70,A.a8E,A.a6y,A.a7K,A.a8y,A.a8P,A.a5H,A.a4t,A.a6J,A.a86,A.a8Q,A.a8a,A.a8F,A.a8N,A.a6g,A.a5w,A.a62,A.a8g,A.a87,A.a4u,A.a8h,A.a7F,A.a4D,A.a7A,A.a7e,A.a6M,A.a8K,A.a83,A.a6j,A.a6h,A.a7P,A.a6t,A.a7B,A.a5K,A.a5n,A.a6D,A.a72,A.a6A,A.a4G,A.a5f,A.a4z,A.a5Z,A.a8l,A.a6i,A.a5A,A.a4x,A.a51,A.a6b],C.a6("y<N>"))
A.b8v={"\u0621":0,"\u0622":1,"\u0623":2,"\u0624":3,"\u0625":4,"\u0626":5,"\u0627":6,"\u0628":7,"\u0629":8,"\u062a":9,"\u062b":10,"\u062c":11,"\u062d":12,"\u062e":13,"\u062f":14,"\u0630":15,"\u0631":16,"\u0632":17,"\u0633":18,"\u0634":19,"\u0635":20,"\u0636":21,"\u0637":22,"\u0638":23,"\u0639":24,"\u063a":25,"\u0640":26,"\u0641":27,"\u0642":28,"\u0643":29,"\u0644":30,"\u0645":31,"\u0646":32,"\u0647":33,"\u0648":34,"\u0649":35,"\u064a":36,"\u0671":37,"\u0677":38,"\u0679":39,"\u067a":40,"\u067b":41,"\u067e":42,"\u067f":43,"\u0680":44,"\u0683":45,"\u0684":46,"\u0686":47,"\u0687":48,"\u0688":49,"\u068c":50,"\u068d":51,"\u068e":52,"\u0691":53,"\u0698":54,"\u06a4":55,"\u06a6":56,"\u06a9":57,"\u06ad":58,"\u06af":59,"\u06b1":60,"\u06b3":61,"\u06ba":62,"\u06bb":63,"\u06be":64,"\u06c0":65,"\u06c1":66,"\u06c5":67,"\u06c6":68,"\u06c7":69,"\u06c8":70,"\u06c9":71,"\u06cb":72,"\u06cc":73,"\u06d0":74,"\u06d2":75,"\u06d3":76,"\u200d":77}
A.aZ7=w(["\ufe80","","",""],x.s)
A.aYg=w(["\ufe81","","","\ufe82"],x.s)
A.aT9=w(["\ufe83","","","\ufe84"],x.s)
A.ay6=w(["\ufe85","","","\ufe86"],x.s)
A.aXV=w(["\ufe87","","","\ufe88"],x.s)
A.b5g=w(["\ufe89","\ufe8b","\ufe8c","\ufe8a"],x.s)
A.aU4=w(["\ufe8d","","","\ufe8e"],x.s)
A.b0g=w(["\ufe8f","\ufe91","\ufe92","\ufe90"],x.s)
A.aXF=w(["\ufe93","","","\ufe94"],x.s)
A.b4r=w(["\ufe95","\ufe97","\ufe98","\ufe96"],x.s)
A.aUU=w(["\ufe99","\ufe9b","\ufe9c","\ufe9a"],x.s)
A.b0D=w(["\ufe9d","\ufe9f","\ufea0","\ufe9e"],x.s)
A.b3A=w(["\ufea1","\ufea3","\ufea4","\ufea2"],x.s)
A.aZe=w(["\ufea5","\ufea7","\ufea8","\ufea6"],x.s)
A.aXv=w(["\ufea9","","","\ufeaa"],x.s)
A.aYF=w(["\ufeab","","","\ufeac"],x.s)
A.aXh=w(["\ufead","","","\ufeae"],x.s)
A.b2R=w(["\ufeaf","","","\ufeb0"],x.s)
A.b2t=w(["\ufeb1","\ufeb3","\ufeb4","\ufeb2"],x.s)
A.b0P=w(["\ufeb5","\ufeb7","\ufeb8","\ufeb6"],x.s)
A.aT8=w(["\ufeb9","\ufebb","\ufebc","\ufeba"],x.s)
A.asv=w(["\ufebd","\ufebf","\ufec0","\ufebe"],x.s)
A.aXk=w(["\ufec1","\ufec3","\ufec4","\ufec2"],x.s)
A.aTh=w(["\ufec5","\ufec7","\ufec8","\ufec6"],x.s)
A.b5m=w(["\ufec9","\ufecb","\ufecc","\ufeca"],x.s)
A.b1S=w(["\ufecd","\ufecf","\ufed0","\ufece"],x.s)
A.b2J=w(["\u0640","\u0640","\u0640","\u0640"],x.s)
A.alm=w(["\ufed1","\ufed3","\ufed4","\ufed2"],x.s)
A.b4d=w(["\ufed5","\ufed7","\ufed8","\ufed6"],x.s)
A.aZV=w(["\ufed9","\ufedb","\ufedc","\ufeda"],x.s)
A.aQ0=w(["\ufedd","\ufedf","\ufee0","\ufede"],x.s)
A.aV6=w(["\ufee1","\ufee3","\ufee4","\ufee2"],x.s)
A.b0R=w(["\ufee5","\ufee7","\ufee8","\ufee6"],x.s)
A.b2B=w(["\ufee9","\ufeeb","\ufeec","\ufeea"],x.s)
A.b3W=w(["\ufeed","","","\ufeee"],x.s)
A.aZl=w(["\ufeef","\ufbe8","\ufbe9","\ufef0"],x.s)
A.aT4=w(["\ufef1","\ufef3","\ufef4","\ufef2"],x.s)
A.aYl=w(["\ufb50","","","\ufb51"],x.s)
A.b0j=w(["\ufbdd","","",""],x.s)
A.b1W=w(["\ufb66","\ufb68","\ufb69","\ufb67"],x.s)
A.b2j=w(["\ufb5e","\ufb60","\ufb61","\ufb5f"],x.s)
A.b5G=w(["\ufb52","\ufb54","\ufb55","\ufb53"],x.s)
A.b1G=w(["\ufb56","\ufb58","\ufb59","\ufb57"],x.s)
A.aVG=w(["\ufb62","\ufb64","\ufb65","\ufb63"],x.s)
A.b_t=w(["\ufb5a","\ufb5c","\ufb5d","\ufb5b"],x.s)
A.aXo=w(["\ufb76","\ufb78","\ufb79","\ufb77"],x.s)
A.b4g=w(["\ufb72","\ufb74","\ufb75","\ufb73"],x.s)
A.aXX=w(["\ufb7a","\ufb7c","\ufb7d","\ufb7b"],x.s)
A.b47=w(["\ufb7e","\ufb80","\ufb81","\ufb7f"],x.s)
A.aT7=w(["\ufb88","","","\ufb89"],x.s)
A.b_p=w(["\ufb84","","","\ufb85"],x.s)
A.b4p=w(["\ufb82","","","\ufb83"],x.s)
A.aWD=w(["\ufb86","","","\ufb87"],x.s)
A.b2H=w(["\ufb8c","","","\ufb8d"],x.s)
A.b5H=w(["\ufb8a","","","\ufb8b"],x.s)
A.b42=w(["\ufb6a","\ufb6c","\ufb6d","\ufb6b"],x.s)
A.aT2=w(["\ufb6e","\ufb70","\ufb71","\ufb6f"],x.s)
A.ay7=w(["\ufb8e","\ufb90","\ufb91","\ufb8f"],x.s)
A.b0T=w(["\ufbd3","\ufbd5","\ufbd6","\ufbd4"],x.s)
A.aYQ=w(["\ufb92","\ufb94","\ufb95","\ufb93"],x.s)
A.b19=w(["\ufb9a","\ufb9c","\ufb9d","\ufb9b"],x.s)
A.aZM=w(["\ufb96","\ufb98","\ufb99","\ufb97"],x.s)
A.aU6=w(["\ufb9e","","","\ufb9f"],x.s)
A.b2v=w(["\ufba0","\ufba2","\ufba3","\ufba1"],x.s)
A.b1g=w(["\ufbaa","\ufbac","\ufbad","\ufbab"],x.s)
A.aXM=w(["\ufba4","","","\ufba5"],x.s)
A.aWl=w(["\ufba6","\ufba8","\ufba9","\ufba7"],x.s)
A.aZa=w(["\ufbe0","","","\ufbe1"],x.s)
A.aZj=w(["\ufbd9","","","\ufbda"],x.s)
A.b_e=w(["\ufbd7","","","\ufbd8"],x.s)
A.aia=w(["\ufbdb","","","\ufbdc"],x.s)
A.b3g=w(["\ufbe2","","","\ufbe3"],x.s)
A.b5i=w(["\ufbde","","","\ufbdf"],x.s)
A.aWz=w(["\ufbfc","\ufbfe","\ufbff","\ufbfd"],x.s)
A.aZo=w(["\ufbe4","\ufbe6","\ufbe7","\ufbe5"],x.s)
A.aVn=w(["\ufbae","","","\ufbaf"],x.s)
A.aY4=w(["\ufbb0","","","\ufbb1"],x.s)
A.asc=w(["\u200d","\u200d","\u200d","\u200d"],x.s)
A.ic=new C.c6(A.b8v,[A.aZ7,A.aYg,A.aT9,A.ay6,A.aXV,A.b5g,A.aU4,A.b0g,A.aXF,A.b4r,A.aUU,A.b0D,A.b3A,A.aZe,A.aXv,A.aYF,A.aXh,A.b2R,A.b2t,A.b0P,A.aT8,A.asv,A.aXk,A.aTh,A.b5m,A.b1S,A.b2J,A.alm,A.b4d,A.aZV,A.aQ0,A.aV6,A.b0R,A.b2B,A.b3W,A.aZl,A.aT4,A.aYl,A.b0j,A.b1W,A.b2j,A.b5G,A.b1G,A.aVG,A.b_t,A.aXo,A.b4g,A.aXX,A.b47,A.aT7,A.b_p,A.b4p,A.aWD,A.b2H,A.b5H,A.b42,A.aT2,A.ay7,A.b0T,A.aYQ,A.b19,A.aZM,A.aU6,A.b2v,A.b1g,A.aXM,A.aWl,A.aZa,A.aZj,A.b_e,A.aia,A.b3g,A.b5i,A.aWz,A.aZo,A.aVn,A.aY4,A.asc],C.a6("c6<k,A<k>>"))
A.b8F={[y.z]:0,"ARABIC LIGATURE JALLAJALALOUHOU":1,[y.l]:2,"ARABIC LIGATURE ALLAH":3,"ARABIC LIGATURE AKBAR":4,"ARABIC LIGATURE ALAYHE":5,"ARABIC LIGATURE MOHAMMAD":6,"ARABIC LIGATURE RASOUL":7,"ARABIC LIGATURE SALAM":8,"ARABIC LIGATURE SALLA":9,"ARABIC LIGATURE WASALLAM":10,"RIAL SIGN":11,"ARABIC LIGATURE LAM WITH ALEF":12,[y.B]:13,[y.E]:14,[y.N]:15,"ARABIC LIGATURE AIN WITH ALEF MAKSURA":16,"ARABIC LIGATURE AIN WITH JEEM":17,"ARABIC LIGATURE AIN WITH JEEM WITH MEEM":18,"ARABIC LIGATURE AIN WITH MEEM":19,[y.y]:20,"ARABIC LIGATURE AIN WITH MEEM WITH MEEM":21,"ARABIC LIGATURE AIN WITH MEEM WITH YEH":22,"ARABIC LIGATURE AIN WITH YEH":23,[y.k]:24,"ARABIC LIGATURE ALEF WITH FATHATAN":25,"ARABIC LIGATURE BEH WITH ALEF MAKSURA":26,"ARABIC LIGATURE BEH WITH HAH":27,"ARABIC LIGATURE BEH WITH HAH WITH YEH":28,"ARABIC LIGATURE BEH WITH HEH":29,"ARABIC LIGATURE BEH WITH JEEM":30,"ARABIC LIGATURE BEH WITH KHAH":31,"ARABIC LIGATURE BEH WITH KHAH WITH YEH":32,"ARABIC LIGATURE BEH WITH MEEM":33,"ARABIC LIGATURE BEH WITH NOON":34,"ARABIC LIGATURE BEH WITH REH":35,"ARABIC LIGATURE BEH WITH YEH":36,"ARABIC LIGATURE BEH WITH ZAIN":37,"ARABIC LIGATURE DAD WITH ALEF MAKSURA":38,"ARABIC LIGATURE DAD WITH HAH":39,[y.P]:40,"ARABIC LIGATURE DAD WITH HAH WITH YEH":41,"ARABIC LIGATURE DAD WITH JEEM":42,"ARABIC LIGATURE DAD WITH KHAH":43,"ARABIC LIGATURE DAD WITH KHAH WITH MEEM":44,"ARABIC LIGATURE DAD WITH MEEM":45,"ARABIC LIGATURE DAD WITH REH":46,"ARABIC LIGATURE DAD WITH YEH":47,"ARABIC LIGATURE FEH WITH ALEF MAKSURA":48,"ARABIC LIGATURE FEH WITH HAH":49,"ARABIC LIGATURE FEH WITH JEEM":50,"ARABIC LIGATURE FEH WITH KHAH":51,"ARABIC LIGATURE FEH WITH KHAH WITH MEEM":52,"ARABIC LIGATURE FEH WITH MEEM":53,"ARABIC LIGATURE FEH WITH MEEM WITH YEH":54,"ARABIC LIGATURE FEH WITH YEH":55,"ARABIC LIGATURE GHAIN WITH ALEF MAKSURA":56,"ARABIC LIGATURE GHAIN WITH JEEM":57,"ARABIC LIGATURE GHAIN WITH MEEM":58,[y.h]:59,[y.Y]:60,"ARABIC LIGATURE GHAIN WITH MEEM WITH YEH":61,"ARABIC LIGATURE GHAIN WITH YEH":62,"ARABIC LIGATURE HAH WITH ALEF MAKSURA":63,"ARABIC LIGATURE HAH WITH JEEM":64,"ARABIC LIGATURE HAH WITH JEEM WITH YEH":65,"ARABIC LIGATURE HAH WITH MEEM":66,[y.t]:67,"ARABIC LIGATURE HAH WITH MEEM WITH YEH":68,"ARABIC LIGATURE HAH WITH YEH":69,"ARABIC LIGATURE HEH WITH ALEF MAKSURA":70,"ARABIC LIGATURE HEH WITH JEEM":71,"ARABIC LIGATURE HEH WITH MEEM":72,"ARABIC LIGATURE HEH WITH MEEM WITH JEEM":73,"ARABIC LIGATURE HEH WITH MEEM WITH MEEM":74,[y.c]:75,"ARABIC LIGATURE HEH WITH YEH":76,"ARABIC LIGATURE JEEM WITH ALEF MAKSURA":77,"ARABIC LIGATURE JEEM WITH HAH":78,[y.s]:79,"ARABIC LIGATURE JEEM WITH HAH WITH YEH":80,"ARABIC LIGATURE JEEM WITH MEEM":81,[y._]:82,"ARABIC LIGATURE JEEM WITH MEEM WITH HAH":83,"ARABIC LIGATURE JEEM WITH MEEM WITH YEH":84,"ARABIC LIGATURE JEEM WITH YEH":85,"ARABIC LIGATURE KAF WITH ALEF":86,"ARABIC LIGATURE KAF WITH ALEF MAKSURA":87,"ARABIC LIGATURE KAF WITH HAH":88,"ARABIC LIGATURE KAF WITH JEEM":89,"ARABIC LIGATURE KAF WITH KHAH":90,"ARABIC LIGATURE KAF WITH LAM":91,"ARABIC LIGATURE KAF WITH MEEM":92,"ARABIC LIGATURE KAF WITH MEEM WITH MEEM":93,"ARABIC LIGATURE KAF WITH MEEM WITH YEH":94,"ARABIC LIGATURE KAF WITH YEH":95,"ARABIC LIGATURE KHAH WITH ALEF MAKSURA":96,"ARABIC LIGATURE KHAH WITH HAH":97,"ARABIC LIGATURE KHAH WITH JEEM":98,"ARABIC LIGATURE KHAH WITH MEEM":99,"ARABIC LIGATURE KHAH WITH YEH":100,"ARABIC LIGATURE LAM WITH ALEF MAKSURA":101,"ARABIC LIGATURE LAM WITH HAH":102,[y.C]:103,"ARABIC LIGATURE LAM WITH HAH WITH MEEM":104,"ARABIC LIGATURE LAM WITH HAH WITH YEH":105,"ARABIC LIGATURE LAM WITH HEH":106,"ARABIC LIGATURE LAM WITH JEEM":107,"ARABIC LIGATURE LAM WITH JEEM WITH JEEM":108,"ARABIC LIGATURE LAM WITH JEEM WITH MEEM":109,"ARABIC LIGATURE LAM WITH JEEM WITH YEH":110,"ARABIC LIGATURE LAM WITH KHAH":111,"ARABIC LIGATURE LAM WITH KHAH WITH MEEM":112,"ARABIC LIGATURE LAM WITH MEEM":113,"ARABIC LIGATURE LAM WITH MEEM WITH HAH":114,"ARABIC LIGATURE LAM WITH MEEM WITH YEH":115,"ARABIC LIGATURE LAM WITH YEH":116,"ARABIC LIGATURE MEEM WITH ALEF":117,"ARABIC LIGATURE MEEM WITH ALEF MAKSURA":118,"ARABIC LIGATURE MEEM WITH HAH":119,"ARABIC LIGATURE MEEM WITH HAH WITH JEEM":120,"ARABIC LIGATURE MEEM WITH HAH WITH MEEM":121,"ARABIC LIGATURE MEEM WITH HAH WITH YEH":122,"ARABIC LIGATURE MEEM WITH JEEM":123,"ARABIC LIGATURE MEEM WITH JEEM WITH HAH":124,"ARABIC LIGATURE MEEM WITH JEEM WITH KHAH":125,"ARABIC LIGATURE MEEM WITH JEEM WITH MEEM":126,"ARABIC LIGATURE MEEM WITH JEEM WITH YEH":127,"ARABIC LIGATURE MEEM WITH KHAH":128,"ARABIC LIGATURE MEEM WITH KHAH WITH JEEM":129,"ARABIC LIGATURE MEEM WITH KHAH WITH MEEM":130,"ARABIC LIGATURE MEEM WITH KHAH WITH YEH":131,"ARABIC LIGATURE MEEM WITH MEEM":132,"ARABIC LIGATURE MEEM WITH MEEM WITH YEH":133,"ARABIC LIGATURE MEEM WITH YEH":134,"ARABIC LIGATURE NOON WITH ALEF MAKSURA":135,"ARABIC LIGATURE NOON WITH HAH":136,[y.d]:137,"ARABIC LIGATURE NOON WITH HAH WITH MEEM":138,"ARABIC LIGATURE NOON WITH HAH WITH YEH":139,"ARABIC LIGATURE NOON WITH HEH":140,"ARABIC LIGATURE NOON WITH JEEM":141,[y.w]:142,"ARABIC LIGATURE NOON WITH JEEM WITH HAH":143,"ARABIC LIGATURE NOON WITH JEEM WITH MEEM":144,"ARABIC LIGATURE NOON WITH JEEM WITH YEH":145,"ARABIC LIGATURE NOON WITH KHAH":146,"ARABIC LIGATURE NOON WITH MEEM":147,[y.J]:148,"ARABIC LIGATURE NOON WITH MEEM WITH YEH":149,"ARABIC LIGATURE NOON WITH NOON":150,"ARABIC LIGATURE NOON WITH REH":151,"ARABIC LIGATURE NOON WITH YEH":152,"ARABIC LIGATURE NOON WITH ZAIN":153,"ARABIC LIGATURE QAF WITH ALEF MAKSURA":154,"ARABIC LIGATURE QAF WITH HAH":155,"ARABIC LIGATURE QAF WITH MEEM":156,"ARABIC LIGATURE QAF WITH MEEM WITH HAH":157,"ARABIC LIGATURE QAF WITH MEEM WITH MEEM":158,"ARABIC LIGATURE QAF WITH MEEM WITH YEH":159,"ARABIC LIGATURE QAF WITH YEH":160,[y.m]:161,[y.G]:162,"ARABIC LIGATURE SAD WITH ALEF MAKSURA":163,"ARABIC LIGATURE SAD WITH HAH":164,"ARABIC LIGATURE SAD WITH HAH WITH HAH":165,"ARABIC LIGATURE SAD WITH HAH WITH YEH":166,"ARABIC LIGATURE SAD WITH KHAH":167,"ARABIC LIGATURE SAD WITH MEEM":168,"ARABIC LIGATURE SAD WITH MEEM WITH MEEM":169,"ARABIC LIGATURE SAD WITH REH":170,"ARABIC LIGATURE SAD WITH YEH":171,[y.K]:172,"ARABIC LIGATURE SEEN WITH ALEF MAKSURA":173,"ARABIC LIGATURE SEEN WITH HAH":174,"ARABIC LIGATURE SEEN WITH HAH WITH JEEM":175,"ARABIC LIGATURE SEEN WITH HEH":176,"ARABIC LIGATURE SEEN WITH JEEM":177,[y.i]:178,"ARABIC LIGATURE SEEN WITH JEEM WITH HAH":179,"ARABIC LIGATURE SEEN WITH KHAH":180,[y.v]:181,"ARABIC LIGATURE SEEN WITH KHAH WITH YEH":182,"ARABIC LIGATURE SEEN WITH MEEM":183,"ARABIC LIGATURE SEEN WITH MEEM WITH HAH":184,"ARABIC LIGATURE SEEN WITH MEEM WITH JEEM":185,"ARABIC LIGATURE SEEN WITH MEEM WITH MEEM":186,"ARABIC LIGATURE SEEN WITH REH":187,"ARABIC LIGATURE SEEN WITH YEH":188,"ARABIC LIGATURE SHADDA WITH DAMMA":189,[y.F]:190,[y.r]:191,[y.H]:192,"ARABIC LIGATURE SHADDA WITH FATHA":193,[y.n]:194,[y.e]:195,"ARABIC LIGATURE SHADDA WITH KASRA":196,[y.Q]:197,[y.T]:198,[y.x]:199,[y.p]:200,"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF ISOLATED FORM":201,"ARABIC LIGATURE SHEEN WITH ALEF MAKSURA":202,"ARABIC LIGATURE SHEEN WITH HAH":203,"ARABIC LIGATURE SHEEN WITH HAH WITH MEEM":204,"ARABIC LIGATURE SHEEN WITH HAH WITH YEH":205,"ARABIC LIGATURE SHEEN WITH HEH":206,"ARABIC LIGATURE SHEEN WITH JEEM":207,"ARABIC LIGATURE SHEEN WITH JEEM WITH YEH":208,"ARABIC LIGATURE SHEEN WITH KHAH":209,"ARABIC LIGATURE SHEEN WITH MEEM":210,[y.b]:211,[y.f]:212,"ARABIC LIGATURE SHEEN WITH REH":213,"ARABIC LIGATURE SHEEN WITH YEH":214,"ARABIC LIGATURE TAH WITH ALEF MAKSURA":215,"ARABIC LIGATURE TAH WITH HAH":216,"ARABIC LIGATURE TAH WITH MEEM":217,"ARABIC LIGATURE TAH WITH MEEM WITH HAH":218,"ARABIC LIGATURE TAH WITH MEEM WITH MEEM":219,"ARABIC LIGATURE TAH WITH MEEM WITH YEH":220,"ARABIC LIGATURE TAH WITH YEH":221,"ARABIC LIGATURE TEH WITH ALEF MAKSURA":222,"ARABIC LIGATURE TEH WITH HAH":223,"ARABIC LIGATURE TEH WITH HAH WITH JEEM":224,"ARABIC LIGATURE TEH WITH HAH WITH MEEM":225,"ARABIC LIGATURE TEH WITH HEH":226,"ARABIC LIGATURE TEH WITH JEEM":227,[y.g]:228,"ARABIC LIGATURE TEH WITH JEEM WITH MEEM":229,"ARABIC LIGATURE TEH WITH JEEM WITH YEH":230,"ARABIC LIGATURE TEH WITH KHAH":231,[y.L]:232,"ARABIC LIGATURE TEH WITH KHAH WITH MEEM":233,"ARABIC LIGATURE TEH WITH KHAH WITH YEH":234,"ARABIC LIGATURE TEH WITH MEEM":235,[y.u]:236,"ARABIC LIGATURE TEH WITH MEEM WITH HAH":237,"ARABIC LIGATURE TEH WITH MEEM WITH JEEM":238,"ARABIC LIGATURE TEH WITH MEEM WITH KHAH":239,"ARABIC LIGATURE TEH WITH MEEM WITH YEH":240,"ARABIC LIGATURE TEH WITH NOON":241,"ARABIC LIGATURE TEH WITH REH":242,"ARABIC LIGATURE TEH WITH YEH":243,"ARABIC LIGATURE TEH WITH ZAIN":244,[y.I]:245,"ARABIC LIGATURE THEH WITH ALEF MAKSURA":246,"ARABIC LIGATURE THEH WITH HEH":247,"ARABIC LIGATURE THEH WITH JEEM":248,"ARABIC LIGATURE THEH WITH MEEM":249,"ARABIC LIGATURE THEH WITH NOON":250,"ARABIC LIGATURE THEH WITH REH":251,"ARABIC LIGATURE THEH WITH YEH":252,"ARABIC LIGATURE THEH WITH ZAIN":253,[y.M]:254,"ARABIC LIGATURE YEH WITH ALEF MAKSURA":255,"ARABIC LIGATURE YEH WITH HAH":256,"ARABIC LIGATURE YEH WITH HAH WITH YEH":257,[y.A]:258,[y.j]:259,[y.R]:260,[y.O]:261,[y.V]:262,[y.U]:263,[y.q]:264,[y.S]:265,[y.o]:266,[y.D]:267,[y.W]:268,[y.a]:269,[y.X]:270,[y.aK]:271,[y.cN]:272,[y.aQ]:273,[y.Z]:274,"ARABIC LIGATURE YEH WITH HEH":275,"ARABIC LIGATURE YEH WITH JEEM":276,"ARABIC LIGATURE YEH WITH JEEM WITH YEH":277,"ARABIC LIGATURE YEH WITH KHAH":278,"ARABIC LIGATURE YEH WITH MEEM":279,"ARABIC LIGATURE YEH WITH MEEM WITH MEEM":280,"ARABIC LIGATURE YEH WITH MEEM WITH YEH":281,"ARABIC LIGATURE YEH WITH NOON":282,"ARABIC LIGATURE YEH WITH REH":283,"ARABIC LIGATURE YEH WITH YEH":284,"ARABIC LIGATURE YEH WITH ZAIN":285,"ARABIC LIGATURE ZAH WITH MEEM":286}
A.M2=new C.c6(A.b8F,[!1,!1,!1,!0,!1,!1,!1,!1,!1,!1,!1,!1,!0,!0,!0,!0,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1],x.o)
A.b81=new C.bG([48,0,49,52,50,44,51,28,52,50,53,38,54,14,55,42,56,26,57,22],C.a6("bG<t,t>"))
A.aPF=w([88,114,39],x.t)
A.aK9=w([76,102,51],x.t)
A.a9g=w([100,108,27],x.t)
A.aRq=w([94,66,33],x.t)
A.aSN=w([98,92,29],x.t)
A.aJ8=w([70,78,57],x.t)
A.aea=w([122,80,5],x.t)
A.acd=w([110,68,17],x.t)
A.adF=w([118,72,9],x.t)
A.aag=w([104,116,23],x.t)
A.b82=new C.bG([48,A.aPF,49,A.aK9,50,A.a9g,51,A.aRq,52,A.aSN,53,A.aJ8,54,A.aea,55,A.acd,56,A.adF,57,A.aag],C.a6("bG<t,A<t>>"))
A.bjf=new D.Fu(!0,null,null,null,null,null,F.cU,10,null,null,null,null,null,null,null,null,null,null,null,null)
A.buc=new B.aPX(0,"start")
A.bud=new B.aPY(0,"start")})();(function lazyInitializers(){var w=a.lazyFinal
w($,"bQc","bij",()=>C.bS("[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06dc\u06df-\u06e8\u06ea-\u06ed\u08d4-\u08e1\u08d4-\u08ed\u08e3-\u08ff]",!0,!0))})()};
(a=>{a["CkMpw5/GEdn1mYnzmDB1nPw84H4="]=a.current})($__dart_deferred_initializers__);