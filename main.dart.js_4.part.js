((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,E,D,F,B={
bcX(d){return new C.fb(B.bBG(d),x.e)},
bBG(d){return function(){var w=d
var v=0,u=1,t=[],s,r
return function $async$bcX(e,f,g){if(f===1){t.push(g)
v=u}for(;;)switch(v){case 0:s=w.length,r=0
case 2:if(!(r<s)){v=4
break}v=5
return e.b=w[r],1
case 5:case 3:++r
v=2
break
case 4:return 0
case 1:return e.c=t.at(-1),3}}}},
lm:function lm(d,e){this.a=d
this.b=e},
akx:function akx(){this.d=this.c=null},
N:function N(d,e,f){this.a=d
this.b=e
this.c=f},
aky:function aky(){},
XS:function XS(){},
al0(d){return new B.XT(d)},
XT:function XT(d){this.a=d},
XU:function XU(d,e){this.a=d
this.b=e},
wf:function wf(d,e,f,g,h,i){var _=this
_.e=d
_.f=e
_.a=f
_.b=g
_.c=h
_.d=i},
akZ:function akZ(){},
al_:function al_(d){this.a=d},
a8h:function a8h(d,e,f,g,h,i,j){var _=this
_.b=d
_.c=e
_.d=f
_.e=g
_.f=h
_.r=i
_.w=j
_.a=null},
XV:function XV(d,e,f,g){var _=this
_.d=d
_.f=e
_.z=f
_.Q=g
_.a=_.b=null},
aNh:function aNh(d,e){this.a=d
this.b=e},
aNi:function aNi(d,e){this.a=d
this.b=e},
U9:function U9(d,e,f){this.a=d
this.b=e
this.c=f},
a7F:function a7F(){this.b=this.a=0},
a7E:function a7E(d,e,f,g){var _=this
_.f=d
_.w=e
_.z=f
_.b=g
_.a=null},
ahF:function ahF(){},
aj7(d){var w,v,u
try{w=new B.akx().b_b(d)
v=C.eI(B.bK2(w),0,null)
return v}catch(u){return d}},
Hv(d){var w=0,v=C.u(x.H),u,t,s,r,q
var $async$Hv=C.p(function(e,f){if(e===1)return C.q(f,v)
for(;;)switch(w){case 0:if(d.length===0){w=1
break}t=D
s=C
r=B.bKp()
q=C
w=5
return C.d(D.bee(),$async$Hv)
case 5:w=4
return C.d(s.ajg(r,new q.adM(f,d),null,x.I,x.D),$async$Hv)
case 4:w=3
return C.d(t.beh(f),$async$Hv)
case 3:case 1:return C.r(u,v)}})
return C.t($async$Hv,v)},
bFr(d){var w=C.wr(d.a),v=D.bb3()
v.Td(D.bbW(new B.b68(d,new D.F9(w,null)),F.oA))
return v.hy(0)},
b68:function b68(d,e){this.a=d
this.b=e},
bIE(d,e){var w
if(!e.a4(0,d))return!1
w=e.h(0,d)
return w[3].length!==0||w[2].length!==0},
bID(d,e){var w
if(!e.a4(0,d))return!1
w=e.h(0,d)
return w[1].length!==0||w[2].length!==0},
bIF(d,e){if(!e.a4(0,d))return!1
return e.h(0,d)[2].length!==0},
bK2(d){var w,v,u,t,s,r=D.bgJ(d).a,q=C.b([],x.t)
for(w=r.length,v=0;v<r.length;r.length===w||(0,C.z)(r),++v){u=r[v]
t=u.c
s=C.b(t.slice(0),C.a4(t))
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
B.lm.prototype={}
B.akx.prototype={
aD0(){var w,v,u,t,s=this
if(s.c!=null)return
w=C.b([],x.s)
s.d=C.x(x.S,x.h)
for(v=0,u=0;u<286;++u){t=A.aVa[u]
if(A.V7.aVu(t.a)){w.push("("+t.b+")")
s.d.j(0,v,t.c);++v}}if(w.length!==0)s.c=C.bY(E.m.br(w,"|"),!0,!0)},
axW(d){var w=this.d
if(w==null)return null
return w.h(0,d)},
b_b(a3){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=this
if(a3.length===0)return""
w=C.b([],x.L)
for(v=0;v<B.bcX(a3).gn(0);++v){u=B.bcX(a3).bS(0,v)
t=$.bfc()
if(t.b.test(u))continue
if(!A.i7.a4(0,u))w.push(new B.lm(u,-1))
else if(w.length===0)w.push(new B.lm(u,0))
else{s=E.m.gah(w)
if(s.b===-1)w.push(new B.lm(u,0))
else if(!B.bIE(u,A.i7))w.push(new B.lm(u,0))
else{t=s.a
if(!B.bID(t,A.i7))w.push(new B.lm(u,0))
else if(s.b===3&&!B.bIF(t,A.i7))w.push(new B.lm(u,0))
else if(s.b===0){s.b=1
w.push(new B.lm(u,3))}else{s.b=2
w.push(new B.lm(u,3))}}}t=w.length
t=t>1&&w[t-2].a==="\u200d"
if(t)E.m.ey(w,w.length-2)}if(w.length!==0&&E.m.gah(w).a==="\u200d")w.pop()
a2.aD0()
if(a2.c!=null){t=$.bfc()
r=C.ej(a3,t,"")
t=a2.c.uZ(0,r)
q=C.L(t,C.m(t).i("o.E"))
for(t=C.a4(q).i("cd<1>"),p=new C.cd(q,t),p=new C.bm(p,p.gn(0),t.i("bm<aj.E>")),t=t.i("aj.E");p.q();){o=p.d
o=(o==null?t.a(o):o).b
m=o.length-1
l=0
for(;;){if(!(l<m)){n=-1
break}k=l+1
if(o[k]!=null){n=l
break}l=k}if(n===-1)continue
j=a2.axW(n)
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
w[i]=new B.lm(o,-1)
for(d=i+1;d<h;++d)w[d]=new B.lm("",-1)}}a0=new C.d8("")
for(v=0;v<w.length;++v){a1=w[v]
t=a1.a
if(t.length!==0){p=a1.b
if(p===-1||p===255)a0.a+=t
else if(A.i7.a4(0,t)){t=A.i7.h(0,t)[a1.b]
a0.a+=t}else a0.a+=t}}t=a0.a
return t.charCodeAt(0)==0?t:t}}
B.N.prototype={}
B.aky.prototype={
aVu(d){var w
if(A.Lg.a4(0,d)){w=A.Lg.h(0,d)
w.toString
return w}if(A.Lj.a4(0,d)){w=A.Lj.h(0,d)
w.toString
return w}return!1}}
B.XS.prototype={
Lw(d,e,f,g,h,i){return new C.fb(this.aWg(d,e,f,g,h,i),x.Z)},
aWg(d,e,f,g,h,i){var w=this
return function(){var v=d,u=e,t=f,s=g,r=h,q=i
var p=0,o=2,n=[],m,l,k,j,a0,a1,a2,a3
return function $async$Lw(a4,a5,a6){if(a5===1){n.push(a6)
p=o}for(;;)switch(p){case 0:if(t==null)t=0
if(r==null)r=0
m=E.di.bB(v)
l=w.bB(m)
k=C.L(l,l.$ti.i("o.E"))
l=k.length
if(l===0){p=1
break}j=w.aeQ(0,u,q,s,t,r)
a0=(q-j-w.aeR(0,u,q,s,t,r))/l
a1=E.m.ga6(k)
a2=1,a3=1
case 3:if(!(l=k.length,a3<l)){p=5
break}if(a1===k[a3]){++a2
p=4
break}l=a3-a2
p=6
return a4.b=new C.pz(a1,j+l*a0,0,a2*a0,w.Fm(l,a2,q,s,t,r,u)),1
case 6:a1=k[a3]
a2=1
case 4:++a3
p=3
break
case 5:l-=a2
p=7
return a4.b=new C.pz(a1,j+l*a0,0,a2*a0,w.Fm(l,a2,q,s,t,r,u)),1
case 7:p=u?8:9
break
case 8:p=10
return a4.rs(w.aeO(m,q,s,t,r,a0))
case 10:case 9:case 1:return 0
case 2:return a4.c=n.at(-1),3}}}},
Fm(d,e,f,g,h,i,j){return g-(j?h+i:0)},
lc(d,e,f){return new C.fb(this.aNR(0,e,f),x.P)},
aNR(d,e,f){return function(){var w=d,v=e,u=f
var t=0,s=1,r=[],q
return function $async$lc(g,h,i){if(h===1){r.push(i)
t=s}for(;;)switch(t){case 0:q=0
case 2:if(!(q<u)){t=4
break}t=5
return g.b=(E.k.dq(v,q)&1)===1,1
case 5:case 3:++q
t=2
break
case 4:return 0
case 1:return g.c=r.at(-1),3}}}}}
B.XT.prototype={
k(d){return C.G(this).k(0)+": "+this.a},
$ibA:1}
B.XU.prototype={
G(){return"BarcodeTextAlign."+this.b}}
B.wf.prototype={
k(d){var w=this
return C.G(w).k(0)+' "'+w.e+'" '+C.j(w.a)+" "+C.j(w.b)+" "+C.j(w.c)+" "+C.j(w.d)+" "+w.f.k(0)},
gbc(d){return this.e}}
B.akZ.prototype={
aaI(d,e){var w,v,u='Unable to encode "',t=d.length,s=e-1
if(t===s)d+=this.aaJ(d)
else{if(t!==e)throw C.c(B.al0(u+d+'" to EAN 13 Barcode, it is not '+e+" digits"))
w=E.q.cB(d,s)
v=this.aaJ(E.q.ad(d,0,s))
if(w!==v)throw C.c(B.al0(u+d+'" to EAN 13 Barcode, checksum "'+w+'" should be "'+v+'"'))}return d},
aaJ(d){var w,v,u,t,s=d.length
for(w=new C.aY(d),v=x.V,w=new C.bm(w,w.gn(0),v.i("bm<ag.E>")),v=v.i("ag.E"),u=0;w.q();){t=w.d
if(t==null)t=v.a(t)
t-=48
u=E.k.aB(s,2)===0?u+t:u+t*3;--s}w=E.k.aB(u,10)
if(w===0)return"0"
else return C.h5(10-w+48)}}
B.al_.prototype={
gmv(d){return"EAN 13"},
bB(d){return new C.fb(this.aPF(d),x.P)},
aPF(d){var w=this
return function(){var v=d
var u=0,t=1,s=[],r,q,p,o,n,m,l
return function $async$bB(e,f,g){if(f===1){s.push(g)
u=t}for(;;)switch(u){case 0:v=w.aaI(v,13)
u=2
return e.rs(w.lc(0,5,3))
case 2:r=new C.aY(v)
q=A.b6A.h(0,r.ga6(r))
if(q==null){r=C.bh9(v)
throw C.c(B.al0('Unable to encode "'+C.a6c(r.ga6(r))+'" to EAN 13 Barcode'))}r=new C.aY(v),r=r.fZ(r,1),p=r.length,o=0,n=0
case 3:if(!(n<r.length)){u=5
break}m=r[n]
l=A.b6B.h(0,m)
if(l==null)throw C.c(B.al0('Unable to encode "'+C.a6c(m)+'" to EAN 13 Barcode'))
u=o===6?6:7
break
case 6:u=8
return e.rs(w.lc(0,10,5))
case 8:case 7:u=o<6?9:11
break
case 9:u=12
return e.rs(w.lc(0,l[E.k.dq(q,o)&1],7))
case 12:u=10
break
case 11:u=13
return e.rs(w.lc(0,l[2],7))
case 13:case 10:++o
case 4:r.length===p||(0,C.z)(r),++n
u=3
break
case 5:u=14
return e.rs(w.lc(0,5,3))
case 14:return 0
case 1:return e.c=s.at(-1),3}}}},
aeQ(d,e,f,g,h,i){if(!e)return 0
return h},
aeR(d,e,f,g,h,i){return 0},
Fm(d,e,f,g,h,i,j){var w,v
if(!j)return this.al4(d,e,f,g,h,i,!1)
w=g-h-i
if(d>=3)v=d>45&&d<49||d>91
else v=!0
if(v)return w+h/2+i
return w},
aeO(d,e,f,g,h,i){return new C.fb(this.aWj(d,e,f,g,h,i),x.Z)},
aWj(d,e,f,g,h,i){var w=this
return function(){var v=d,u=e,t=f,s=g,r=h,q=i
var p=0,o=1,n=[],m,l,k,j,a0,a1,a2,a3
return function $async$aeO(a4,a5,a6){if(a5===1){n.push(a6)
p=o}for(;;)switch(p){case 0:a1=w.aaI(v,13)
a2=q*7
a3=w.aeQ(0,!0,u,t,s,r)
w.aeR(0,!0,u,t,s,r)
m=t-s
p=2
return a4.b=new B.wf(a1[0],A.Ty,0,m,a3-q,s),1
case 2:l=a3+q*3
k=a1.length,j=q*5,a0=1
case 3:if(!(a0<k)){p=5
break}p=6
return a4.b=new B.wf(a1[a0],A.Tx,l,m,a2,s),1
case 6:l+=a2
if(a0===6)l+=j
case 4:++a0
p=3
break
case 5:return 0
case 1:return a4.c=n.at(-1),3}}}}}
B.a8h.prototype={
dQ(d,e,f){this.a=new D.eu(0,0,E.k.av(1/0,e.a,e.b),E.k.av(1/0,e.c,e.d))},
k9(d,e){return this.dQ(d,e,!1)},
h9(a0){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=this
d.lO(a0)
w=C.b([],x.B)
v=d.a
u=v.c
v=v.d
t=d.r
s=t.w
s.toString
u=d.d.aeM(d.b,!0,s,v,d.w,u)
v=new C.ei(u.a(),u.$ti.i("ei<1>"))
u=a0.b
r=x.a
while(v.q()){q=v.b
if(q instanceof C.pz){if(q.e){u.toString
p=d.a
o=p.a
n=q.a
m=p.b
p=p.d
l=q.b
k=q.d
j=u.e
new D.f6(C.b([o+n,m+p-l-k,q.c,k],r)).e9(u.d,j)
k=new C.aY(" re ")
j.cW(k.gn(0))
E.E.eO(j.a,j.b,k)
j.b=j.b+k.gn(0)}}else if(q instanceof B.wf)w.push(q)}u.NB(d.e)
u.aSJ()
i=t.goE(0).wu(a0)
for(v=w.length,t=t.b,h=0;h<w.length;w.length===v||(0,C.z)(w),++h){g=w[h]
r=g.e
f=i.NT(r)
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
default:e=null}u.NB(t)
u.aRS(i,n,r,e,p+o-g.b-f.f*s-n)}}}
B.XV.prototype={
K(d){var w,v,u=this,t=x.Y.a(d.c.h(0,C.c5(x.w)))
t.toString
w=u.Q
v=t.a.aQP(new D.jk(F.oL),new D.jk(F.vI),new D.jk(F.vJ),new D.jk(F.vK),new D.jk(F.oL),w*0.2,1).ba(null)
return new D.l6(u.z,w,new B.a8h(u.d,null,u.f,F.o_,!0,v,0))}}
B.aNh.prototype={
G(){return"WrapAlignment."+this.b}}
B.aNi.prototype={
G(){return"WrapCrossAlignment."+this.b}}
B.U9.prototype={}
B.a7F.prototype={
fs(d){this.a=d.a
this.b=d.b},
bx(d){var w=new B.a7F()
w.a=this.a
w.b=this.b
return w},
k(d){return C.G(this).k(0)+" first:"+this.a+" last:"+this.b}}
B.a7E.prototype={
gne(){return!0},
gt0(){return this.z.b<this.b.length},
a2Y(d){switch(0){case 0:return d.a.c}},
a2H(d){switch(0){case 0:return d.a.d}},
ay0(d,e){switch(0){case 0:return new D.dQ(d,e)}},
axy(d,e,f){var w=e-f
switch(0){case 0:return d?w:0}},
dQ(b4,b5,b6){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1=this,b2=b1.b,b3=b2.length
if(b3===0||b1.z.a>=b3){b1.a=new D.eu(0,0,E.k.av(0,b5.a,b5.b),E.k.av(0,b5.c,b5.d))
return}w=D.JA(b4)
switch(0){case 0:v=b5.b
u=new D.hB(0,v,0,1/0)
t=w===F.iw
break}s=C.b([],x.q)
r=C.x(x.l,x.S)
for(b3=b1.z,q=E.m.fZ(b2,b3.a),p=q.length,o=b1.f,n=b1.w,m=0,l=0,k=0,j=0,i=0,h=0;h<q.length;q.length===p||(0,C.z)(q),++h){g=q[h]
g.dQ(b4,u,!0)
f=b1.a2Y(g)
f.toString
e=b1.a2H(g)
e.toString
if(i>0&&k+o+f>v){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.U9(k,j,i))
k=0
j=0
i=0}k+=f
if(i>0)k+=o
j=Math.max(j,e);++i
r.j(0,g,s.length)}if(i>0){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.U9(k,j,i))}d=s.length
switch(0){case 0:q=b5.bm(new D.dQ(m,l))
a0=q.a
a1=q.b
b1.a=new D.eu(0,0,a0,a1)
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
for(q=E.m.fZ(b2,a2),f=q.length,h=0;h<q.length;q.length===f||(0,C.z)(q),++h){g=q[h]
if(r.h(0,g)!==a4)break;++a2
a8=b1.a2Y(g)
e=b1.a2H(g)
e.toString
a9=b1.axy(!0,j,e)
if(t){a8.toString
a6-=a8}e=b1.ay0(a6,a3+a9)
b0=g.a
g.a=new D.eu(e.a,e.b,b0.c,b0.d)
if(t)a6-=o
else{a8.toString
a6+=a8+o}}a3-=n
a3=a3
b3.b=a2}},
k9(d,e){return this.dQ(d,e,!1)},
h9(d){var w,v,u,t,s,r=this
r.lO(d)
w=d.b
w.fJ()
v=C.eq()
u=r.a
t=u.a
u=u.b
v.dT(t,u,0,1)
w.tX(0,v)
for(u=r.z,u=E.m.c2(r.b,u.a,u.b),t=u.length,s=0;s<u.length;u.length===t||(0,C.z)(u),++s)u[s].h9(d)
w.qv(0)},
tt(d,e){var w=this.z
w.a=e.a
w.b=e.b
w.a=e.b},
fJ(){return this.z}}
B.ahF.prototype={}
var z=a.updateTypes(["A<dm>(lB)","a8<c4>(+font,labels(c4,A<+code,name(l,l)>))"])
B.b68.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=x.p,o=C.b([],p)
for(w=J.aG(this.a.b),v=this.b;w.q();){u=w.gL(w)
t=D.p9(B.aj7(u.b),D.ld(q,q,q,q,q,q,v,q,q,F.cS,q,q,12,q,F.d5,q,!0,q,q,q,q),q,q)
s=u.a
r=s.length===13?E.q.ad(s,0,12):s
o.push(new D.IV(F.iX,F.L3,F.nM,F.y9,F.oS,new D.Cm(),C.b([t,new B.XV(r,new B.al_(!1),100,50),D.p9(s,A.bhD,q,q)],p)))}return C.b([new B.a7E(20,20,new B.a7F(),o)],p)},
$S:z+0};(function aliases(){var w=B.XS.prototype
w.al4=w.Fm})();(function installTearOffs(){var w=a._static_1
w(B,"bKp","bFr",1)})();(function inheritance(){var w=a.mixin,v=a.inheritMany,u=a.inherit
v(C.I,[B.lm,B.akx,B.N,B.aky,B.XT,B.U9])
u(B.XS,C.XR)
v(C.rl,[B.XU,B.aNh,B.aNi])
u(B.wf,C.ta)
u(B.akZ,B.XS)
u(B.al_,B.akZ)
u(B.a8h,D.dm)
u(B.XV,D.Ex)
u(B.a7F,D.Qn)
u(B.ahF,D.LT)
u(B.a7E,B.ahF)
u(B.b68,C.jP)
w(B.ahF,D.fk)})()
C.Ax(b.typeUniverse,JSON.parse('{"XT":{"bA":[]},"wf":{"ta":[]},"a8h":{"dm":[]},"XV":{"fk":[],"dm":[]},"a7E":{"fk":[],"dm":[]}}'))
var y={y:"ARABIC LIGATURE AIN WITH MEEM WITH ALEF MAKSURA",k:"ARABIC LIGATURE ALEF MAKSURA WITH SUPERSCRIPT ALEF",z:"ARABIC LIGATURE BISMILLAH AR-RAHMAN AR-RAHEEM",P:"ARABIC LIGATURE DAD WITH HAH WITH ALEF MAKSURA",h:"ARABIC LIGATURE GHAIN WITH MEEM WITH ALEF MAKSURA",Y:"ARABIC LIGATURE GHAIN WITH MEEM WITH MEEM",t:"ARABIC LIGATURE HAH WITH MEEM WITH ALEF MAKSURA",c:"ARABIC LIGATURE HEH WITH SUPERSCRIPT ALEF",s:"ARABIC LIGATURE JEEM WITH HAH WITH ALEF MAKSURA",_:"ARABIC LIGATURE JEEM WITH MEEM WITH ALEF MAKSURA",B:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA ABOVE",E:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA BELOW",N:"ARABIC LIGATURE LAM WITH ALEF WITH MADDA ABOVE",C:"ARABIC LIGATURE LAM WITH HAH WITH ALEF MAKSURA",d:"ARABIC LIGATURE NOON WITH HAH WITH ALEF MAKSURA",w:"ARABIC LIGATURE NOON WITH JEEM WITH ALEF MAKSURA",J:"ARABIC LIGATURE NOON WITH MEEM WITH ALEF MAKSURA",m:"ARABIC LIGATURE QALA USED AS KORANIC STOP SIGN",G:"ARABIC LIGATURE REH WITH SUPERSCRIPT ALEF",K:"ARABIC LIGATURE SALLA USED AS KORANIC STOP SIGN",l:"ARABIC LIGATURE SALLALLAHOU ALAYHE WASALLAM",i:"ARABIC LIGATURE SEEN WITH JEEM WITH ALEF MAKSURA",v:"ARABIC LIGATURE SEEN WITH KHAH WITH ALEF MAKSURA",F:"ARABIC LIGATURE SHADDA WITH DAMMA ISOLATED FORM",r:"ARABIC LIGATURE SHADDA WITH DAMMA MEDIAL FORM",H:"ARABIC LIGATURE SHADDA WITH DAMMATAN ISOLATED FORM",n:"ARABIC LIGATURE SHADDA WITH FATHA ISOLATED FORM",e:"ARABIC LIGATURE SHADDA WITH FATHA MEDIAL FORM",Q:"ARABIC LIGATURE SHADDA WITH KASRA ISOLATED FORM",T:"ARABIC LIGATURE SHADDA WITH KASRA MEDIAL FORM",x:"ARABIC LIGATURE SHADDA WITH KASRATAN ISOLATED FORM",p:"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF",b:"ARABIC LIGATURE SHEEN WITH MEEM WITH KHAH",f:"ARABIC LIGATURE SHEEN WITH MEEM WITH MEEM",g:"ARABIC LIGATURE TEH WITH JEEM WITH ALEF MAKSURA",L:"ARABIC LIGATURE TEH WITH KHAH WITH ALEF MAKSURA",u:"ARABIC LIGATURE TEH WITH MEEM WITH ALEF MAKSURA",I:"ARABIC LIGATURE THAL WITH SUPERSCRIPT ALEF",M:"ARABIC LIGATURE UIGHUR KIRGHIZ YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",A:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH AE",j:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF",R:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",O:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH E",V:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HAH",U:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HEH",q:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH JEEM",S:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH KHAH",o:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH MEEM",D:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH NOON",W:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH OE",a:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH REH",X:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH U",aK:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH WAW",cN:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YEH",aQ:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YU",Z:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ZAIN"}
var x=(function rtii(){var w=C.a7
return{V:w("aY"),o:w("c7<l,D>"),B:w("y<wf>"),s:w("y<l>"),p:w("y<dm>"),L:w("y<lm>"),q:w("y<U9>"),t:w("y<n>"),a:w("y<an>"),h:w("A<l>"),I:w("+font,labels(c4,A<+code,name(l,l)>)"),w:w("vc"),D:w("c4"),l:w("dm"),Z:w("fb<ta>"),e:w("fb<l>"),P:w("fb<D>"),S:w("n"),Y:w("vc?"),H:w("~")}})();(function constants(){var w=a.makeConstList
A.Tx=new B.XU(1,"center")
A.Ty=new B.XU(2,"right")
A.Lg=new C.c7(E.ca,[],x.o)
A.V7=new B.aky()
A.b3N=w(["\ufdfd","","",""],x.s)
A.a4r=new B.N(y.z,"\u0628\u0633\u0645 \u0627\u0644\u0644\u0647 \u0627\u0644\u0631\u062d\u0645\u0646 \u0627\u0644\u0631\u062d\u064a\u0645",A.b3N)
A.b3K=w(["\ufdfb","","",""],x.s)
A.a5s=new B.N("ARABIC LIGATURE JALLAJALALOUHOU","\u062c\u0644 \u062c\u0644\u0627\u0644\u0647",A.b3K)
A.b1E=w(["\ufdfa","","",""],x.s)
A.a3K=new B.N(y.l,"\u0635\u0644\u0649 \u0627\u0644\u0644\u0647 \u0639\u0644\u064a\u0647 \u0648\u0633\u0644\u0645",A.b1E)
A.aTw=w(["\ufdf2","","",""],x.s)
A.a3I=new B.N("ARABIC LIGATURE ALLAH","\u0627\u0644\u0644\u0647",A.aTw)
A.akf=w(["\ufdf3","","",""],x.s)
A.a3U=new B.N("ARABIC LIGATURE AKBAR","\u0623\u0643\u0628\u0631",A.akf)
A.aIy=w(["\ufdf7","","",""],x.s)
A.a7c=new B.N("ARABIC LIGATURE ALAYHE","\u0639\u0644\u064a\u0647",A.aIy)
A.b0q=w(["\ufdf4","","",""],x.s)
A.a5R=new B.N("ARABIC LIGATURE MOHAMMAD","\u0645\u062d\u0645\u062f",A.b0q)
A.aXQ=w(["\ufdf6","","",""],x.s)
A.a5u=new B.N("ARABIC LIGATURE RASOUL","\u0631\u0633\u0648\u0644",A.aXQ)
A.a7B=w(["\ufdf5","","",""],x.s)
A.a4e=new B.N("ARABIC LIGATURE SALAM","\u0635\u0644\u0639\u0645",A.a7B)
A.aFj=w(["\ufdf9","","",""],x.s)
A.a5X=new B.N("ARABIC LIGATURE SALLA","\u0635\u0644\u0649",A.aFj)
A.aVB=w(["\ufdf8","","",""],x.s)
A.a3i=new B.N("ARABIC LIGATURE WASALLAM","\u0648\u0633\u0644\u0645",A.aVB)
A.b3G=w(["\ufdfc","","",""],x.s)
A.a3u=new B.N("RIAL SIGN","\u0631[\u06cc\u064a]\u0627\u0644",A.b3G)
A.aS5=w(["\ufcf7","","","\ufd13"],x.s)
A.a4j=new B.N("ARABIC LIGATURE AIN WITH ALEF MAKSURA","\u0639\u0649",A.aS5)
A.aWJ=w(["\ufc29","\ufcba","",""],x.s)
A.a30=new B.N("ARABIC LIGATURE AIN WITH JEEM","\u0639\u062c",A.aWJ)
A.aWy=w(["","\ufdc4","","\ufd75"],x.s)
A.a6u=new B.N("ARABIC LIGATURE AIN WITH JEEM WITH MEEM","\u0639\u062c\u0645",A.aWy)
A.aSD=w(["\ufc2a","\ufcbb","",""],x.s)
A.a5i=new B.N("ARABIC LIGATURE AIN WITH MEEM","\u0639\u0645",A.aSD)
A.b2h=w(["","","","\ufd78"],x.s)
A.a57=new B.N(y.y,"\u0639\u0645\u0649",A.b2h)
A.aTI=w(["","\ufd77","","\ufd76"],x.s)
A.a5A=new B.N("ARABIC LIGATURE AIN WITH MEEM WITH MEEM","\u0639\u0645\u0645",A.aTI)
A.aV5=w(["","","","\ufdb6"],x.s)
A.a3d=new B.N("ARABIC LIGATURE AIN WITH MEEM WITH YEH","\u0639\u0645\u064a",A.aV5)
A.aY6=w(["\ufcf8","","","\ufd14"],x.s)
A.a37=new B.N("ARABIC LIGATURE AIN WITH YEH","\u0639\u064a",A.aY6)
A.awL=w(["\ufc5d","","","\ufc90"],x.s)
A.a3W=new B.N(y.k,"\u0649\u0670",A.awL)
A.aYu=w(["\ufd3d","","","\ufd3c"],x.s)
A.a5S=new B.N("ARABIC LIGATURE ALEF WITH FATHATAN","\u0627\u064b",A.aYu)
A.b2q=w(["\ufc09","","","\ufc6e"],x.s)
A.a71=new B.N("ARABIC LIGATURE BEH WITH ALEF MAKSURA","\u0628\u0649",A.b2q)
A.awQ=w(["\ufc06","\ufc9d","",""],x.s)
A.a4u=new B.N("ARABIC LIGATURE BEH WITH HAH","\u0628\u062d",A.awQ)
A.b_E=w(["","","","\ufdc2"],x.s)
A.a5G=new B.N("ARABIC LIGATURE BEH WITH HAH WITH YEH","\u0628\u062d\u064a",A.b_E)
A.aZ6=w(["","\ufca0","\ufce2",""],x.s)
A.a4a=new B.N("ARABIC LIGATURE BEH WITH HEH","\u0628\u0647",A.aZ6)
A.aZp=w(["\ufc05","\ufc9c","",""],x.s)
A.a4f=new B.N("ARABIC LIGATURE BEH WITH JEEM","\u0628\u062c",A.aZp)
A.awE=w(["\ufc07","\ufc9e","",""],x.s)
A.a3x=new B.N("ARABIC LIGATURE BEH WITH KHAH","\u0628\u062e",A.awE)
A.aRM=w(["","","","\ufd9e"],x.s)
A.a5y=new B.N("ARABIC LIGATURE BEH WITH KHAH WITH YEH","\u0628\u062e\u064a",A.aRM)
A.aUW=w(["\ufc08","\ufc9f","\ufce1","\ufc6c"],x.s)
A.a32=new B.N("ARABIC LIGATURE BEH WITH MEEM","\u0628\u0645",A.aUW)
A.aXE=w(["","","","\ufc6d"],x.s)
A.a7u=new B.N("ARABIC LIGATURE BEH WITH NOON","\u0628\u0646",A.aXE)
A.b41=w(["","","","\ufc6a"],x.s)
A.a5l=new B.N("ARABIC LIGATURE BEH WITH REH","\u0628\u0631",A.b41)
A.aTZ=w(["\ufc0a","","","\ufc6f"],x.s)
A.a5p=new B.N("ARABIC LIGATURE BEH WITH YEH","\u0628\u064a",A.aTZ)
A.aVM=w(["","","","\ufc6b"],x.s)
A.a6R=new B.N("ARABIC LIGATURE BEH WITH ZAIN","\u0628\u0632",A.aVM)
A.b2l=w(["\ufd07","","","\ufd23"],x.s)
A.a4W=new B.N("ARABIC LIGATURE DAD WITH ALEF MAKSURA","\u0636\u0649",A.b2l)
A.b_T=w(["\ufc23","\ufcb5","",""],x.s)
A.a3N=new B.N("ARABIC LIGATURE DAD WITH HAH","\u0636\u062d",A.b_T)
A.b3D=w(["","","","\ufd6e"],x.s)
A.a6j=new B.N(y.P,"\u0636\u062d\u0649",A.b3D)
A.aF4=w(["","","","\ufdab"],x.s)
A.a6L=new B.N("ARABIC LIGATURE DAD WITH HAH WITH YEH","\u0636\u062d\u064a",A.aF4)
A.aWt=w(["\ufc22","\ufcb4","",""],x.s)
A.a4_=new B.N("ARABIC LIGATURE DAD WITH JEEM","\u0636\u062c",A.aWt)
A.a7E=w(["\ufc24","\ufcb6","",""],x.s)
A.a69=new B.N("ARABIC LIGATURE DAD WITH KHAH","\u0636\u062e",A.a7E)
A.aT1=w(["","\ufd70","","\ufd6f"],x.s)
A.a3j=new B.N("ARABIC LIGATURE DAD WITH KHAH WITH MEEM","\u0636\u062e\u0645",A.aT1)
A.aUq=w(["\ufc25","\ufcb7","",""],x.s)
A.a3l=new B.N("ARABIC LIGATURE DAD WITH MEEM","\u0636\u0645",A.aUq)
A.aNs=w(["\ufd10","","","\ufd2c"],x.s)
A.a6Q=new B.N("ARABIC LIGATURE DAD WITH REH","\u0636\u0631",A.aNs)
A.aTn=w(["\ufd08","","","\ufd24"],x.s)
A.a7a=new B.N("ARABIC LIGATURE DAD WITH YEH","\u0636\u064a",A.aTn)
A.aUl=w(["\ufc31","","","\ufc7c"],x.s)
A.a4K=new B.N("ARABIC LIGATURE FEH WITH ALEF MAKSURA","\u0641\u0649",A.aUl)
A.b3_=w(["\ufc2e","\ufcbf","",""],x.s)
A.a6y=new B.N("ARABIC LIGATURE FEH WITH HAH","\u0641\u062d",A.b3_)
A.aHb=w(["\ufc2d","\ufcbe","",""],x.s)
A.a5_=new B.N("ARABIC LIGATURE FEH WITH JEEM","\u0641\u062c",A.aHb)
A.aY4=w(["\ufc2f","\ufcc0","",""],x.s)
A.a56=new B.N("ARABIC LIGATURE FEH WITH KHAH","\u0641\u062e",A.aY4)
A.b1M=w(["","\ufd7d","","\ufd7c"],x.s)
A.a6r=new B.N("ARABIC LIGATURE FEH WITH KHAH WITH MEEM","\u0641\u062e\u0645",A.b1M)
A.aWo=w(["\ufc30","\ufcc1","",""],x.s)
A.a5q=new B.N("ARABIC LIGATURE FEH WITH MEEM","\u0641\u0645",A.aWo)
A.aSk=w(["","","","\ufdc1"],x.s)
A.a4v=new B.N("ARABIC LIGATURE FEH WITH MEEM WITH YEH","\u0641\u0645\u064a",A.aSk)
A.b0j=w(["\ufc32","","","\ufc7d"],x.s)
A.a72=new B.N("ARABIC LIGATURE FEH WITH YEH","\u0641\u064a",A.b0j)
A.ara=w(["\ufcf9","","","\ufd15"],x.s)
A.a5W=new B.N("ARABIC LIGATURE GHAIN WITH ALEF MAKSURA","\u063a\u0649",A.ara)
A.aSh=w(["\ufc2b","\ufcbc","",""],x.s)
A.a6m=new B.N("ARABIC LIGATURE GHAIN WITH JEEM","\u063a\u062c",A.aSh)
A.aSZ=w(["\ufc2c","\ufcbd","",""],x.s)
A.a6G=new B.N("ARABIC LIGATURE GHAIN WITH MEEM","\u063a\u0645",A.aSZ)
A.aUT=w(["","","","\ufd7b"],x.s)
A.a44=new B.N(y.h,"\u063a\u0645\u0649",A.aUT)
A.aXg=w(["","","","\ufd79"],x.s)
A.a5o=new B.N(y.Y,"\u063a\u0645\u0645",A.aXg)
A.aCC=w(["","","","\ufd7a"],x.s)
A.a7i=new B.N("ARABIC LIGATURE GHAIN WITH MEEM WITH YEH","\u063a\u0645\u064a",A.aCC)
A.aTY=w(["\ufcfa","","","\ufd16"],x.s)
A.a58=new B.N("ARABIC LIGATURE GHAIN WITH YEH","\u063a\u064a",A.aTY)
A.aT3=w(["\ufcff","","","\ufd1b"],x.s)
A.a6a=new B.N("ARABIC LIGATURE HAH WITH ALEF MAKSURA","\u062d\u0649",A.aT3)
A.aX_=w(["\ufc17","\ufca9","",""],x.s)
A.a5h=new B.N("ARABIC LIGATURE HAH WITH JEEM","\u062d\u062c",A.aX_)
A.aUG=w(["","","","\ufdbf"],x.s)
A.a55=new B.N("ARABIC LIGATURE HAH WITH JEEM WITH YEH","\u062d\u062c\u064a",A.aUG)
A.aVz=w(["\ufc18","\ufcaa","",""],x.s)
A.a4J=new B.N("ARABIC LIGATURE HAH WITH MEEM","\u062d\u0645",A.aVz)
A.b0x=w(["","","","\ufd5b"],x.s)
A.a4n=new B.N(y.t,"\u062d\u0645\u0649",A.b0x)
A.aW3=w(["","","","\ufd5a"],x.s)
A.a7k=new B.N("ARABIC LIGATURE HAH WITH MEEM WITH YEH","\u062d\u0645\u064a",A.aW3)
A.aWP=w(["\ufd00","","","\ufd1c"],x.s)
A.a6w=new B.N("ARABIC LIGATURE HAH WITH YEH","\u062d\u064a",A.aWP)
A.aTr=w(["\ufc53","","",""],x.s)
A.a6d=new B.N("ARABIC LIGATURE HEH WITH ALEF MAKSURA","\u0647\u0649",A.aTr)
A.aSs=w(["\ufc51","\ufcd7","",""],x.s)
A.a6U=new B.N("ARABIC LIGATURE HEH WITH JEEM","\u0647\u062c",A.aSs)
A.aHd=w(["\ufc52","\ufcd8","",""],x.s)
A.a3J=new B.N("ARABIC LIGATURE HEH WITH MEEM","\u0647\u0645",A.aHd)
A.aWu=w(["","\ufd93","",""],x.s)
A.a6O=new B.N("ARABIC LIGATURE HEH WITH MEEM WITH JEEM","\u0647\u0645\u062c",A.aWu)
A.aZe=w(["","\ufd94","",""],x.s)
A.a4x=new B.N("ARABIC LIGATURE HEH WITH MEEM WITH MEEM","\u0647\u0645\u0645",A.aZe)
A.aWc=w(["","\ufcd9","",""],x.s)
A.a5Z=new B.N(y.c,"\u0647\u0670",A.aWc)
A.ajZ=w(["\ufc54","","",""],x.s)
A.a68=new B.N("ARABIC LIGATURE HEH WITH YEH","\u0647\u064a",A.ajZ)
A.b3b=w(["\ufd01","","","\ufd1d"],x.s)
A.a3G=new B.N("ARABIC LIGATURE JEEM WITH ALEF MAKSURA","\u062c\u0649",A.b3b)
A.b3u=w(["\ufc15","\ufca7","",""],x.s)
A.a3C=new B.N("ARABIC LIGATURE JEEM WITH HAH","\u062c\u062d",A.b3u)
A.b3a=w(["","","","\ufda6"],x.s)
A.a6t=new B.N(y.s,"\u062c\u062d\u0649",A.b3a)
A.aRF=w(["","","","\ufdbe"],x.s)
A.a48=new B.N("ARABIC LIGATURE JEEM WITH HAH WITH YEH","\u062c\u062d\u064a",A.aRF)
A.aH8=w(["\ufc16","\ufca8","",""],x.s)
A.a2Y=new B.N("ARABIC LIGATURE JEEM WITH MEEM","\u062c\u0645",A.aH8)
A.b_R=w(["","","","\ufda7"],x.s)
A.a3B=new B.N(y._,"\u062c\u0645\u0649",A.b_R)
A.aVE=w(["","\ufd59","","\ufd58"],x.s)
A.a33=new B.N("ARABIC LIGATURE JEEM WITH MEEM WITH HAH","\u062c\u0645\u062d",A.aVE)
A.b43=w(["","","","\ufda5"],x.s)
A.a3k=new B.N("ARABIC LIGATURE JEEM WITH MEEM WITH YEH","\u062c\u0645\u064a",A.b43)
A.b2K=w(["\ufd02","","","\ufd1e"],x.s)
A.a51=new B.N("ARABIC LIGATURE JEEM WITH YEH","\u062c\u064a",A.b2K)
A.b04=w(["\ufc37","","","\ufc80"],x.s)
A.a4L=new B.N("ARABIC LIGATURE KAF WITH ALEF","\u0643\u0627",A.b04)
A.aUN=w(["\ufc3d","","","\ufc83"],x.s)
A.a31=new B.N("ARABIC LIGATURE KAF WITH ALEF MAKSURA","\u0643\u0649",A.aUN)
A.aU2=w(["\ufc39","\ufcc5","",""],x.s)
A.a4q=new B.N("ARABIC LIGATURE KAF WITH HAH","\u0643\u062d",A.aU2)
A.aXA=w(["\ufc38","\ufcc4","",""],x.s)
A.a5a=new B.N("ARABIC LIGATURE KAF WITH JEEM","\u0643\u062c",A.aXA)
A.aRU=w(["\ufc3a","\ufcc6","",""],x.s)
A.a4B=new B.N("ARABIC LIGATURE KAF WITH KHAH","\u0643\u062e",A.aRU)
A.aS4=w(["\ufc3b","\ufcc7","\ufceb","\ufc81"],x.s)
A.a4k=new B.N("ARABIC LIGATURE KAF WITH LAM","\u0643\u0644",A.aS4)
A.b2B=w(["\ufc3c","\ufcc8","\ufcec","\ufc82"],x.s)
A.a74=new B.N("ARABIC LIGATURE KAF WITH MEEM","\u0643\u0645",A.b2B)
A.b0n=w(["","\ufdc3","","\ufdbb"],x.s)
A.a6n=new B.N("ARABIC LIGATURE KAF WITH MEEM WITH MEEM","\u0643\u0645\u0645",A.b0n)
A.aSY=w(["","","","\ufdb7"],x.s)
A.a39=new B.N("ARABIC LIGATURE KAF WITH MEEM WITH YEH","\u0643\u0645\u064a",A.aSY)
A.b28=w(["\ufc3e","","","\ufc84"],x.s)
A.a64=new B.N("ARABIC LIGATURE KAF WITH YEH","\u0643\u064a",A.b28)
A.aFa=w(["\ufd03","","","\ufd1f"],x.s)
A.a6Z=new B.N("ARABIC LIGATURE KHAH WITH ALEF MAKSURA","\u062e\u0649",A.aFa)
A.aUB=w(["\ufc1a","","",""],x.s)
A.a3o=new B.N("ARABIC LIGATURE KHAH WITH HAH","\u062e\u062d",A.aUB)
A.b_I=w(["\ufc19","\ufcab","",""],x.s)
A.a6v=new B.N("ARABIC LIGATURE KHAH WITH JEEM","\u062e\u062c",A.b_I)
A.b_f=w(["\ufc1b","\ufcac","",""],x.s)
A.a43=new B.N("ARABIC LIGATURE KHAH WITH MEEM","\u062e\u0645",A.b_f)
A.b1_=w(["\ufd04","","","\ufd20"],x.s)
A.a6P=new B.N("ARABIC LIGATURE KHAH WITH YEH","\u062e\u064a",A.b1_)
A.aUJ=w(["\ufefb","","","\ufefc"],x.s)
A.a6D=new B.N("ARABIC LIGATURE LAM WITH ALEF","\u0644\u0627",A.aUJ)
A.aYG=w(["\ufc43","","","\ufc86"],x.s)
A.a3f=new B.N("ARABIC LIGATURE LAM WITH ALEF MAKSURA","\u0644\u0649",A.aYG)
A.aSH=w(["\ufef7","","","\ufef8"],x.s)
A.a5L=new B.N(y.B,"\u0644\u0623",A.aSH)
A.a7A=w(["\ufef9","","","\ufefa"],x.s)
A.a4g=new B.N(y.E,"\u0644\u0625",A.a7A)
A.b37=w(["\ufef5","","","\ufef6"],x.s)
A.a5Y=new B.N(y.N,"\u0644\u0622",A.b37)
A.aYn=w(["\ufc40","\ufcca","",""],x.s)
A.a70=new B.N("ARABIC LIGATURE LAM WITH HAH","\u0644\u062d",A.aYn)
A.aUa=w(["","","","\ufd82"],x.s)
A.a3t=new B.N(y.C,"\u0644\u062d\u0649",A.aUa)
A.aqJ=w(["","\ufdb5","","\ufd80"],x.s)
A.a3X=new B.N("ARABIC LIGATURE LAM WITH HAH WITH MEEM","\u0644\u062d\u0645",A.aqJ)
A.aSo=w(["","","","\ufd81"],x.s)
A.a5f=new B.N("ARABIC LIGATURE LAM WITH HAH WITH YEH","\u0644\u062d\u064a",A.aSo)
A.aUZ=w(["","\ufccd","",""],x.s)
A.a3Q=new B.N("ARABIC LIGATURE LAM WITH HEH","\u0644\u0647",A.aUZ)
A.aXi=w(["\ufc3f","\ufcc9","",""],x.s)
A.a3O=new B.N("ARABIC LIGATURE LAM WITH JEEM","\u0644\u062c",A.aXi)
A.aXk=w(["","\ufd83","","\ufd84"],x.s)
A.a5x=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH JEEM","\u0644\u062c\u062c",A.aXk)
A.b2x=w(["","\ufdba","","\ufdbc"],x.s)
A.a6i=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH MEEM","\u0644\u062c\u0645",A.b2x)
A.aUP=w(["","","","\ufdac"],x.s)
A.a3s=new B.N("ARABIC LIGATURE LAM WITH JEEM WITH YEH","\u0644\u062c\u064a",A.aUP)
A.akd=w(["\ufc41","\ufccb","",""],x.s)
A.a4z=new B.N("ARABIC LIGATURE LAM WITH KHAH","\u0644\u062e",A.akd)
A.aUt=w(["","\ufd86","","\ufd85"],x.s)
A.a3M=new B.N("ARABIC LIGATURE LAM WITH KHAH WITH MEEM","\u0644\u062e\u0645",A.aUt)
A.aSF=w(["\ufc42","\ufccc","\ufced","\ufc85"],x.s)
A.a5m=new B.N("ARABIC LIGATURE LAM WITH MEEM","\u0644\u0645",A.aSF)
A.b2r=w(["","\ufd88","","\ufd87"],x.s)
A.a4s=new B.N("ARABIC LIGATURE LAM WITH MEEM WITH HAH","\u0644\u0645\u062d",A.b2r)
A.aTk=w(["","","","\ufdad"],x.s)
A.a42=new B.N("ARABIC LIGATURE LAM WITH MEEM WITH YEH","\u0644\u0645\u064a",A.aTk)
A.b1Z=w(["\ufc44","","","\ufc87"],x.s)
A.a41=new B.N("ARABIC LIGATURE LAM WITH YEH","\u0644\u064a",A.b1Z)
A.b1X=w(["","","","\ufc88"],x.s)
A.a5I=new B.N("ARABIC LIGATURE MEEM WITH ALEF","\u0645\u0627",A.b1X)
A.b1W=w(["\ufc49","","",""],x.s)
A.a4h=new B.N("ARABIC LIGATURE MEEM WITH ALEF MAKSURA","\u0645\u0649",A.b1W)
A.b3X=w(["\ufc46","\ufccf","",""],x.s)
A.a6W=new B.N("ARABIC LIGATURE MEEM WITH HAH","\u0645\u062d",A.b3X)
A.b1y=w(["","\ufd89","",""],x.s)
A.a4Z=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH JEEM","\u0645\u062d\u062c",A.b1y)
A.aYM=w(["","\ufd8a","",""],x.s)
A.a61=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH MEEM","\u0645\u062d\u0645",A.aYM)
A.b1G=w(["","","","\ufd8b"],x.s)
A.a4m=new B.N("ARABIC LIGATURE MEEM WITH HAH WITH YEH","\u0645\u062d\u064a",A.b1G)
A.aH7=w(["\ufc45","\ufcce","",""],x.s)
A.a76=new B.N("ARABIC LIGATURE MEEM WITH JEEM","\u0645\u062c",A.aH7)
A.b27=w(["","\ufd8c","",""],x.s)
A.a7m=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH HAH","\u0645\u062c\u062d",A.b27)
A.aTx=w(["","\ufd92","",""],x.s)
A.a7s=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH KHAH","\u0645\u062c\u062e",A.aTx)
A.aRG=w(["","\ufd8d","",""],x.s)
A.a5t=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH MEEM","\u0645\u062c\u0645",A.aRG)
A.aUo=w(["","","","\ufdc0"],x.s)
A.a6f=new B.N("ARABIC LIGATURE MEEM WITH JEEM WITH YEH","\u0645\u062c\u064a",A.aUo)
A.b34=w(["\ufc47","\ufcd0","",""],x.s)
A.a3E=new B.N("ARABIC LIGATURE MEEM WITH KHAH","\u0645\u062e",A.b34)
A.b00=w(["","\ufd8e","",""],x.s)
A.a3y=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH JEEM","\u0645\u062e\u062c",A.b00)
A.aNh=w(["","\ufd8f","",""],x.s)
A.a4d=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH MEEM","\u0645\u062e\u0645",A.aNh)
A.aUR=w(["","","","\ufdb9"],x.s)
A.a3z=new B.N("ARABIC LIGATURE MEEM WITH KHAH WITH YEH","\u0645\u062e\u064a",A.aUR)
A.aF5=w(["\ufc48","\ufcd1","","\ufc89"],x.s)
A.a6s=new B.N("ARABIC LIGATURE MEEM WITH MEEM","\u0645\u0645",A.aF5)
A.aY2=w(["","","","\ufdb1"],x.s)
A.a6_=new B.N("ARABIC LIGATURE MEEM WITH MEEM WITH YEH","\u0645\u0645\u064a",A.aY2)
A.b1p=w(["\ufc4a","","",""],x.s)
A.a5H=new B.N("ARABIC LIGATURE MEEM WITH YEH","\u0645\u064a",A.b1p)
A.b_x=w(["\ufc4f","","","\ufc8e"],x.s)
A.a3g=new B.N("ARABIC LIGATURE NOON WITH ALEF MAKSURA","\u0646\u0649",A.b_x)
A.aVL=w(["\ufc4c","\ufcd3","",""],x.s)
A.a6B=new B.N("ARABIC LIGATURE NOON WITH HAH","\u0646\u062d",A.aVL)
A.b24=w(["","","","\ufd96"],x.s)
A.a3m=new B.N(y.d,"\u0646\u062d\u0649",A.b24)
A.aqR=w(["","\ufd95","",""],x.s)
A.a7t=new B.N("ARABIC LIGATURE NOON WITH HAH WITH MEEM","\u0646\u062d\u0645",A.aqR)
A.aUS=w(["","","","\ufdb3"],x.s)
A.a6C=new B.N("ARABIC LIGATURE NOON WITH HAH WITH YEH","\u0646\u062d\u064a",A.aUS)
A.aZf=w(["","\ufcd6","\ufcef",""],x.s)
A.a5V=new B.N("ARABIC LIGATURE NOON WITH HEH","\u0646\u0647",A.aZf)
A.aWB=w(["\ufc4b","\ufcd2","",""],x.s)
A.a3b=new B.N("ARABIC LIGATURE NOON WITH JEEM","\u0646\u062c",A.aWB)
A.b_n=w(["","","","\ufd99"],x.s)
A.a62=new B.N(y.w,"\u0646\u062c\u0649",A.b_n)
A.aWw=w(["","\ufdb8","","\ufdbd"],x.s)
A.a4D=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH HAH","\u0646\u062c\u062d",A.aWw)
A.b3z=w(["","\ufd98","","\ufd97"],x.s)
A.a6z=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH MEEM","\u0646\u062c\u0645",A.b3z)
A.aYw=w(["","","","\ufdc7"],x.s)
A.a4o=new B.N("ARABIC LIGATURE NOON WITH JEEM WITH YEH","\u0646\u062c\u064a",A.aYw)
A.b1l=w(["\ufc4d","\ufcd4","",""],x.s)
A.a75=new B.N("ARABIC LIGATURE NOON WITH KHAH","\u0646\u062e",A.b1l)
A.b0t=w(["\ufc4e","\ufcd5","\ufcee","\ufc8c"],x.s)
A.a5r=new B.N("ARABIC LIGATURE NOON WITH MEEM","\u0646\u0645",A.b0t)
A.b2G=w(["","","","\ufd9b"],x.s)
A.a73=new B.N(y.J,"\u0646\u0645\u0649",A.b2G)
A.b3U=w(["","","","\ufd9a"],x.s)
A.a4X=new B.N("ARABIC LIGATURE NOON WITH MEEM WITH YEH","\u0646\u0645\u064a",A.b3U)
A.aX9=w(["","","","\ufc8d"],x.s)
A.a7b=new B.N("ARABIC LIGATURE NOON WITH NOON","\u0646\u0646",A.aX9)
A.aXl=w(["","","","\ufc8a"],x.s)
A.a4C=new B.N("ARABIC LIGATURE NOON WITH REH","\u0646\u0631",A.aXl)
A.aqL=w(["\ufc50","","","\ufc8f"],x.s)
A.a5j=new B.N("ARABIC LIGATURE NOON WITH YEH","\u0646\u064a",A.aqL)
A.b2A=w(["","","","\ufc8b"],x.s)
A.a5M=new B.N("ARABIC LIGATURE NOON WITH ZAIN","\u0646\u0632",A.b2A)
A.aZh=w(["\ufc35","","","\ufc7e"],x.s)
A.a3p=new B.N("ARABIC LIGATURE QAF WITH ALEF MAKSURA","\u0642\u0649",A.aZh)
A.aUg=w(["\ufc33","\ufcc2","",""],x.s)
A.a78=new B.N("ARABIC LIGATURE QAF WITH HAH","\u0642\u062d",A.aUg)
A.aVp=w(["\ufc34","\ufcc3","",""],x.s)
A.a5U=new B.N("ARABIC LIGATURE QAF WITH MEEM","\u0642\u0645",A.aVp)
A.b_m=w(["","\ufdb4","","\ufd7e"],x.s)
A.a5O=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH HAH","\u0642\u0645\u062d",A.b_m)
A.b44=w(["","","","\ufd7f"],x.s)
A.a4Y=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH MEEM","\u0642\u0645\u0645",A.b44)
A.b2c=w(["","","","\ufdb2"],x.s)
A.a3v=new B.N("ARABIC LIGATURE QAF WITH MEEM WITH YEH","\u0642\u0645\u064a",A.b2c)
A.aVg=w(["\ufc36","","","\ufc7f"],x.s)
A.a7_=new B.N("ARABIC LIGATURE QAF WITH YEH","\u0642\u064a",A.aVg)
A.b_X=w(["\ufdf1","","",""],x.s)
A.a5g=new B.N(y.m,"\u0642\u0644\u06d2",A.b_X)
A.aSJ=w(["\ufc5c","","",""],x.s)
A.a5N=new B.N(y.G,"\u0631\u0670",A.aSJ)
A.aVJ=w(["\ufd05","","","\ufd21"],x.s)
A.a50=new B.N("ARABIC LIGATURE SAD WITH ALEF MAKSURA","\u0635\u0649",A.aVJ)
A.aAv=w(["\ufc20","\ufcb1","",""],x.s)
A.a36=new B.N("ARABIC LIGATURE SAD WITH HAH","\u0635\u062d",A.aAv)
A.aOD=w(["","\ufd65","","\ufd64"],x.s)
A.a3F=new B.N("ARABIC LIGATURE SAD WITH HAH WITH HAH","\u0635\u062d\u062d",A.aOD)
A.aB5=w(["","","","\ufda9"],x.s)
A.a4F=new B.N("ARABIC LIGATURE SAD WITH HAH WITH YEH","\u0635\u062d\u064a",A.aB5)
A.aZd=w(["","\ufcb2","",""],x.s)
A.a4P=new B.N("ARABIC LIGATURE SAD WITH KHAH","\u0635\u062e",A.aZd)
A.b09=w(["\ufc21","\ufcb3","",""],x.s)
A.a7h=new B.N("ARABIC LIGATURE SAD WITH MEEM","\u0635\u0645",A.b09)
A.b0P=w(["","\ufdc5","","\ufd66"],x.s)
A.a5F=new B.N("ARABIC LIGATURE SAD WITH MEEM WITH MEEM","\u0635\u0645\u0645",A.b0P)
A.aes=w(["\ufd0f","","","\ufd2b"],x.s)
A.a77=new B.N("ARABIC LIGATURE SAD WITH REH","\u0635\u0631",A.aes)
A.aF8=w(["\ufd06","","","\ufd22"],x.s)
A.a5J=new B.N("ARABIC LIGATURE SAD WITH YEH","\u0635\u064a",A.aF8)
A.aqP=w(["\ufdf0","","",""],x.s)
A.a3H=new B.N(y.K,"\u0635\u0644\u06d2",A.aqP)
A.b3A=w(["\ufcfb","","","\ufd17"],x.s)
A.a5D=new B.N("ARABIC LIGATURE SEEN WITH ALEF MAKSURA","\u0633\u0649",A.b3A)
A.aS0=w(["\ufc1d","\ufcae","\ufd35",""],x.s)
A.a7n=new B.N("ARABIC LIGATURE SEEN WITH HAH","\u0633\u062d",A.aS0)
A.aWZ=w(["","\ufd5c","",""],x.s)
A.a6N=new B.N("ARABIC LIGATURE SEEN WITH HAH WITH JEEM","\u0633\u062d\u062c",A.aWZ)
A.b0u=w(["","\ufd31","\ufce8",""],x.s)
A.a6x=new B.N("ARABIC LIGATURE SEEN WITH HEH","\u0633\u0647",A.b0u)
A.b01=w(["\ufc1c","\ufcad","\ufd34",""],x.s)
A.a5c=new B.N("ARABIC LIGATURE SEEN WITH JEEM","\u0633\u062c",A.b01)
A.b3C=w(["","","","\ufd5e"],x.s)
A.a4w=new B.N(y.i,"\u0633\u062c\u0649",A.b3C)
A.b3F=w(["","\ufd5d","",""],x.s)
A.a4t=new B.N("ARABIC LIGATURE SEEN WITH JEEM WITH HAH","\u0633\u062c\u062d",A.b3F)
A.aXd=w(["\ufc1e","\ufcaf","\ufd36",""],x.s)
A.a6E=new B.N("ARABIC LIGATURE SEEN WITH KHAH","\u0633\u062e",A.aXd)
A.aYk=w(["","","","\ufda8"],x.s)
A.a3A=new B.N(y.v,"\u0633\u062e\u0649",A.aYk)
A.aCU=w(["","","","\ufdc6"],x.s)
A.a3c=new B.N("ARABIC LIGATURE SEEN WITH KHAH WITH YEH","\u0633\u062e\u064a",A.aCU)
A.b_z=w(["\ufc1f","\ufcb0","\ufce7",""],x.s)
A.a53=new B.N("ARABIC LIGATURE SEEN WITH MEEM","\u0633\u0645",A.b_z)
A.aZL=w(["","\ufd60","","\ufd5f"],x.s)
A.a3P=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH HAH","\u0633\u0645\u062d",A.aZL)
A.b_k=w(["","\ufd61","",""],x.s)
A.a4H=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH JEEM","\u0633\u0645\u062c",A.b_k)
A.a7O=w(["","\ufd63","","\ufd62"],x.s)
A.a45=new B.N("ARABIC LIGATURE SEEN WITH MEEM WITH MEEM","\u0633\u0645\u0645",A.a7O)
A.b0R=w(["\ufd0e","","","\ufd2a"],x.s)
A.a6p=new B.N("ARABIC LIGATURE SEEN WITH REH","\u0633\u0631",A.b0R)
A.aYs=w(["\ufcfc","","","\ufd18"],x.s)
A.a6k=new B.N("ARABIC LIGATURE SEEN WITH YEH","\u0633\u064a",A.aYs)
A.aVy=w(["\ufc5e","\ufc5e","\ufc5e","\ufc5e"],x.s)
A.a49=new B.N(y.H,"(?:\u064c\u0651|\u0651\u064c)",A.aVy)
A.aSt=w(["\ufc5f","\ufc5f","\ufc5f","\ufc5f"],x.s)
A.a6h=new B.N(y.x,"(?:\u064d\u0651|\u0651\u064d)",A.aSt)
A.aHC=w(["\ufc60","\ufc60","\ufc60","\ufc60"],x.s)
A.a3_=new B.N(y.n,"(?:\u064e\u0651|\u0651\u064e)",A.aHC)
A.aFb=w(["\ufc61","\ufc61","\ufc61","\ufc61"],x.s)
A.a6Y=new B.N(y.F,"(?:\u064f\u0651|\u0651\u064f)",A.aFb)
A.b_h=w(["\ufc62","\ufc62","\ufc62","\ufc62"],x.s)
A.a4Q=new B.N(y.Q,"(?:\u0650\u0651|\u0651\u0650)",A.b_h)
A.b0Q=w(["\ufc63","","",""],x.s)
A.a7e=new B.N(y.p,"(?:\u0651\u0670|\u0670\u0651)",A.b0Q)
A.F9=w(["\ufcf2","\ufcf2","\ufcf2","\ufcf2"],x.s)
A.a3n=new B.N(y.e,"\u0640(?:\u064e\u0651|\u0651\u064e)",A.F9)
A.FL=w(["\ufcf3","\ufcf3","\ufcf3","\ufcf3"],x.s)
A.a4O=new B.N(y.r,"\u0640(?:\u064f\u0651|\u0651\u064f)",A.FL)
A.G8=w(["\ufcf4","\ufcf4","\ufcf4","\ufcf4"],x.s)
A.a6A=new B.N(y.T,"\u0640(?:\u0650\u0651|\u0651\u0650)",A.G8)
A.a4M=new B.N("ARABIC LIGATURE SHADDA WITH FATHA","\u0640(?:\u064e\u0651|\u0651\u064e)",A.F9)
A.a4I=new B.N("ARABIC LIGATURE SHADDA WITH DAMMA","\u0640(?:\u064f\u0651|\u0651\u064f)",A.FL)
A.a3Y=new B.N("ARABIC LIGATURE SHADDA WITH KASRA","\u0640(?:\u0650\u0651|\u0651\u0650)",A.G8)
A.b1B=w(["\ufcfd","","","\ufd19"],x.s)
A.a5z=new B.N("ARABIC LIGATURE SHEEN WITH ALEF MAKSURA","\u0634\u0649",A.b1B)
A.aWj=w(["\ufd0a","\ufd2e","\ufd38","\ufd26"],x.s)
A.a3w=new B.N("ARABIC LIGATURE SHEEN WITH HAH","\u0634\u062d",A.aWj)
A.aWK=w(["","\ufd68","","\ufd67"],x.s)
A.a5w=new B.N("ARABIC LIGATURE SHEEN WITH HAH WITH MEEM","\u0634\u062d\u0645",A.aWK)
A.aSI=w(["","","","\ufdaa"],x.s)
A.a63=new B.N("ARABIC LIGATURE SHEEN WITH HAH WITH YEH","\u0634\u062d\u064a",A.aSI)
A.aS6=w(["","\ufd32","\ufcea",""],x.s)
A.a66=new B.N("ARABIC LIGATURE SHEEN WITH HEH","\u0634\u0647",A.aS6)
A.b1L=w(["\ufd09","\ufd2d","\ufd37","\ufd25"],x.s)
A.a40=new B.N("ARABIC LIGATURE SHEEN WITH JEEM","\u0634\u062c",A.b1L)
A.aTS=w(["","","","\ufd69"],x.s)
A.a6H=new B.N("ARABIC LIGATURE SHEEN WITH JEEM WITH YEH","\u0634\u062c\u064a",A.aTS)
A.aTR=w(["\ufd0b","\ufd2f","\ufd39","\ufd27"],x.s)
A.a3r=new B.N("ARABIC LIGATURE SHEEN WITH KHAH","\u0634\u062e",A.aTR)
A.aBA=w(["\ufd0c","\ufd30","\ufce9","\ufd28"],x.s)
A.a3T=new B.N("ARABIC LIGATURE SHEEN WITH MEEM","\u0634\u0645",A.aBA)
A.aV4=w(["","\ufd6b","","\ufd6a"],x.s)
A.a5v=new B.N(y.b,"\u0634\u0645\u062e",A.aV4)
A.b47=w(["","\ufd6d","","\ufd6c"],x.s)
A.a52=new B.N(y.f,"\u0634\u0645\u0645",A.b47)
A.aVC=w(["\ufd0d","","","\ufd29"],x.s)
A.a60=new B.N("ARABIC LIGATURE SHEEN WITH REH","\u0634\u0631",A.aVC)
A.aXp=w(["\ufcfe","","","\ufd1a"],x.s)
A.a4R=new B.N("ARABIC LIGATURE SHEEN WITH YEH","\u0634\u064a",A.aXp)
A.b_d=w(["\ufcf5","","","\ufd11"],x.s)
A.a5T=new B.N("ARABIC LIGATURE TAH WITH ALEF MAKSURA","\u0637\u0649",A.b_d)
A.b2L=w(["\ufc26","\ufcb8","",""],x.s)
A.a5P=new B.N("ARABIC LIGATURE TAH WITH HAH","\u0637\u062d",A.b2L)
A.aXc=w(["\ufc27","\ufd33","\ufd3a",""],x.s)
A.a4p=new B.N("ARABIC LIGATURE TAH WITH MEEM","\u0637\u0645",A.aXc)
A.b1P=w(["","\ufd72","","\ufd71"],x.s)
A.a3q=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH HAH","\u0637\u0645\u062d",A.b1P)
A.b1w=w(["","\ufd73","",""],x.s)
A.a6K=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH MEEM","\u0637\u0645\u0645",A.b1w)
A.aNi=w(["","","","\ufd74"],x.s)
A.a2Z=new B.N("ARABIC LIGATURE TAH WITH MEEM WITH YEH","\u0637\u0645\u064a",A.aNi)
A.ar8=w(["\ufcf6","","","\ufd12"],x.s)
A.a5K=new B.N("ARABIC LIGATURE TAH WITH YEH","\u0637\u064a",A.ar8)
A.akc=w(["\ufc0f","","","\ufc74"],x.s)
A.a5B=new B.N("ARABIC LIGATURE TEH WITH ALEF MAKSURA","\u062a\u0649",A.akc)
A.aYA=w(["\ufc0c","\ufca2","",""],x.s)
A.a5d=new B.N("ARABIC LIGATURE TEH WITH HAH","\u062a\u062d",A.aYA)
A.b_H=w(["","\ufd52","","\ufd51"],x.s)
A.a65=new B.N("ARABIC LIGATURE TEH WITH HAH WITH JEEM","\u062a\u062d\u062c",A.b_H)
A.aEV=w(["","\ufd53","",""],x.s)
A.a7p=new B.N("ARABIC LIGATURE TEH WITH HAH WITH MEEM","\u062a\u062d\u0645",A.aEV)
A.b_j=w(["","\ufca5","\ufce4",""],x.s)
A.a7j=new B.N("ARABIC LIGATURE TEH WITH HEH","\u062a\u0647",A.b_j)
A.aTW=w(["\ufc0b","\ufca1","",""],x.s)
A.a4y=new B.N("ARABIC LIGATURE TEH WITH JEEM","\u062a\u062c",A.aTW)
A.b1n=w(["","","","\ufda0"],x.s)
A.a3V=new B.N(y.g,"\u062a\u062c\u0649",A.b1n)
A.aVG=w(["","\ufd50","",""],x.s)
A.a3L=new B.N("ARABIC LIGATURE TEH WITH JEEM WITH MEEM","\u062a\u062c\u0645",A.aVG)
A.aTQ=w(["","","","\ufd9f"],x.s)
A.a6V=new B.N("ARABIC LIGATURE TEH WITH JEEM WITH YEH","\u062a\u062c\u064a",A.aTQ)
A.awI=w(["\ufc0d","\ufca3","",""],x.s)
A.a6e=new B.N("ARABIC LIGATURE TEH WITH KHAH","\u062a\u062e",A.awI)
A.b1t=w(["","","","\ufda2"],x.s)
A.a46=new B.N(y.L,"\u062a\u062e\u0649",A.b1t)
A.b3p=w(["","\ufd54","",""],x.s)
A.a4G=new B.N("ARABIC LIGATURE TEH WITH KHAH WITH MEEM","\u062a\u062e\u0645",A.b3p)
A.aVO=w(["","","","\ufda1"],x.s)
A.a4c=new B.N("ARABIC LIGATURE TEH WITH KHAH WITH YEH","\u062a\u062e\u064a",A.aVO)
A.b2M=w(["\ufc0e","\ufca4","\ufce3","\ufc72"],x.s)
A.a7d=new B.N("ARABIC LIGATURE TEH WITH MEEM","\u062a\u0645",A.b2M)
A.b3i=w(["","","","\ufda4"],x.s)
A.a3S=new B.N(y.u,"\u062a\u0645\u0649",A.b3i)
A.aEZ=w(["","\ufd56","",""],x.s)
A.a67=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH HAH","\u062a\u0645\u062d",A.aEZ)
A.aY3=w(["","\ufd55","",""],x.s)
A.a6o=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH JEEM","\u062a\u0645\u062c",A.aY3)
A.b1S=w(["","\ufd57","",""],x.s)
A.a5C=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH KHAH","\u062a\u0645\u062e",A.b1S)
A.aWH=w(["","","","\ufda3"],x.s)
A.a7f=new B.N("ARABIC LIGATURE TEH WITH MEEM WITH YEH","\u062a\u0645\u064a",A.aWH)
A.aYS=w(["","","","\ufc73"],x.s)
A.a59=new B.N("ARABIC LIGATURE TEH WITH NOON","\u062a\u0646",A.aYS)
A.b03=w(["","","","\ufc70"],x.s)
A.a6l=new B.N("ARABIC LIGATURE TEH WITH REH","\u062a\u0631",A.b03)
A.aZj=w(["\ufc10","","","\ufc75"],x.s)
A.a79=new B.N("ARABIC LIGATURE TEH WITH YEH","\u062a\u064a",A.aZj)
A.aY9=w(["","","","\ufc71"],x.s)
A.a7q=new B.N("ARABIC LIGATURE TEH WITH ZAIN","\u062a\u0632",A.aY9)
A.b_D=w(["\ufc5b","","",""],x.s)
A.a4i=new B.N(y.I,"\u0630\u0670",A.b_D)
A.aL2=w(["\ufc13","","","\ufc7a"],x.s)
A.a34=new B.N("ARABIC LIGATURE THEH WITH ALEF MAKSURA","\u062b\u0649",A.aL2)
A.aU8=w(["","","\ufce6",""],x.s)
A.a5k=new B.N("ARABIC LIGATURE THEH WITH HEH","\u062b\u0647",A.aU8)
A.aUx=w(["\ufc11","","",""],x.s)
A.a6I=new B.N("ARABIC LIGATURE THEH WITH JEEM","\u062b\u062c",A.aUx)
A.aDA=w(["\ufc12","\ufca6","\ufce5","\ufc78"],x.s)
A.a7r=new B.N("ARABIC LIGATURE THEH WITH MEEM","\u062b\u0645",A.aDA)
A.b20=w(["","","","\ufc79"],x.s)
A.a6M=new B.N("ARABIC LIGATURE THEH WITH NOON","\u062b\u0646",A.b20)
A.aVf=w(["","","","\ufc76"],x.s)
A.a7g=new B.N("ARABIC LIGATURE THEH WITH REH","\u062b\u0631",A.aVf)
A.b06=w(["\ufc14","","","\ufc7b"],x.s)
A.a7o=new B.N("ARABIC LIGATURE THEH WITH YEH","\u062b\u064a",A.b06)
A.b0F=w(["","","","\ufc77"],x.s)
A.a4S=new B.N("ARABIC LIGATURE THEH WITH ZAIN","\u062b\u0632",A.b0F)
A.b2Y=w(["\ufbf9","\ufbfb","","\ufbfa"],x.s)
A.a47=new B.N(y.M,"\u0626\u0649",A.b2Y)
A.aSW=w(["\ufc59","","","\ufc95"],x.s)
A.a4E=new B.N("ARABIC LIGATURE YEH WITH ALEF MAKSURA","\u064a\u0649",A.aSW)
A.b_F=w(["\ufc56","\ufcdb","",""],x.s)
A.a6S=new B.N("ARABIC LIGATURE YEH WITH HAH","\u064a\u062d",A.b_F)
A.aX4=w(["","","","\ufdae"],x.s)
A.a6J=new B.N("ARABIC LIGATURE YEH WITH HAH WITH YEH","\u064a\u062d\u064a",A.aX4)
A.b2P=w(["\ufbec","","","\ufbed"],x.s)
A.a35=new B.N(y.A,"\u0626\u06d5",A.b2P)
A.b3Z=w(["\ufbea","","","\ufbeb"],x.s)
A.a6T=new B.N(y.j,"\u0626\u0627",A.b3Z)
A.b2f=w(["\ufc03","","","\ufc68"],x.s)
A.a6g=new B.N(y.R,"\u0626\u0649",A.b2f)
A.aqN=w(["\ufbf6","\ufbf8","","\ufbf7"],x.s)
A.a3e=new B.N(y.O,"\u0626\u06d0",A.aqN)
A.aWb=w(["\ufc01","\ufc98","",""],x.s)
A.a6b=new B.N(y.V,"\u0626\u062d",A.aWb)
A.b1x=w(["","\ufc9b","\ufce0",""],x.s)
A.a5Q=new B.N(y.U,"\u0626\u0647",A.b1x)
A.aZs=w(["\ufc00","\ufc97","",""],x.s)
A.a5n=new B.N(y.q,"\u0626\u062c",A.aZs)
A.b3f=w(["","\ufc99","",""],x.s)
A.a7l=new B.N(y.S,"\u0626\u062e",A.b3f)
A.b3w=w(["\ufc02","\ufc9a","\ufcdf","\ufc66"],x.s)
A.a6F=new B.N(y.o,"\u0626\u0645",A.b3w)
A.aYa=w(["","","","\ufc67"],x.s)
A.a4V=new B.N(y.D,"\u0626\u0646",A.aYa)
A.b_r=w(["\ufbf2","","","\ufbf3"],x.s)
A.a4T=new B.N(y.W,"\u0626\u06c6",A.b_r)
A.aCW=w(["","","","\ufc64"],x.s)
A.a6q=new B.N(y.a,"\u0626\u0631",A.aCW)
A.aUY=w(["\ufbf0","","","\ufbf1"],x.s)
A.a54=new B.N(y.X,"\u0626\u06c7",A.aUY)
A.aTe=w(["\ufbee","","","\ufbef"],x.s)
A.a6c=new B.N(y.aK,"\u0626\u0648",A.aTe)
A.aCX=w(["\ufc04","","","\ufc69"],x.s)
A.a4l=new B.N(y.cN,"\u0626\u064a",A.aCX)
A.b17=w(["\ufbf4","","","\ufbf5"],x.s)
A.a3Z=new B.N(y.aQ,"\u0626\u06c8",A.b17)
A.b05=w(["","","","\ufc65"],x.s)
A.a5e=new B.N(y.Z,"\u0626\u0632",A.b05)
A.b1k=w(["","\ufcde","\ufcf1",""],x.s)
A.a5E=new B.N("ARABIC LIGATURE YEH WITH HEH","\u064a\u0647",A.b1k)
A.b2p=w(["\ufc55","\ufcda","",""],x.s)
A.a5b=new B.N("ARABIC LIGATURE YEH WITH JEEM","\u064a\u062c",A.b2p)
A.b2X=w(["","","","\ufdaf"],x.s)
A.a3h=new B.N("ARABIC LIGATURE YEH WITH JEEM WITH YEH","\u064a\u062c\u064a",A.b2X)
A.aYF=w(["\ufc57","\ufcdc","",""],x.s)
A.a3R=new B.N("ARABIC LIGATURE YEH WITH KHAH","\u064a\u062e",A.aYF)
A.aX2=w(["\ufc58","\ufcdd","\ufcf0","\ufc93"],x.s)
A.a3a=new B.N("ARABIC LIGATURE YEH WITH MEEM","\u064a\u0645",A.aX2)
A.b2T=w(["","\ufd9d","","\ufd9c"],x.s)
A.a4A=new B.N("ARABIC LIGATURE YEH WITH MEEM WITH MEEM","\u064a\u0645\u0645",A.b2T)
A.ajX=w(["","","","\ufdb0"],x.s)
A.a6X=new B.N("ARABIC LIGATURE YEH WITH MEEM WITH YEH","\u064a\u0645\u064a",A.ajX)
A.b0Y=w(["","","","\ufc94"],x.s)
A.a4U=new B.N("ARABIC LIGATURE YEH WITH NOON","\u064a\u0646",A.b0Y)
A.aUK=w(["","","","\ufc91"],x.s)
A.a4b=new B.N("ARABIC LIGATURE YEH WITH REH","\u064a\u0631",A.aUK)
A.b1s=w(["\ufc5a","","","\ufc96"],x.s)
A.a38=new B.N("ARABIC LIGATURE YEH WITH YEH","\u064a\u064a",A.b1s)
A.b2u=w(["","","","\ufc92"],x.s)
A.a3D=new B.N("ARABIC LIGATURE YEH WITH ZAIN","\u064a\u0632",A.b2u)
A.aWe=w(["\ufc28","\ufcb9","\ufd3b",""],x.s)
A.a4N=new B.N("ARABIC LIGATURE ZAH WITH MEEM","\u0638\u0645",A.aWe)
A.aVa=w([A.a4r,A.a5s,A.a3K,A.a3I,A.a3U,A.a7c,A.a5R,A.a5u,A.a4e,A.a5X,A.a3i,A.a3u,A.a4j,A.a30,A.a6u,A.a5i,A.a57,A.a5A,A.a3d,A.a37,A.a3W,A.a5S,A.a71,A.a4u,A.a5G,A.a4a,A.a4f,A.a3x,A.a5y,A.a32,A.a7u,A.a5l,A.a5p,A.a6R,A.a4W,A.a3N,A.a6j,A.a6L,A.a4_,A.a69,A.a3j,A.a3l,A.a6Q,A.a7a,A.a4K,A.a6y,A.a5_,A.a56,A.a6r,A.a5q,A.a4v,A.a72,A.a5W,A.a6m,A.a6G,A.a44,A.a5o,A.a7i,A.a58,A.a6a,A.a5h,A.a55,A.a4J,A.a4n,A.a7k,A.a6w,A.a6d,A.a6U,A.a3J,A.a6O,A.a4x,A.a5Z,A.a68,A.a3G,A.a3C,A.a6t,A.a48,A.a2Y,A.a3B,A.a33,A.a3k,A.a51,A.a4L,A.a31,A.a4q,A.a5a,A.a4B,A.a4k,A.a74,A.a6n,A.a39,A.a64,A.a6Z,A.a3o,A.a6v,A.a43,A.a6P,A.a6D,A.a3f,A.a5L,A.a4g,A.a5Y,A.a70,A.a3t,A.a3X,A.a5f,A.a3Q,A.a3O,A.a5x,A.a6i,A.a3s,A.a4z,A.a3M,A.a5m,A.a4s,A.a42,A.a41,A.a5I,A.a4h,A.a6W,A.a4Z,A.a61,A.a4m,A.a76,A.a7m,A.a7s,A.a5t,A.a6f,A.a3E,A.a3y,A.a4d,A.a3z,A.a6s,A.a6_,A.a5H,A.a3g,A.a6B,A.a3m,A.a7t,A.a6C,A.a5V,A.a3b,A.a62,A.a4D,A.a6z,A.a4o,A.a75,A.a5r,A.a73,A.a4X,A.a7b,A.a4C,A.a5j,A.a5M,A.a3p,A.a78,A.a5U,A.a5O,A.a4Y,A.a3v,A.a7_,A.a5g,A.a5N,A.a50,A.a36,A.a3F,A.a4F,A.a4P,A.a7h,A.a5F,A.a77,A.a5J,A.a3H,A.a5D,A.a7n,A.a6N,A.a6x,A.a5c,A.a4w,A.a4t,A.a6E,A.a3A,A.a3c,A.a53,A.a3P,A.a4H,A.a45,A.a6p,A.a6k,A.a49,A.a6h,A.a3_,A.a6Y,A.a4Q,A.a7e,A.a3n,A.a4O,A.a6A,A.a4M,A.a4I,A.a3Y,A.a5z,A.a3w,A.a5w,A.a63,A.a66,A.a40,A.a6H,A.a3r,A.a3T,A.a5v,A.a52,A.a60,A.a4R,A.a5T,A.a5P,A.a4p,A.a3q,A.a6K,A.a2Z,A.a5K,A.a5B,A.a5d,A.a65,A.a7p,A.a7j,A.a4y,A.a3V,A.a3L,A.a6V,A.a6e,A.a46,A.a4G,A.a4c,A.a7d,A.a3S,A.a67,A.a6o,A.a5C,A.a7f,A.a59,A.a6l,A.a79,A.a7q,A.a4i,A.a34,A.a5k,A.a6I,A.a7r,A.a6M,A.a7g,A.a7o,A.a4S,A.a47,A.a4E,A.a6S,A.a6J,A.a35,A.a6T,A.a6g,A.a3e,A.a6b,A.a5Q,A.a5n,A.a7l,A.a6F,A.a4V,A.a4T,A.a6q,A.a54,A.a6c,A.a4l,A.a3Z,A.a5e,A.a5E,A.a5b,A.a3h,A.a3R,A.a3a,A.a4A,A.a6X,A.a4U,A.a4b,A.a38,A.a3D,A.a4N],C.a7("y<N>"))
A.b73={"\u0621":0,"\u0622":1,"\u0623":2,"\u0624":3,"\u0625":4,"\u0626":5,"\u0627":6,"\u0628":7,"\u0629":8,"\u062a":9,"\u062b":10,"\u062c":11,"\u062d":12,"\u062e":13,"\u062f":14,"\u0630":15,"\u0631":16,"\u0632":17,"\u0633":18,"\u0634":19,"\u0635":20,"\u0636":21,"\u0637":22,"\u0638":23,"\u0639":24,"\u063a":25,"\u0640":26,"\u0641":27,"\u0642":28,"\u0643":29,"\u0644":30,"\u0645":31,"\u0646":32,"\u0647":33,"\u0648":34,"\u0649":35,"\u064a":36,"\u0671":37,"\u0677":38,"\u0679":39,"\u067a":40,"\u067b":41,"\u067e":42,"\u067f":43,"\u0680":44,"\u0683":45,"\u0684":46,"\u0686":47,"\u0687":48,"\u0688":49,"\u068c":50,"\u068d":51,"\u068e":52,"\u0691":53,"\u0698":54,"\u06a4":55,"\u06a6":56,"\u06a9":57,"\u06ad":58,"\u06af":59,"\u06b1":60,"\u06b3":61,"\u06ba":62,"\u06bb":63,"\u06be":64,"\u06c0":65,"\u06c1":66,"\u06c5":67,"\u06c6":68,"\u06c7":69,"\u06c8":70,"\u06c9":71,"\u06cb":72,"\u06cc":73,"\u06d0":74,"\u06d2":75,"\u06d3":76,"\u200d":77}
A.aXI=w(["\ufe80","","",""],x.s)
A.aWR=w(["\ufe81","","","\ufe82"],x.s)
A.aRJ=w(["\ufe83","","","\ufe84"],x.s)
A.awG=w(["\ufe85","","","\ufe86"],x.s)
A.aWv=w(["\ufe87","","","\ufe88"],x.s)
A.b3Q=w(["\ufe89","\ufe8b","\ufe8c","\ufe8a"],x.s)
A.aSE=w(["\ufe8d","","","\ufe8e"],x.s)
A.aZR=w(["\ufe8f","\ufe91","\ufe92","\ufe90"],x.s)
A.aWf=w(["\ufe93","","","\ufe94"],x.s)
A.b30=w(["\ufe95","\ufe97","\ufe98","\ufe96"],x.s)
A.aTt=w(["\ufe99","\ufe9b","\ufe9c","\ufe9a"],x.s)
A.b_c=w(["\ufe9d","\ufe9f","\ufea0","\ufe9e"],x.s)
A.b29=w(["\ufea1","\ufea3","\ufea4","\ufea2"],x.s)
A.aXP=w(["\ufea5","\ufea7","\ufea8","\ufea6"],x.s)
A.aW5=w(["\ufea9","","","\ufeaa"],x.s)
A.aXf=w(["\ufeab","","","\ufeac"],x.s)
A.aVS=w(["\ufead","","","\ufeae"],x.s)
A.b1q=w(["\ufeaf","","","\ufeb0"],x.s)
A.b12=w(["\ufeb1","\ufeb3","\ufeb4","\ufeb2"],x.s)
A.b_o=w(["\ufeb5","\ufeb7","\ufeb8","\ufeb6"],x.s)
A.aRI=w(["\ufeb9","\ufebb","\ufebc","\ufeba"],x.s)
A.ar4=w(["\ufebd","\ufebf","\ufec0","\ufebe"],x.s)
A.aVV=w(["\ufec1","\ufec3","\ufec4","\ufec2"],x.s)
A.aRR=w(["\ufec5","\ufec7","\ufec8","\ufec6"],x.s)
A.b3W=w(["\ufec9","\ufecb","\ufecc","\ufeca"],x.s)
A.b0r=w(["\ufecd","\ufecf","\ufed0","\ufece"],x.s)
A.b1i=w(["\u0640","\u0640","\u0640","\u0640"],x.s)
A.ajW=w(["\ufed1","\ufed3","\ufed4","\ufed2"],x.s)
A.b2N=w(["\ufed5","\ufed7","\ufed8","\ufed6"],x.s)
A.aYv=w(["\ufed9","\ufedb","\ufedc","\ufeda"],x.s)
A.aOA=w(["\ufedd","\ufedf","\ufee0","\ufede"],x.s)
A.aTG=w(["\ufee1","\ufee3","\ufee4","\ufee2"],x.s)
A.b_q=w(["\ufee5","\ufee7","\ufee8","\ufee6"],x.s)
A.b1a=w(["\ufee9","\ufeeb","\ufeec","\ufeea"],x.s)
A.b2v=w(["\ufeed","","","\ufeee"],x.s)
A.aXW=w(["\ufeef","\ufbe8","\ufbe9","\ufef0"],x.s)
A.aRE=w(["\ufef1","\ufef3","\ufef4","\ufef2"],x.s)
A.aWW=w(["\ufb50","","","\ufb51"],x.s)
A.aZU=w(["\ufbdd","","",""],x.s)
A.b0v=w(["\ufb66","\ufb68","\ufb69","\ufb67"],x.s)
A.b0T=w(["\ufb5e","\ufb60","\ufb61","\ufb5f"],x.s)
A.b4f=w(["\ufb52","\ufb54","\ufb55","\ufb53"],x.s)
A.b0f=w(["\ufb56","\ufb58","\ufb59","\ufb57"],x.s)
A.aUf=w(["\ufb62","\ufb64","\ufb65","\ufb63"],x.s)
A.aZ3=w(["\ufb5a","\ufb5c","\ufb5d","\ufb5b"],x.s)
A.aVZ=w(["\ufb76","\ufb78","\ufb79","\ufb77"],x.s)
A.b2Q=w(["\ufb72","\ufb74","\ufb75","\ufb73"],x.s)
A.aWx=w(["\ufb7a","\ufb7c","\ufb7d","\ufb7b"],x.s)
A.b2H=w(["\ufb7e","\ufb80","\ufb81","\ufb7f"],x.s)
A.aRH=w(["\ufb88","","","\ufb89"],x.s)
A.aZ_=w(["\ufb84","","","\ufb85"],x.s)
A.b2Z=w(["\ufb82","","","\ufb83"],x.s)
A.aVc=w(["\ufb86","","","\ufb87"],x.s)
A.b1g=w(["\ufb8c","","","\ufb8d"],x.s)
A.b4g=w(["\ufb8a","","","\ufb8b"],x.s)
A.b2C=w(["\ufb6a","\ufb6c","\ufb6d","\ufb6b"],x.s)
A.aRC=w(["\ufb6e","\ufb70","\ufb71","\ufb6f"],x.s)
A.awH=w(["\ufb8e","\ufb90","\ufb91","\ufb8f"],x.s)
A.b_s=w(["\ufbd3","\ufbd5","\ufbd6","\ufbd4"],x.s)
A.aXq=w(["\ufb92","\ufb94","\ufb95","\ufb93"],x.s)
A.b_J=w(["\ufb9a","\ufb9c","\ufb9d","\ufb9b"],x.s)
A.aYm=w(["\ufb96","\ufb98","\ufb99","\ufb97"],x.s)
A.aSG=w(["\ufb9e","","","\ufb9f"],x.s)
A.b14=w(["\ufba0","\ufba2","\ufba3","\ufba1"],x.s)
A.b_Q=w(["\ufbaa","\ufbac","\ufbad","\ufbab"],x.s)
A.aWm=w(["\ufba4","","","\ufba5"],x.s)
A.aUV=w(["\ufba6","\ufba8","\ufba9","\ufba7"],x.s)
A.aXL=w(["\ufbe0","","","\ufbe1"],x.s)
A.aXU=w(["\ufbd9","","","\ufbda"],x.s)
A.aYP=w(["\ufbd7","","","\ufbd8"],x.s)
A.agK=w(["\ufbdb","","","\ufbdc"],x.s)
A.b1Q=w(["\ufbe2","","","\ufbe3"],x.s)
A.b3S=w(["\ufbde","","","\ufbdf"],x.s)
A.aV8=w(["\ufbfc","\ufbfe","\ufbff","\ufbfd"],x.s)
A.aXZ=w(["\ufbe4","\ufbe6","\ufbe7","\ufbe5"],x.s)
A.aTX=w(["\ufbae","","","\ufbaf"],x.s)
A.aWF=w(["\ufbb0","","","\ufbb1"],x.s)
A.aqM=w(["\u200d","\u200d","\u200d","\u200d"],x.s)
A.i7=new C.c7(A.b73,[A.aXI,A.aWR,A.aRJ,A.awG,A.aWv,A.b3Q,A.aSE,A.aZR,A.aWf,A.b30,A.aTt,A.b_c,A.b29,A.aXP,A.aW5,A.aXf,A.aVS,A.b1q,A.b12,A.b_o,A.aRI,A.ar4,A.aVV,A.aRR,A.b3W,A.b0r,A.b1i,A.ajW,A.b2N,A.aYv,A.aOA,A.aTG,A.b_q,A.b1a,A.b2v,A.aXW,A.aRE,A.aWW,A.aZU,A.b0v,A.b0T,A.b4f,A.b0f,A.aUf,A.aZ3,A.aVZ,A.b2Q,A.aWx,A.b2H,A.aRH,A.aZ_,A.b2Z,A.aVc,A.b1g,A.b4g,A.b2C,A.aRC,A.awH,A.b_s,A.aXq,A.b_J,A.aYm,A.aSG,A.b14,A.b_Q,A.aWm,A.aUV,A.aXL,A.aXU,A.aYP,A.agK,A.b1Q,A.b3S,A.aV8,A.aXZ,A.aTX,A.aWF,A.aqM],C.a7("c7<l,A<l>>"))
A.b7d={[y.z]:0,"ARABIC LIGATURE JALLAJALALOUHOU":1,[y.l]:2,"ARABIC LIGATURE ALLAH":3,"ARABIC LIGATURE AKBAR":4,"ARABIC LIGATURE ALAYHE":5,"ARABIC LIGATURE MOHAMMAD":6,"ARABIC LIGATURE RASOUL":7,"ARABIC LIGATURE SALAM":8,"ARABIC LIGATURE SALLA":9,"ARABIC LIGATURE WASALLAM":10,"RIAL SIGN":11,"ARABIC LIGATURE LAM WITH ALEF":12,[y.B]:13,[y.E]:14,[y.N]:15,"ARABIC LIGATURE AIN WITH ALEF MAKSURA":16,"ARABIC LIGATURE AIN WITH JEEM":17,"ARABIC LIGATURE AIN WITH JEEM WITH MEEM":18,"ARABIC LIGATURE AIN WITH MEEM":19,[y.y]:20,"ARABIC LIGATURE AIN WITH MEEM WITH MEEM":21,"ARABIC LIGATURE AIN WITH MEEM WITH YEH":22,"ARABIC LIGATURE AIN WITH YEH":23,[y.k]:24,"ARABIC LIGATURE ALEF WITH FATHATAN":25,"ARABIC LIGATURE BEH WITH ALEF MAKSURA":26,"ARABIC LIGATURE BEH WITH HAH":27,"ARABIC LIGATURE BEH WITH HAH WITH YEH":28,"ARABIC LIGATURE BEH WITH HEH":29,"ARABIC LIGATURE BEH WITH JEEM":30,"ARABIC LIGATURE BEH WITH KHAH":31,"ARABIC LIGATURE BEH WITH KHAH WITH YEH":32,"ARABIC LIGATURE BEH WITH MEEM":33,"ARABIC LIGATURE BEH WITH NOON":34,"ARABIC LIGATURE BEH WITH REH":35,"ARABIC LIGATURE BEH WITH YEH":36,"ARABIC LIGATURE BEH WITH ZAIN":37,"ARABIC LIGATURE DAD WITH ALEF MAKSURA":38,"ARABIC LIGATURE DAD WITH HAH":39,[y.P]:40,"ARABIC LIGATURE DAD WITH HAH WITH YEH":41,"ARABIC LIGATURE DAD WITH JEEM":42,"ARABIC LIGATURE DAD WITH KHAH":43,"ARABIC LIGATURE DAD WITH KHAH WITH MEEM":44,"ARABIC LIGATURE DAD WITH MEEM":45,"ARABIC LIGATURE DAD WITH REH":46,"ARABIC LIGATURE DAD WITH YEH":47,"ARABIC LIGATURE FEH WITH ALEF MAKSURA":48,"ARABIC LIGATURE FEH WITH HAH":49,"ARABIC LIGATURE FEH WITH JEEM":50,"ARABIC LIGATURE FEH WITH KHAH":51,"ARABIC LIGATURE FEH WITH KHAH WITH MEEM":52,"ARABIC LIGATURE FEH WITH MEEM":53,"ARABIC LIGATURE FEH WITH MEEM WITH YEH":54,"ARABIC LIGATURE FEH WITH YEH":55,"ARABIC LIGATURE GHAIN WITH ALEF MAKSURA":56,"ARABIC LIGATURE GHAIN WITH JEEM":57,"ARABIC LIGATURE GHAIN WITH MEEM":58,[y.h]:59,[y.Y]:60,"ARABIC LIGATURE GHAIN WITH MEEM WITH YEH":61,"ARABIC LIGATURE GHAIN WITH YEH":62,"ARABIC LIGATURE HAH WITH ALEF MAKSURA":63,"ARABIC LIGATURE HAH WITH JEEM":64,"ARABIC LIGATURE HAH WITH JEEM WITH YEH":65,"ARABIC LIGATURE HAH WITH MEEM":66,[y.t]:67,"ARABIC LIGATURE HAH WITH MEEM WITH YEH":68,"ARABIC LIGATURE HAH WITH YEH":69,"ARABIC LIGATURE HEH WITH ALEF MAKSURA":70,"ARABIC LIGATURE HEH WITH JEEM":71,"ARABIC LIGATURE HEH WITH MEEM":72,"ARABIC LIGATURE HEH WITH MEEM WITH JEEM":73,"ARABIC LIGATURE HEH WITH MEEM WITH MEEM":74,[y.c]:75,"ARABIC LIGATURE HEH WITH YEH":76,"ARABIC LIGATURE JEEM WITH ALEF MAKSURA":77,"ARABIC LIGATURE JEEM WITH HAH":78,[y.s]:79,"ARABIC LIGATURE JEEM WITH HAH WITH YEH":80,"ARABIC LIGATURE JEEM WITH MEEM":81,[y._]:82,"ARABIC LIGATURE JEEM WITH MEEM WITH HAH":83,"ARABIC LIGATURE JEEM WITH MEEM WITH YEH":84,"ARABIC LIGATURE JEEM WITH YEH":85,"ARABIC LIGATURE KAF WITH ALEF":86,"ARABIC LIGATURE KAF WITH ALEF MAKSURA":87,"ARABIC LIGATURE KAF WITH HAH":88,"ARABIC LIGATURE KAF WITH JEEM":89,"ARABIC LIGATURE KAF WITH KHAH":90,"ARABIC LIGATURE KAF WITH LAM":91,"ARABIC LIGATURE KAF WITH MEEM":92,"ARABIC LIGATURE KAF WITH MEEM WITH MEEM":93,"ARABIC LIGATURE KAF WITH MEEM WITH YEH":94,"ARABIC LIGATURE KAF WITH YEH":95,"ARABIC LIGATURE KHAH WITH ALEF MAKSURA":96,"ARABIC LIGATURE KHAH WITH HAH":97,"ARABIC LIGATURE KHAH WITH JEEM":98,"ARABIC LIGATURE KHAH WITH MEEM":99,"ARABIC LIGATURE KHAH WITH YEH":100,"ARABIC LIGATURE LAM WITH ALEF MAKSURA":101,"ARABIC LIGATURE LAM WITH HAH":102,[y.C]:103,"ARABIC LIGATURE LAM WITH HAH WITH MEEM":104,"ARABIC LIGATURE LAM WITH HAH WITH YEH":105,"ARABIC LIGATURE LAM WITH HEH":106,"ARABIC LIGATURE LAM WITH JEEM":107,"ARABIC LIGATURE LAM WITH JEEM WITH JEEM":108,"ARABIC LIGATURE LAM WITH JEEM WITH MEEM":109,"ARABIC LIGATURE LAM WITH JEEM WITH YEH":110,"ARABIC LIGATURE LAM WITH KHAH":111,"ARABIC LIGATURE LAM WITH KHAH WITH MEEM":112,"ARABIC LIGATURE LAM WITH MEEM":113,"ARABIC LIGATURE LAM WITH MEEM WITH HAH":114,"ARABIC LIGATURE LAM WITH MEEM WITH YEH":115,"ARABIC LIGATURE LAM WITH YEH":116,"ARABIC LIGATURE MEEM WITH ALEF":117,"ARABIC LIGATURE MEEM WITH ALEF MAKSURA":118,"ARABIC LIGATURE MEEM WITH HAH":119,"ARABIC LIGATURE MEEM WITH HAH WITH JEEM":120,"ARABIC LIGATURE MEEM WITH HAH WITH MEEM":121,"ARABIC LIGATURE MEEM WITH HAH WITH YEH":122,"ARABIC LIGATURE MEEM WITH JEEM":123,"ARABIC LIGATURE MEEM WITH JEEM WITH HAH":124,"ARABIC LIGATURE MEEM WITH JEEM WITH KHAH":125,"ARABIC LIGATURE MEEM WITH JEEM WITH MEEM":126,"ARABIC LIGATURE MEEM WITH JEEM WITH YEH":127,"ARABIC LIGATURE MEEM WITH KHAH":128,"ARABIC LIGATURE MEEM WITH KHAH WITH JEEM":129,"ARABIC LIGATURE MEEM WITH KHAH WITH MEEM":130,"ARABIC LIGATURE MEEM WITH KHAH WITH YEH":131,"ARABIC LIGATURE MEEM WITH MEEM":132,"ARABIC LIGATURE MEEM WITH MEEM WITH YEH":133,"ARABIC LIGATURE MEEM WITH YEH":134,"ARABIC LIGATURE NOON WITH ALEF MAKSURA":135,"ARABIC LIGATURE NOON WITH HAH":136,[y.d]:137,"ARABIC LIGATURE NOON WITH HAH WITH MEEM":138,"ARABIC LIGATURE NOON WITH HAH WITH YEH":139,"ARABIC LIGATURE NOON WITH HEH":140,"ARABIC LIGATURE NOON WITH JEEM":141,[y.w]:142,"ARABIC LIGATURE NOON WITH JEEM WITH HAH":143,"ARABIC LIGATURE NOON WITH JEEM WITH MEEM":144,"ARABIC LIGATURE NOON WITH JEEM WITH YEH":145,"ARABIC LIGATURE NOON WITH KHAH":146,"ARABIC LIGATURE NOON WITH MEEM":147,[y.J]:148,"ARABIC LIGATURE NOON WITH MEEM WITH YEH":149,"ARABIC LIGATURE NOON WITH NOON":150,"ARABIC LIGATURE NOON WITH REH":151,"ARABIC LIGATURE NOON WITH YEH":152,"ARABIC LIGATURE NOON WITH ZAIN":153,"ARABIC LIGATURE QAF WITH ALEF MAKSURA":154,"ARABIC LIGATURE QAF WITH HAH":155,"ARABIC LIGATURE QAF WITH MEEM":156,"ARABIC LIGATURE QAF WITH MEEM WITH HAH":157,"ARABIC LIGATURE QAF WITH MEEM WITH MEEM":158,"ARABIC LIGATURE QAF WITH MEEM WITH YEH":159,"ARABIC LIGATURE QAF WITH YEH":160,[y.m]:161,[y.G]:162,"ARABIC LIGATURE SAD WITH ALEF MAKSURA":163,"ARABIC LIGATURE SAD WITH HAH":164,"ARABIC LIGATURE SAD WITH HAH WITH HAH":165,"ARABIC LIGATURE SAD WITH HAH WITH YEH":166,"ARABIC LIGATURE SAD WITH KHAH":167,"ARABIC LIGATURE SAD WITH MEEM":168,"ARABIC LIGATURE SAD WITH MEEM WITH MEEM":169,"ARABIC LIGATURE SAD WITH REH":170,"ARABIC LIGATURE SAD WITH YEH":171,[y.K]:172,"ARABIC LIGATURE SEEN WITH ALEF MAKSURA":173,"ARABIC LIGATURE SEEN WITH HAH":174,"ARABIC LIGATURE SEEN WITH HAH WITH JEEM":175,"ARABIC LIGATURE SEEN WITH HEH":176,"ARABIC LIGATURE SEEN WITH JEEM":177,[y.i]:178,"ARABIC LIGATURE SEEN WITH JEEM WITH HAH":179,"ARABIC LIGATURE SEEN WITH KHAH":180,[y.v]:181,"ARABIC LIGATURE SEEN WITH KHAH WITH YEH":182,"ARABIC LIGATURE SEEN WITH MEEM":183,"ARABIC LIGATURE SEEN WITH MEEM WITH HAH":184,"ARABIC LIGATURE SEEN WITH MEEM WITH JEEM":185,"ARABIC LIGATURE SEEN WITH MEEM WITH MEEM":186,"ARABIC LIGATURE SEEN WITH REH":187,"ARABIC LIGATURE SEEN WITH YEH":188,"ARABIC LIGATURE SHADDA WITH DAMMA":189,[y.F]:190,[y.r]:191,[y.H]:192,"ARABIC LIGATURE SHADDA WITH FATHA":193,[y.n]:194,[y.e]:195,"ARABIC LIGATURE SHADDA WITH KASRA":196,[y.Q]:197,[y.T]:198,[y.x]:199,[y.p]:200,"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF ISOLATED FORM":201,"ARABIC LIGATURE SHEEN WITH ALEF MAKSURA":202,"ARABIC LIGATURE SHEEN WITH HAH":203,"ARABIC LIGATURE SHEEN WITH HAH WITH MEEM":204,"ARABIC LIGATURE SHEEN WITH HAH WITH YEH":205,"ARABIC LIGATURE SHEEN WITH HEH":206,"ARABIC LIGATURE SHEEN WITH JEEM":207,"ARABIC LIGATURE SHEEN WITH JEEM WITH YEH":208,"ARABIC LIGATURE SHEEN WITH KHAH":209,"ARABIC LIGATURE SHEEN WITH MEEM":210,[y.b]:211,[y.f]:212,"ARABIC LIGATURE SHEEN WITH REH":213,"ARABIC LIGATURE SHEEN WITH YEH":214,"ARABIC LIGATURE TAH WITH ALEF MAKSURA":215,"ARABIC LIGATURE TAH WITH HAH":216,"ARABIC LIGATURE TAH WITH MEEM":217,"ARABIC LIGATURE TAH WITH MEEM WITH HAH":218,"ARABIC LIGATURE TAH WITH MEEM WITH MEEM":219,"ARABIC LIGATURE TAH WITH MEEM WITH YEH":220,"ARABIC LIGATURE TAH WITH YEH":221,"ARABIC LIGATURE TEH WITH ALEF MAKSURA":222,"ARABIC LIGATURE TEH WITH HAH":223,"ARABIC LIGATURE TEH WITH HAH WITH JEEM":224,"ARABIC LIGATURE TEH WITH HAH WITH MEEM":225,"ARABIC LIGATURE TEH WITH HEH":226,"ARABIC LIGATURE TEH WITH JEEM":227,[y.g]:228,"ARABIC LIGATURE TEH WITH JEEM WITH MEEM":229,"ARABIC LIGATURE TEH WITH JEEM WITH YEH":230,"ARABIC LIGATURE TEH WITH KHAH":231,[y.L]:232,"ARABIC LIGATURE TEH WITH KHAH WITH MEEM":233,"ARABIC LIGATURE TEH WITH KHAH WITH YEH":234,"ARABIC LIGATURE TEH WITH MEEM":235,[y.u]:236,"ARABIC LIGATURE TEH WITH MEEM WITH HAH":237,"ARABIC LIGATURE TEH WITH MEEM WITH JEEM":238,"ARABIC LIGATURE TEH WITH MEEM WITH KHAH":239,"ARABIC LIGATURE TEH WITH MEEM WITH YEH":240,"ARABIC LIGATURE TEH WITH NOON":241,"ARABIC LIGATURE TEH WITH REH":242,"ARABIC LIGATURE TEH WITH YEH":243,"ARABIC LIGATURE TEH WITH ZAIN":244,[y.I]:245,"ARABIC LIGATURE THEH WITH ALEF MAKSURA":246,"ARABIC LIGATURE THEH WITH HEH":247,"ARABIC LIGATURE THEH WITH JEEM":248,"ARABIC LIGATURE THEH WITH MEEM":249,"ARABIC LIGATURE THEH WITH NOON":250,"ARABIC LIGATURE THEH WITH REH":251,"ARABIC LIGATURE THEH WITH YEH":252,"ARABIC LIGATURE THEH WITH ZAIN":253,[y.M]:254,"ARABIC LIGATURE YEH WITH ALEF MAKSURA":255,"ARABIC LIGATURE YEH WITH HAH":256,"ARABIC LIGATURE YEH WITH HAH WITH YEH":257,[y.A]:258,[y.j]:259,[y.R]:260,[y.O]:261,[y.V]:262,[y.U]:263,[y.q]:264,[y.S]:265,[y.o]:266,[y.D]:267,[y.W]:268,[y.a]:269,[y.X]:270,[y.aK]:271,[y.cN]:272,[y.aQ]:273,[y.Z]:274,"ARABIC LIGATURE YEH WITH HEH":275,"ARABIC LIGATURE YEH WITH JEEM":276,"ARABIC LIGATURE YEH WITH JEEM WITH YEH":277,"ARABIC LIGATURE YEH WITH KHAH":278,"ARABIC LIGATURE YEH WITH MEEM":279,"ARABIC LIGATURE YEH WITH MEEM WITH MEEM":280,"ARABIC LIGATURE YEH WITH MEEM WITH YEH":281,"ARABIC LIGATURE YEH WITH NOON":282,"ARABIC LIGATURE YEH WITH REH":283,"ARABIC LIGATURE YEH WITH YEH":284,"ARABIC LIGATURE YEH WITH ZAIN":285,"ARABIC LIGATURE ZAH WITH MEEM":286}
A.Lj=new C.c7(A.b7d,[!1,!1,!1,!0,!1,!1,!1,!1,!1,!1,!1,!1,!0,!0,!0,!0,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1],x.o)
A.b6A=new C.bF([48,0,49,52,50,44,51,28,52,50,53,38,54,14,55,42,56,26,57,22],C.a7("bF<n,n>"))
A.aOe=w([88,114,39],x.t)
A.aIJ=w([76,102,51],x.t)
A.a7Q=w([100,108,27],x.t)
A.aQ_=w([94,66,33],x.t)
A.aRm=w([98,92,29],x.t)
A.aHI=w([70,78,57],x.t)
A.acK=w([122,80,5],x.t)
A.aaN=w([110,68,17],x.t)
A.ace=w([118,72,9],x.t)
A.a8Q=w([104,116,23],x.t)
A.b6B=new C.bF([48,A.aOe,49,A.aIJ,50,A.a7Q,51,A.aQ_,52,A.aRm,53,A.aHI,54,A.acK,55,A.aaN,56,A.ace,57,A.a8Q],C.a7("bF<n,A<n>>"))
A.bhD=new D.EZ(!0,null,null,null,null,null,F.cS,10,null,null,null,null,null,null,null,null,null,null,null,null)
A.bsj=new B.aNh(0,"start")
A.bsk=new B.aNi(0,"start")})();(function lazyInitializers(){var w=a.lazyFinal
w($,"bMb","bfc",()=>C.bY("[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06dc\u06df-\u06e8\u06ea-\u06ed\u08d4-\u08e1\u08d4-\u08ed\u08e3-\u08ff]",!0,!0))})()};
(a=>{a["g7VmhKGQ0P6CclmQxo/mJA77y6o="]=a.current})($__dart_deferred_initializers__);