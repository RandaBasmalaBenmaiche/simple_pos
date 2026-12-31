((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,E,D,F,B={
bhw(d){return new C.fv(B.bHi(d),x.e)},
bHi(d){return function(){var w=d
var v=0,u=1,t=[],s,r
return function $async$bhw(e,f,g){if(f===1){t.push(g)
v=u}for(;;)switch(v){case 0:s=w.length,r=0
case 2:if(!(r<s)){v=4
break}v=5
return e.b=w[r],1
case 5:case 3:++r
v=2
break
case 4:return 0
case 1:return e.c=t.at(-1),3}}}},
lz:function lz(d,e){this.a=d
this.b=e},
ams:function ams(){this.d=this.c=null},
O:function O(d,e,f){this.a=d
this.b=e
this.c=f},
amt:function amt(){},
blq(d,e,f,g,h){return new B.Zl(e,d,h,g,f)},
a9Z:function a9Z(d,e,f,g,h,i,j){var _=this
_.b=d
_.c=e
_.d=f
_.e=g
_.f=h
_.r=i
_.w=j
_.a=null},
Zl:function Zl(d,e,f,g,h){var _=this
_.d=d
_.f=e
_.z=f
_.Q=g
_.as=h
_.a=_.b=null},
br6(d,e,f){return new B.a9k(f,e,new B.a9l(),d)},
aQX:function aQX(d,e){this.a=d
this.b=e},
aQY:function aQY(d,e){this.a=d
this.b=e},
Vw:function Vw(d,e,f){this.a=d
this.b=e
this.c=f},
a9l:function a9l(){this.b=this.a=0},
a9k:function a9k(d,e,f,g){var _=this
_.f=d
_.w=e
_.z=f
_.b=g
_.a=null},
ajw:function ajw(){},
akZ(d){var w,v,u
try{w=new B.ams().b2_(d)
v=C.eU(B.bQb(w),0,null)
return v}catch(u){return d}},
Bz(d){var w=0,v=C.r(x.H),u,t,s,r,q
var $async$Bz=C.n(function(e,f){if(e===1)return C.o(f,v)
for(;;)switch(w){case 0:if(d.length===0){w=1
break}t=D
s=C
r=B.bQy()
q=C
w=5
return C.d(D.al1(),$async$Bz)
case 5:w=4
return C.d(s.It(r,new q.afz(f,d),null,x.I,x.D),$async$Bz)
case 4:w=3
return C.d(t.al4(f),$async$Bz)
case 3:case 1:return C.p(u,v)}})
return C.q($async$Bz,v)},
bLn(d){var w=C.q8(d.a),v=D.a0j()
v.Db(D.a3z(new B.baz(d,new D.vN(w,null)),null,20,null,F.iL))
return v.h_(0)},
baz:function baz(d,e){this.a=d
this.b=e},
bOH(d,e){var w
if(!e.a5(0,d))return!1
w=e.h(0,d)
return w[3].length!==0||w[2].length!==0},
bOG(d,e){var w
if(!e.a5(0,d))return!1
w=e.h(0,d)
return w[1].length!==0||w[2].length!==0},
bOI(d,e){if(!e.a5(0,d))return!1
return e.h(0,d)[2].length!==0},
bQb(d){var w,v,u,t,s,r=D.blt(d).a,q=C.b([],x.t)
for(w=r.length,v=0;v<r.length;r.length===w||(0,C.z)(r),++v){u=r[v]
t=u.c
s=C.b(t.slice(0),C.a1(t))
t=u.a
if(t!==65535)s.push(t)
E.m.N(q,s)}return q}},A,G,H
J=c[1]
C=c[0]
E=c[2]
D=c[13]
F=c[16]
B=a.updateHolder(c[4],B)
A=c[24]
G=c[12]
H=c[20]
B.lz.prototype={}
B.ams.prototype={
aF4(){var w,v,u,t,s=this
if(s.c!=null)return
w=C.b([],x.s)
s.d=C.x(x.S,x.h)
for(v=0,u=0;u<286;++u){t=A.aXb[u]
if(A.Ww.aY8(t.a)){w.push("("+t.b+")")
s.d.j(0,v,t.c);++v}}if(w.length!==0)s.c=C.bL(E.m.bs(w,"|"),!0,!0)},
aA0(d){var w=this.d
if(w==null)return null
return w.h(0,d)},
b2_(a3){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=this
if(a3.length===0)return""
w=C.b([],x.L)
for(v=0;v<B.bhw(a3).gp(0);++v){u=B.bhw(a3).bR(0,v)
t=$.bjT()
if(t.b.test(u))continue
if(!A.io.a5(0,u))w.push(new B.lz(u,-1))
else if(w.length===0)w.push(new B.lz(u,0))
else{s=E.m.gaf(w)
if(s.b===-1)w.push(new B.lz(u,0))
else if(!B.bOH(u,A.io))w.push(new B.lz(u,0))
else{t=s.a
if(!B.bOG(t,A.io))w.push(new B.lz(u,0))
else if(s.b===3&&!B.bOI(t,A.io))w.push(new B.lz(u,0))
else if(s.b===0){s.b=1
w.push(new B.lz(u,3))}else{s.b=2
w.push(new B.lz(u,3))}}}t=w.length
t=t>1&&w[t-2].a==="\u200d"
if(t)E.m.ed(w,w.length-2)}if(w.length!==0&&E.m.gaf(w).a==="\u200d")w.pop()
a2.aF4()
if(a2.c!=null){t=$.bjT()
r=C.e_(a3,t,"")
t=a2.c.vp(0,r)
q=C.F(t,C.m(t).i("u.E"))
for(t=C.a1(q).i("c7<1>"),p=new C.c7(q,t),p=new C.bo(p,p.gp(0),t.i("bo<ac.E>")),t=t.i("ac.E");p.q();){o=p.d
o=(o==null?t.a(o):o).b
m=o.length-1
l=0
for(;;){if(!(l<m)){n=-1
break}k=l+1
if(o[k]!=null){n=l
break}l=k}if(n===-1)continue
j=a2.aA0(n)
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
w[i]=new B.lz(o,-1)
for(d=i+1;d<h;++d)w[d]=new B.lz("",-1)}}a0=new C.dc("")
for(v=0;v<w.length;++v){a1=w[v]
t=a1.a
if(t.length!==0){p=a1.b
if(p===-1||p===255)a0.a+=t
else if(A.io.a5(0,t)){t=A.io.h(0,t)[a1.b]
a0.a+=t}else a0.a+=t}}t=a0.a
return t.charCodeAt(0)==0?t:t}}
B.O.prototype={}
B.amt.prototype={
aY8(d){var w
if(A.Md.a5(0,d)){w=A.Md.h(0,d)
w.toString
return w}if(A.Mg.a5(0,d)){w=A.Mg.h(0,d)
w.toString
return w}return!1}}
B.a9Z.prototype={
dw(d,e,f){this.a=new D.em(0,0,E.j.an(1/0,e.a,e.b),E.j.an(1/0,e.c,e.d))},
jE(d,e){return this.dw(d,e,!1)},
fL(a1){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0=this
a0.l5(a1)
w=C.b([],x.B)
v=a0.a
u=v.c
v=v.d
t=a0.f
s=a0.r
r=s.w
r.toString
u=a0.d.agl(a0.b,t,r,v,a0.w,u)
v=new C.ec(u.a(),u.$ti.i("ec<1>"))
u=a1.b
q=x.a
while(v.q()){p=v.b
if(p instanceof C.ok){if(p.e){u.toString
o=a0.a
n=o.a
m=p.a
l=o.b
o=o.d
k=p.b
j=p.d
i=u.e
new D.fi(C.b([n+m,l+o-k-j,p.c,j],q)).eb(u.d,i)
j=new C.aZ(" re ")
i.cY(j.gp(0))
E.E.eR(i.a,i.b,j)
i.b=i.b+j.gp(0)}}else if(p instanceof C.wR)w.push(p)}u.OK(a0.e)
u.aVm()
if(t){h=s.goN(0).wU(a1)
for(v=w.length,s=s.b,g=0;g<w.length;w.length===v||(0,C.z)(w),++g){f=w[g]
t=f.e
e=h.P3(t)
q=a0.a
p=q.b
o=q.d
n=f.d
switch(f.f.a){case 0:d=f.a+q.a
break
case 1:d=f.a+q.a+(f.c-(e.d-e.a)*n)/2
break
case 2:d=f.a+q.a+(f.c-(e.d-e.a)*n)
break
default:d=null}u.OK(s)
u.aUv(h,n,t,d,p+o-f.b-e.f*r-n)}}}}
B.Zl.prototype={
K(d){var w,v,u=this,t=x.Y.a(d.c.h(0,C.cb(x.w)))
t.toString
w=u.Q
v=t.a.aTo(new D.jx(F.pe),new D.jx(F.wj),new D.jx(F.wk),new D.jx(F.wl),new D.jx(F.pe),w*0.2,1).bc(null)
return new D.hW(u.z,w,new B.a9Z(u.d,null,u.f,F.ot,u.as,v,0))}}
B.aQX.prototype={
G(){return"WrapAlignment."+this.b}}
B.aQY.prototype={
G(){return"WrapCrossAlignment."+this.b}}
B.Vw.prototype={}
B.a9l.prototype={
fA(d){this.a=d.a
this.b=d.b},
bx(d){var w=new B.a9l()
w.a=this.a
w.b=this.b
return w},
k(d){return C.I(this).k(0)+" first:"+this.a+" last:"+this.b}}
B.a9k.prototype={
gnn(){return!0},
gtm(){return this.z.b<this.b.length},
a4k(d){switch(0){case 0:return d.a.c}},
a43(d){switch(0){case 0:return d.a.d}},
aA5(d,e){switch(0){case 0:return new D.ds(d,e)}},
azC(d,e,f){var w=e-f
switch(0){case 0:return d?w:0}},
dw(b5,b6,b7){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2=this,b3=b2.b,b4=b3.length
if(b4===0||b2.z.a>=b4){b2.a=new D.em(0,0,E.j.an(0,b6.a,b6.b),E.j.an(0,b6.c,b6.d))
return}w=D.xM(b5)
switch(0){case 0:v=b6.b
u=new D.hs(0,v,0,1/0)
t=w===F.fl
break}s=C.b([],x.q)
r=C.x(x.l,x.S)
for(b4=b2.z,q=E.m.h2(b3,b4.a),p=q.length,o=b2.f,n=b2.w,m=0,l=0,k=0,j=0,i=0,h=0;h<q.length;q.length===p||(0,C.z)(q),++h){g=q[h]
g.dw(b5,u,!0)
f=b2.a4k(g)
f.toString
e=b2.a43(g)
e.toString
if(i>0&&k+o+f>v){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.Vw(k,j,i))
k=0
j=0
i=0}k+=f
if(i>0)k+=o
j=Math.max(j,e);++i
r.j(0,g,s.length)}if(i>0){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.Vw(k,j,i))}d=s.length
switch(0){case 0:q=b6.bj(new D.ds(m,l))
a0=q.a
a1=q.b
b2.a=new D.em(0,0,a0,a1)
break}Math.max(0,a1-l)
switch(0){case 0:break}a2=0+n
q=b4.a
b4.b=q
for(p=a1+0.01,a3=0+o,a4=q,a5=a1,a6=0;a6<d;++a6){a7=s[a6]
j=a7.b
Math.max(0,a0-a7.a)
switch(0){case 0:break}a8=t?a0:0
a9=a5-j
a5=a9
if(a5<-0.01||a5+j>p)break
for(q=E.m.h2(b3,a4),o=q.length,h=0;h<q.length;q.length===o||(0,C.z)(q),++h){g=q[h]
if(r.h(0,g)!==a6)break;++a4
b0=b2.a4k(g)
n=b2.a43(g)
n.toString
b1=b2.azC(!0,j,n)
if(t){b0.toString
a8-=b0}n=b2.aA5(a8,a5+b1)
f=g.a
g.a=new D.em(n.a,n.b,f.c,f.d)
if(t)a8-=a3
else{b0.toString
a8+=b0+a3}}a5-=a2
a5=a5
b4.b=a4}},
jE(d,e){return this.dw(d,e,!1)},
fL(d){var w,v,u,t,s,r=this
r.l5(d)
w=d.b
w.fw()
v=C.et()
u=r.a
t=u.a
u=u.b
v.dH(t,u,0,1)
w.r2(0,v)
for(u=r.z,u=E.m.c2(r.b,u.a,u.b),t=u.length,s=0;s<u.length;u.length===t||(0,C.z)(u),++s)u[s].fL(d)
w.pa(0)},
tR(d,e){var w=this.z
w.a=e.a
w.b=e.b
w.a=e.b},
fw(){return this.z}}
B.ajw.prototype={}
var z=a.updateTypes(["A<cI>(iV)","a7<bg>(+font,labels(bg,A<+code,name(h,h)>))"])
B.baz.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=x.p,o=C.b([],p)
for(w=J.au(this.a.b),v=this.b;w.q();){u=w.gI(w)
t=D.fK(B.akZ(u.b),q,D.hZ(q,q,q,q,q,q,v,q,q,F.c_,q,q,12,q,F.cs,q,!0,q,q,q,q),q,q)
s=u.a
r=s.length===13?E.q.ad(s,0,12):s
o.push(new G.Cw(H.hD,F.M0,H.ko,F.rc,H.l6,new G.y_(),C.b([t,B.blq(new C.Jh(!1),r,!0,50,100),D.fK(s,q,A.bk2,q,q)],p)))}return C.b([B.br6(o,20,20)],p)},
$S:z+0};(function installTearOffs(){var w=a._static_1
w(B,"bQy","bLn",1)})();(function inheritance(){var w=a.mixin,v=a.inheritMany,u=a.inherit
v(C.K,[B.lz,B.ams,B.O,B.amt,B.Vw])
u(B.a9Z,D.cI)
u(B.Zl,D.Ft)
v(C.pJ,[B.aQX,B.aQY])
u(B.a9l,D.Gs)
u(B.ajw,G.Nc)
u(B.a9k,B.ajw)
u(B.baz,C.iU)
w(B.ajw,D.fk)})()
C.pU(b.typeUniverse,JSON.parse('{"a9Z":{"cI":[]},"Zl":{"fk":[],"cI":[]},"a9k":{"fk":[],"cI":[]}}'))
var y={y:"ARABIC LIGATURE AIN WITH MEEM WITH ALEF MAKSURA",k:"ARABIC LIGATURE ALEF MAKSURA WITH SUPERSCRIPT ALEF",z:"ARABIC LIGATURE BISMILLAH AR-RAHMAN AR-RAHEEM",P:"ARABIC LIGATURE DAD WITH HAH WITH ALEF MAKSURA",h:"ARABIC LIGATURE GHAIN WITH MEEM WITH ALEF MAKSURA",Y:"ARABIC LIGATURE GHAIN WITH MEEM WITH MEEM",t:"ARABIC LIGATURE HAH WITH MEEM WITH ALEF MAKSURA",c:"ARABIC LIGATURE HEH WITH SUPERSCRIPT ALEF",s:"ARABIC LIGATURE JEEM WITH HAH WITH ALEF MAKSURA",_:"ARABIC LIGATURE JEEM WITH MEEM WITH ALEF MAKSURA",B:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA ABOVE",E:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA BELOW",N:"ARABIC LIGATURE LAM WITH ALEF WITH MADDA ABOVE",C:"ARABIC LIGATURE LAM WITH HAH WITH ALEF MAKSURA",d:"ARABIC LIGATURE NOON WITH HAH WITH ALEF MAKSURA",w:"ARABIC LIGATURE NOON WITH JEEM WITH ALEF MAKSURA",J:"ARABIC LIGATURE NOON WITH MEEM WITH ALEF MAKSURA",m:"ARABIC LIGATURE QALA USED AS KORANIC STOP SIGN",G:"ARABIC LIGATURE REH WITH SUPERSCRIPT ALEF",K:"ARABIC LIGATURE SALLA USED AS KORANIC STOP SIGN",l:"ARABIC LIGATURE SALLALLAHOU ALAYHE WASALLAM",i:"ARABIC LIGATURE SEEN WITH JEEM WITH ALEF MAKSURA",v:"ARABIC LIGATURE SEEN WITH KHAH WITH ALEF MAKSURA",F:"ARABIC LIGATURE SHADDA WITH DAMMA ISOLATED FORM",r:"ARABIC LIGATURE SHADDA WITH DAMMA MEDIAL FORM",H:"ARABIC LIGATURE SHADDA WITH DAMMATAN ISOLATED FORM",n:"ARABIC LIGATURE SHADDA WITH FATHA ISOLATED FORM",e:"ARABIC LIGATURE SHADDA WITH FATHA MEDIAL FORM",Q:"ARABIC LIGATURE SHADDA WITH KASRA ISOLATED FORM",T:"ARABIC LIGATURE SHADDA WITH KASRA MEDIAL FORM",x:"ARABIC LIGATURE SHADDA WITH KASRATAN ISOLATED FORM",p:"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF",b:"ARABIC LIGATURE SHEEN WITH MEEM WITH KHAH",f:"ARABIC LIGATURE SHEEN WITH MEEM WITH MEEM",g:"ARABIC LIGATURE TEH WITH JEEM WITH ALEF MAKSURA",L:"ARABIC LIGATURE TEH WITH KHAH WITH ALEF MAKSURA",u:"ARABIC LIGATURE TEH WITH MEEM WITH ALEF MAKSURA",I:"ARABIC LIGATURE THAL WITH SUPERSCRIPT ALEF",M:"ARABIC LIGATURE UIGHUR KIRGHIZ YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",A:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH AE",j:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF",R:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",O:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH E",V:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HAH",U:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HEH",q:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH JEEM",S:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH KHAH",o:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH MEEM",D:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH NOON",W:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH OE",a:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH REH",X:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH U",aK:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH WAW",cN:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YEH",aQ:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YU",Z:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ZAIN"}
var x=(function rtii(){var w=C.a5
return{o:w("c5<h,D>"),B:w("y<wR>"),s:w("y<h>"),p:w("y<cI>"),L:w("y<lz>"),q:w("y<Vw>"),t:w("y<t>"),a:w("y<ap>"),h:w("A<h>"),I:w("+font,labels(bg,A<+code,name(h,h)>)"),w:w("vK"),D:w("bg"),l:w("cI"),e:w("fv<h>"),S:w("t"),Y:w("vK?"),H:w("~")}})();(function constants(){var w=a.makeConstList
A.Md=new C.c5(E.c1,[],x.o)
A.Ww=new B.amt()
A.b5P=w(["\ufdfd","","",""],x.s)
A.a6q=new B.O(y.z,"\u0628\u0633\u0645 \u0627\u0644\u0644\u0647 \u0627\u0644\u0631\u062d\u0645\u0646 \u0627\u0644\u0631\u062d\u064a\u0645",A.b5P)
A.b5M=w(["\ufdfb","","",""],x.s)
A.a7r=new B.O("ARABIC LIGATURE JALLAJALALOUHOU","\u062c\u0644 \u062c\u0644\u0627\u0644\u0647",A.b5M)
A.b3G=w(["\ufdfa","","",""],x.s)
A.a5J=new B.O(y.l,"\u0635\u0644\u0649 \u0627\u0644\u0644\u0647 \u0639\u0644\u064a\u0647 \u0648\u0633\u0644\u0645",A.b3G)
A.aVy=w(["\ufdf2","","",""],x.s)
A.a5H=new B.O("ARABIC LIGATURE ALLAH","\u0627\u0644\u0644\u0647",A.aVy)
A.amg=w(["\ufdf3","","",""],x.s)
A.a5T=new B.O("ARABIC LIGATURE AKBAR","\u0623\u0643\u0628\u0631",A.amg)
A.aKz=w(["\ufdf7","","",""],x.s)
A.a9b=new B.O("ARABIC LIGATURE ALAYHE","\u0639\u0644\u064a\u0647",A.aKz)
A.b2s=w(["\ufdf4","","",""],x.s)
A.a7Q=new B.O("ARABIC LIGATURE MOHAMMAD","\u0645\u062d\u0645\u062f",A.b2s)
A.aZQ=w(["\ufdf6","","",""],x.s)
A.a7t=new B.O("ARABIC LIGATURE RASOUL","\u0631\u0633\u0648\u0644",A.aZQ)
A.a9A=w(["\ufdf5","","",""],x.s)
A.a6d=new B.O("ARABIC LIGATURE SALAM","\u0635\u0644\u0639\u0645",A.a9A)
A.aHk=w(["\ufdf9","","",""],x.s)
A.a7W=new B.O("ARABIC LIGATURE SALLA","\u0635\u0644\u0649",A.aHk)
A.aXB=w(["\ufdf8","","",""],x.s)
A.a5h=new B.O("ARABIC LIGATURE WASALLAM","\u0648\u0633\u0644\u0645",A.aXB)
A.b5I=w(["\ufdfc","","",""],x.s)
A.a5t=new B.O("RIAL SIGN","\u0631[\u06cc\u064a]\u0627\u0644",A.b5I)
A.aU7=w(["\ufcf7","","","\ufd13"],x.s)
A.a6i=new B.O("ARABIC LIGATURE AIN WITH ALEF MAKSURA","\u0639\u0649",A.aU7)
A.aYJ=w(["\ufc29","\ufcba","",""],x.s)
A.a5_=new B.O("ARABIC LIGATURE AIN WITH JEEM","\u0639\u062c",A.aYJ)
A.aYy=w(["","\ufdc4","","\ufd75"],x.s)
A.a8t=new B.O("ARABIC LIGATURE AIN WITH JEEM WITH MEEM","\u0639\u062c\u0645",A.aYy)
A.aUF=w(["\ufc2a","\ufcbb","",""],x.s)
A.a7h=new B.O("ARABIC LIGATURE AIN WITH MEEM","\u0639\u0645",A.aUF)
A.b4j=w(["","","","\ufd78"],x.s)
A.a76=new B.O(y.y,"\u0639\u0645\u0649",A.b4j)
A.aVK=w(["","\ufd77","","\ufd76"],x.s)
A.a7z=new B.O("ARABIC LIGATURE AIN WITH MEEM WITH MEEM","\u0639\u0645\u0645",A.aVK)
A.aX6=w(["","","","\ufdb6"],x.s)
A.a5c=new B.O("ARABIC LIGATURE AIN WITH MEEM WITH YEH","\u0639\u0645\u064a",A.aX6)
A.b_7=w(["\ufcf8","","","\ufd14"],x.s)
A.a56=new B.O("ARABIC LIGATURE AIN WITH YEH","\u0639\u064a",A.b_7)
A.ayM=w(["\ufc5d","","","\ufc90"],x.s)
A.a5V=new B.O(y.k,"\u0649\u0670",A.ayM)
A.b_v=w(["\ufd3d","","","\ufd3c"],x.s)
A.a7R=new B.O("ARABIC LIGATURE ALEF WITH FATHATAN","\u0627\u064b",A.b_v)
A.b4s=w(["\ufc09","","","\ufc6e"],x.s)
A.a90=new B.O("ARABIC LIGATURE BEH WITH ALEF MAKSURA","\u0628\u0649",A.b4s)
A.ayR=w(["\ufc06","\ufc9d","",""],x.s)
A.a6t=new B.O("ARABIC LIGATURE BEH WITH HAH","\u0628\u062d",A.ayR)
A.b1G=w(["","","","\ufdc2"],x.s)
A.a7F=new B.O("ARABIC LIGATURE BEH WITH HAH WITH YEH","\u0628\u062d\u064a",A.b1G)
A.b07=w(["","\ufca0","\ufce2",""],x.s)
A.a69=new B.O("ARABIC LIGATURE BEH WITH HEH","\u0628\u0647",A.b07)
A.b0q=w(["\ufc05","\ufc9c","",""],x.s)
A.a6e=new B.O("ARABIC LIGATURE BEH WITH JEEM","\u0628\u062c",A.b0q)
A.ayF=w(["\ufc07","\ufc9e","",""],x.s)
A.a5w=new B.O("ARABIC LIGATURE BEH WITH KHAH","\u0628\u062e",A.ayF)
A.aTO=w(["","","","\ufd9e"],x.s)
A.a7x=new B.O("ARABIC LIGATURE BEH WITH KHAH WITH YEH","\u0628\u062e\u064a",A.aTO)
A.aWX=w(["\ufc08","\ufc9f","\ufce1","\ufc6c"],x.s)
A.a51=new B.O("ARABIC LIGATURE BEH WITH MEEM","\u0628\u0645",A.aWX)
A.aZE=w(["","","","\ufc6d"],x.s)
A.a9t=new B.O("ARABIC LIGATURE BEH WITH NOON","\u0628\u0646",A.aZE)
A.b63=w(["","","","\ufc6a"],x.s)
A.a7k=new B.O("ARABIC LIGATURE BEH WITH REH","\u0628\u0631",A.b63)
A.aW0=w(["\ufc0a","","","\ufc6f"],x.s)
A.a7o=new B.O("ARABIC LIGATURE BEH WITH YEH","\u0628\u064a",A.aW0)
A.aXM=w(["","","","\ufc6b"],x.s)
A.a8Q=new B.O("ARABIC LIGATURE BEH WITH ZAIN","\u0628\u0632",A.aXM)
A.b4n=w(["\ufd07","","","\ufd23"],x.s)
A.a6V=new B.O("ARABIC LIGATURE DAD WITH ALEF MAKSURA","\u0636\u0649",A.b4n)
A.b1V=w(["\ufc23","\ufcb5","",""],x.s)
A.a5M=new B.O("ARABIC LIGATURE DAD WITH HAH","\u0636\u062d",A.b1V)
A.b5F=w(["","","","\ufd6e"],x.s)
A.a8i=new B.O(y.P,"\u0636\u062d\u0649",A.b5F)
A.aH5=w(["","","","\ufdab"],x.s)
A.a8K=new B.O("ARABIC LIGATURE DAD WITH HAH WITH YEH","\u0636\u062d\u064a",A.aH5)
A.aYt=w(["\ufc22","\ufcb4","",""],x.s)
A.a5Z=new B.O("ARABIC LIGATURE DAD WITH JEEM","\u0636\u062c",A.aYt)
A.a9E=w(["\ufc24","\ufcb6","",""],x.s)
A.a88=new B.O("ARABIC LIGATURE DAD WITH KHAH","\u0636\u062e",A.a9E)
A.aV3=w(["","\ufd70","","\ufd6f"],x.s)
A.a5i=new B.O("ARABIC LIGATURE DAD WITH KHAH WITH MEEM","\u0636\u062e\u0645",A.aV3)
A.aWs=w(["\ufc25","\ufcb7","",""],x.s)
A.a5k=new B.O("ARABIC LIGATURE DAD WITH MEEM","\u0636\u0645",A.aWs)
A.aPt=w(["\ufd10","","","\ufd2c"],x.s)
A.a8P=new B.O("ARABIC LIGATURE DAD WITH REH","\u0636\u0631",A.aPt)
A.aVp=w(["\ufd08","","","\ufd24"],x.s)
A.a99=new B.O("ARABIC LIGATURE DAD WITH YEH","\u0636\u064a",A.aVp)
A.aWn=w(["\ufc31","","","\ufc7c"],x.s)
A.a6J=new B.O("ARABIC LIGATURE FEH WITH ALEF MAKSURA","\u0641\u0649",A.aWn)
A.b51=w(["\ufc2e","\ufcbf","",""],x.s)
A.a8x=new B.O("ARABIC LIGATURE FEH WITH HAH","\u0641\u062d",A.b51)
A.aJc=w(["\ufc2d","\ufcbe","",""],x.s)
A.a6Z=new B.O("ARABIC LIGATURE FEH WITH JEEM","\u0641\u062c",A.aJc)
A.b_5=w(["\ufc2f","\ufcc0","",""],x.s)
A.a75=new B.O("ARABIC LIGATURE FEH WITH KHAH","\u0641\u062e",A.b_5)
A.b3P=w(["","\ufd7d","","\ufd7c"],x.s)
A.a8q=new B.O("ARABIC LIGATURE FEH WITH KHAH WITH MEEM","\u0641\u062e\u0645",A.b3P)
A.aYo=w(["\ufc30","\ufcc1","",""],x.s)
A.a7p=new B.O("ARABIC LIGATURE FEH WITH MEEM","\u0641\u0645",A.aYo)
A.aUm=w(["","","","\ufdc1"],x.s)
A.a6u=new B.O("ARABIC LIGATURE FEH WITH MEEM WITH YEH","\u0641\u0645\u064a",A.aUm)
A.b2l=w(["\ufc32","","","\ufc7d"],x.s)
A.a91=new B.O("ARABIC LIGATURE FEH WITH YEH","\u0641\u064a",A.b2l)
A.atb=w(["\ufcf9","","","\ufd15"],x.s)
A.a7V=new B.O("ARABIC LIGATURE GHAIN WITH ALEF MAKSURA","\u063a\u0649",A.atb)
A.aUj=w(["\ufc2b","\ufcbc","",""],x.s)
A.a8l=new B.O("ARABIC LIGATURE GHAIN WITH JEEM","\u063a\u062c",A.aUj)
A.aV0=w(["\ufc2c","\ufcbd","",""],x.s)
A.a8F=new B.O("ARABIC LIGATURE GHAIN WITH MEEM","\u063a\u0645",A.aV0)
A.aWU=w(["","","","\ufd7b"],x.s)
A.a63=new B.O(y.h,"\u063a\u0645\u0649",A.aWU)
A.aZg=w(["","","","\ufd79"],x.s)
A.a7n=new B.O(y.Y,"\u063a\u0645\u0645",A.aZg)
A.aED=w(["","","","\ufd7a"],x.s)
A.a9h=new B.O("ARABIC LIGATURE GHAIN WITH MEEM WITH YEH","\u063a\u0645\u064a",A.aED)
A.aW_=w(["\ufcfa","","","\ufd16"],x.s)
A.a77=new B.O("ARABIC LIGATURE GHAIN WITH YEH","\u063a\u064a",A.aW_)
A.aV5=w(["\ufcff","","","\ufd1b"],x.s)
A.a89=new B.O("ARABIC LIGATURE HAH WITH ALEF MAKSURA","\u062d\u0649",A.aV5)
A.aZ_=w(["\ufc17","\ufca9","",""],x.s)
A.a7g=new B.O("ARABIC LIGATURE HAH WITH JEEM","\u062d\u062c",A.aZ_)
A.aWH=w(["","","","\ufdbf"],x.s)
A.a74=new B.O("ARABIC LIGATURE HAH WITH JEEM WITH YEH","\u062d\u062c\u064a",A.aWH)
A.aXz=w(["\ufc18","\ufcaa","",""],x.s)
A.a6I=new B.O("ARABIC LIGATURE HAH WITH MEEM","\u062d\u0645",A.aXz)
A.b2z=w(["","","","\ufd5b"],x.s)
A.a6m=new B.O(y.t,"\u062d\u0645\u0649",A.b2z)
A.aY3=w(["","","","\ufd5a"],x.s)
A.a9j=new B.O("ARABIC LIGATURE HAH WITH MEEM WITH YEH","\u062d\u0645\u064a",A.aY3)
A.aYP=w(["\ufd00","","","\ufd1c"],x.s)
A.a8v=new B.O("ARABIC LIGATURE HAH WITH YEH","\u062d\u064a",A.aYP)
A.aVt=w(["\ufc53","","",""],x.s)
A.a8c=new B.O("ARABIC LIGATURE HEH WITH ALEF MAKSURA","\u0647\u0649",A.aVt)
A.aUu=w(["\ufc51","\ufcd7","",""],x.s)
A.a8T=new B.O("ARABIC LIGATURE HEH WITH JEEM","\u0647\u062c",A.aUu)
A.aJe=w(["\ufc52","\ufcd8","",""],x.s)
A.a5I=new B.O("ARABIC LIGATURE HEH WITH MEEM","\u0647\u0645",A.aJe)
A.aYu=w(["","\ufd93","",""],x.s)
A.a8N=new B.O("ARABIC LIGATURE HEH WITH MEEM WITH JEEM","\u0647\u0645\u062c",A.aYu)
A.b0f=w(["","\ufd94","",""],x.s)
A.a6w=new B.O("ARABIC LIGATURE HEH WITH MEEM WITH MEEM","\u0647\u0645\u0645",A.b0f)
A.aYc=w(["","\ufcd9","",""],x.s)
A.a7Y=new B.O(y.c,"\u0647\u0670",A.aYc)
A.am_=w(["\ufc54","","",""],x.s)
A.a87=new B.O("ARABIC LIGATURE HEH WITH YEH","\u0647\u064a",A.am_)
A.b5d=w(["\ufd01","","","\ufd1d"],x.s)
A.a5F=new B.O("ARABIC LIGATURE JEEM WITH ALEF MAKSURA","\u062c\u0649",A.b5d)
A.b5w=w(["\ufc15","\ufca7","",""],x.s)
A.a5B=new B.O("ARABIC LIGATURE JEEM WITH HAH","\u062c\u062d",A.b5w)
A.b5c=w(["","","","\ufda6"],x.s)
A.a8s=new B.O(y.s,"\u062c\u062d\u0649",A.b5c)
A.aTH=w(["","","","\ufdbe"],x.s)
A.a67=new B.O("ARABIC LIGATURE JEEM WITH HAH WITH YEH","\u062c\u062d\u064a",A.aTH)
A.aJ9=w(["\ufc16","\ufca8","",""],x.s)
A.a4X=new B.O("ARABIC LIGATURE JEEM WITH MEEM","\u062c\u0645",A.aJ9)
A.b1T=w(["","","","\ufda7"],x.s)
A.a5A=new B.O(y._,"\u062c\u0645\u0649",A.b1T)
A.aXE=w(["","\ufd59","","\ufd58"],x.s)
A.a52=new B.O("ARABIC LIGATURE JEEM WITH MEEM WITH HAH","\u062c\u0645\u062d",A.aXE)
A.b65=w(["","","","\ufda5"],x.s)
A.a5j=new B.O("ARABIC LIGATURE JEEM WITH MEEM WITH YEH","\u062c\u0645\u064a",A.b65)
A.b4M=w(["\ufd02","","","\ufd1e"],x.s)
A.a70=new B.O("ARABIC LIGATURE JEEM WITH YEH","\u062c\u064a",A.b4M)
A.b26=w(["\ufc37","","","\ufc80"],x.s)
A.a6K=new B.O("ARABIC LIGATURE KAF WITH ALEF","\u0643\u0627",A.b26)
A.aWO=w(["\ufc3d","","","\ufc83"],x.s)
A.a50=new B.O("ARABIC LIGATURE KAF WITH ALEF MAKSURA","\u0643\u0649",A.aWO)
A.aW4=w(["\ufc39","\ufcc5","",""],x.s)
A.a6p=new B.O("ARABIC LIGATURE KAF WITH HAH","\u0643\u062d",A.aW4)
A.aZA=w(["\ufc38","\ufcc4","",""],x.s)
A.a79=new B.O("ARABIC LIGATURE KAF WITH JEEM","\u0643\u062c",A.aZA)
A.aTW=w(["\ufc3a","\ufcc6","",""],x.s)
A.a6A=new B.O("ARABIC LIGATURE KAF WITH KHAH","\u0643\u062e",A.aTW)
A.aU6=w(["\ufc3b","\ufcc7","\ufceb","\ufc81"],x.s)
A.a6j=new B.O("ARABIC LIGATURE KAF WITH LAM","\u0643\u0644",A.aU6)
A.b4D=w(["\ufc3c","\ufcc8","\ufcec","\ufc82"],x.s)
A.a93=new B.O("ARABIC LIGATURE KAF WITH MEEM","\u0643\u0645",A.b4D)
A.b2p=w(["","\ufdc3","","\ufdbb"],x.s)
A.a8m=new B.O("ARABIC LIGATURE KAF WITH MEEM WITH MEEM","\u0643\u0645\u0645",A.b2p)
A.aV_=w(["","","","\ufdb7"],x.s)
A.a58=new B.O("ARABIC LIGATURE KAF WITH MEEM WITH YEH","\u0643\u0645\u064a",A.aV_)
A.b4a=w(["\ufc3e","","","\ufc84"],x.s)
A.a83=new B.O("ARABIC LIGATURE KAF WITH YEH","\u0643\u064a",A.b4a)
A.aHb=w(["\ufd03","","","\ufd1f"],x.s)
A.a8Y=new B.O("ARABIC LIGATURE KHAH WITH ALEF MAKSURA","\u062e\u0649",A.aHb)
A.aWC=w(["\ufc1a","","",""],x.s)
A.a5n=new B.O("ARABIC LIGATURE KHAH WITH HAH","\u062e\u062d",A.aWC)
A.b1K=w(["\ufc19","\ufcab","",""],x.s)
A.a8u=new B.O("ARABIC LIGATURE KHAH WITH JEEM","\u062e\u062c",A.b1K)
A.b1h=w(["\ufc1b","\ufcac","",""],x.s)
A.a62=new B.O("ARABIC LIGATURE KHAH WITH MEEM","\u062e\u0645",A.b1h)
A.b31=w(["\ufd04","","","\ufd20"],x.s)
A.a8O=new B.O("ARABIC LIGATURE KHAH WITH YEH","\u062e\u064a",A.b31)
A.aWK=w(["\ufefb","","","\ufefc"],x.s)
A.a8C=new B.O("ARABIC LIGATURE LAM WITH ALEF","\u0644\u0627",A.aWK)
A.b_H=w(["\ufc43","","","\ufc86"],x.s)
A.a5e=new B.O("ARABIC LIGATURE LAM WITH ALEF MAKSURA","\u0644\u0649",A.b_H)
A.aUJ=w(["\ufef7","","","\ufef8"],x.s)
A.a7K=new B.O(y.B,"\u0644\u0623",A.aUJ)
A.a9z=w(["\ufef9","","","\ufefa"],x.s)
A.a6f=new B.O(y.E,"\u0644\u0625",A.a9z)
A.b59=w(["\ufef5","","","\ufef6"],x.s)
A.a7X=new B.O(y.N,"\u0644\u0622",A.b59)
A.b_o=w(["\ufc40","\ufcca","",""],x.s)
A.a9_=new B.O("ARABIC LIGATURE LAM WITH HAH","\u0644\u062d",A.b_o)
A.aWc=w(["","","","\ufd82"],x.s)
A.a5s=new B.O(y.C,"\u0644\u062d\u0649",A.aWc)
A.asK=w(["","\ufdb5","","\ufd80"],x.s)
A.a5W=new B.O("ARABIC LIGATURE LAM WITH HAH WITH MEEM","\u0644\u062d\u0645",A.asK)
A.aUq=w(["","","","\ufd81"],x.s)
A.a7e=new B.O("ARABIC LIGATURE LAM WITH HAH WITH YEH","\u0644\u062d\u064a",A.aUq)
A.aX_=w(["","\ufccd","",""],x.s)
A.a5P=new B.O("ARABIC LIGATURE LAM WITH HEH","\u0644\u0647",A.aX_)
A.aZi=w(["\ufc3f","\ufcc9","",""],x.s)
A.a5N=new B.O("ARABIC LIGATURE LAM WITH JEEM","\u0644\u062c",A.aZi)
A.aZk=w(["","\ufd83","","\ufd84"],x.s)
A.a7w=new B.O("ARABIC LIGATURE LAM WITH JEEM WITH JEEM","\u0644\u062c\u062c",A.aZk)
A.b4z=w(["","\ufdba","","\ufdbc"],x.s)
A.a8h=new B.O("ARABIC LIGATURE LAM WITH JEEM WITH MEEM","\u0644\u062c\u0645",A.b4z)
A.aWQ=w(["","","","\ufdac"],x.s)
A.a5r=new B.O("ARABIC LIGATURE LAM WITH JEEM WITH YEH","\u0644\u062c\u064a",A.aWQ)
A.ame=w(["\ufc41","\ufccb","",""],x.s)
A.a6y=new B.O("ARABIC LIGATURE LAM WITH KHAH","\u0644\u062e",A.ame)
A.aWv=w(["","\ufd86","","\ufd85"],x.s)
A.a5L=new B.O("ARABIC LIGATURE LAM WITH KHAH WITH MEEM","\u0644\u062e\u0645",A.aWv)
A.aUH=w(["\ufc42","\ufccc","\ufced","\ufc85"],x.s)
A.a7l=new B.O("ARABIC LIGATURE LAM WITH MEEM","\u0644\u0645",A.aUH)
A.b4t=w(["","\ufd88","","\ufd87"],x.s)
A.a6r=new B.O("ARABIC LIGATURE LAM WITH MEEM WITH HAH","\u0644\u0645\u062d",A.b4t)
A.aVm=w(["","","","\ufdad"],x.s)
A.a61=new B.O("ARABIC LIGATURE LAM WITH MEEM WITH YEH","\u0644\u0645\u064a",A.aVm)
A.b40=w(["\ufc44","","","\ufc87"],x.s)
A.a60=new B.O("ARABIC LIGATURE LAM WITH YEH","\u0644\u064a",A.b40)
A.b3Z=w(["","","","\ufc88"],x.s)
A.a7H=new B.O("ARABIC LIGATURE MEEM WITH ALEF","\u0645\u0627",A.b3Z)
A.b3Y=w(["\ufc49","","",""],x.s)
A.a6g=new B.O("ARABIC LIGATURE MEEM WITH ALEF MAKSURA","\u0645\u0649",A.b3Y)
A.b5Z=w(["\ufc46","\ufccf","",""],x.s)
A.a8V=new B.O("ARABIC LIGATURE MEEM WITH HAH","\u0645\u062d",A.b5Z)
A.b3A=w(["","\ufd89","",""],x.s)
A.a6Y=new B.O("ARABIC LIGATURE MEEM WITH HAH WITH JEEM","\u0645\u062d\u062c",A.b3A)
A.b_N=w(["","\ufd8a","",""],x.s)
A.a80=new B.O("ARABIC LIGATURE MEEM WITH HAH WITH MEEM","\u0645\u062d\u0645",A.b_N)
A.b3I=w(["","","","\ufd8b"],x.s)
A.a6l=new B.O("ARABIC LIGATURE MEEM WITH HAH WITH YEH","\u0645\u062d\u064a",A.b3I)
A.aJ8=w(["\ufc45","\ufcce","",""],x.s)
A.a95=new B.O("ARABIC LIGATURE MEEM WITH JEEM","\u0645\u062c",A.aJ8)
A.b49=w(["","\ufd8c","",""],x.s)
A.a9l=new B.O("ARABIC LIGATURE MEEM WITH JEEM WITH HAH","\u0645\u062c\u062d",A.b49)
A.aVz=w(["","\ufd92","",""],x.s)
A.a9r=new B.O("ARABIC LIGATURE MEEM WITH JEEM WITH KHAH","\u0645\u062c\u062e",A.aVz)
A.aTI=w(["","\ufd8d","",""],x.s)
A.a7s=new B.O("ARABIC LIGATURE MEEM WITH JEEM WITH MEEM","\u0645\u062c\u0645",A.aTI)
A.aWq=w(["","","","\ufdc0"],x.s)
A.a8e=new B.O("ARABIC LIGATURE MEEM WITH JEEM WITH YEH","\u0645\u062c\u064a",A.aWq)
A.b56=w(["\ufc47","\ufcd0","",""],x.s)
A.a5D=new B.O("ARABIC LIGATURE MEEM WITH KHAH","\u0645\u062e",A.b56)
A.b22=w(["","\ufd8e","",""],x.s)
A.a5x=new B.O("ARABIC LIGATURE MEEM WITH KHAH WITH JEEM","\u0645\u062e\u062c",A.b22)
A.aPi=w(["","\ufd8f","",""],x.s)
A.a6c=new B.O("ARABIC LIGATURE MEEM WITH KHAH WITH MEEM","\u0645\u062e\u0645",A.aPi)
A.aWS=w(["","","","\ufdb9"],x.s)
A.a5y=new B.O("ARABIC LIGATURE MEEM WITH KHAH WITH YEH","\u0645\u062e\u064a",A.aWS)
A.aH6=w(["\ufc48","\ufcd1","","\ufc89"],x.s)
A.a8r=new B.O("ARABIC LIGATURE MEEM WITH MEEM","\u0645\u0645",A.aH6)
A.b_3=w(["","","","\ufdb1"],x.s)
A.a7Z=new B.O("ARABIC LIGATURE MEEM WITH MEEM WITH YEH","\u0645\u0645\u064a",A.b_3)
A.b3r=w(["\ufc4a","","",""],x.s)
A.a7G=new B.O("ARABIC LIGATURE MEEM WITH YEH","\u0645\u064a",A.b3r)
A.b1z=w(["\ufc4f","","","\ufc8e"],x.s)
A.a5f=new B.O("ARABIC LIGATURE NOON WITH ALEF MAKSURA","\u0646\u0649",A.b1z)
A.aXL=w(["\ufc4c","\ufcd3","",""],x.s)
A.a8A=new B.O("ARABIC LIGATURE NOON WITH HAH","\u0646\u062d",A.aXL)
A.b46=w(["","","","\ufd96"],x.s)
A.a5l=new B.O(y.d,"\u0646\u062d\u0649",A.b46)
A.asS=w(["","\ufd95","",""],x.s)
A.a9s=new B.O("ARABIC LIGATURE NOON WITH HAH WITH MEEM","\u0646\u062d\u0645",A.asS)
A.aWT=w(["","","","\ufdb3"],x.s)
A.a8B=new B.O("ARABIC LIGATURE NOON WITH HAH WITH YEH","\u0646\u062d\u064a",A.aWT)
A.b0g=w(["","\ufcd6","\ufcef",""],x.s)
A.a7U=new B.O("ARABIC LIGATURE NOON WITH HEH","\u0646\u0647",A.b0g)
A.aYB=w(["\ufc4b","\ufcd2","",""],x.s)
A.a5a=new B.O("ARABIC LIGATURE NOON WITH JEEM","\u0646\u062c",A.aYB)
A.b1p=w(["","","","\ufd99"],x.s)
A.a81=new B.O(y.w,"\u0646\u062c\u0649",A.b1p)
A.aYw=w(["","\ufdb8","","\ufdbd"],x.s)
A.a6C=new B.O("ARABIC LIGATURE NOON WITH JEEM WITH HAH","\u0646\u062c\u062d",A.aYw)
A.b5B=w(["","\ufd98","","\ufd97"],x.s)
A.a8y=new B.O("ARABIC LIGATURE NOON WITH JEEM WITH MEEM","\u0646\u062c\u0645",A.b5B)
A.b_x=w(["","","","\ufdc7"],x.s)
A.a6n=new B.O("ARABIC LIGATURE NOON WITH JEEM WITH YEH","\u0646\u062c\u064a",A.b_x)
A.b3n=w(["\ufc4d","\ufcd4","",""],x.s)
A.a94=new B.O("ARABIC LIGATURE NOON WITH KHAH","\u0646\u062e",A.b3n)
A.b2v=w(["\ufc4e","\ufcd5","\ufcee","\ufc8c"],x.s)
A.a7q=new B.O("ARABIC LIGATURE NOON WITH MEEM","\u0646\u0645",A.b2v)
A.b4I=w(["","","","\ufd9b"],x.s)
A.a92=new B.O(y.J,"\u0646\u0645\u0649",A.b4I)
A.b5W=w(["","","","\ufd9a"],x.s)
A.a6W=new B.O("ARABIC LIGATURE NOON WITH MEEM WITH YEH","\u0646\u0645\u064a",A.b5W)
A.aZ9=w(["","","","\ufc8d"],x.s)
A.a9a=new B.O("ARABIC LIGATURE NOON WITH NOON","\u0646\u0646",A.aZ9)
A.aZl=w(["","","","\ufc8a"],x.s)
A.a6B=new B.O("ARABIC LIGATURE NOON WITH REH","\u0646\u0631",A.aZl)
A.asM=w(["\ufc50","","","\ufc8f"],x.s)
A.a7i=new B.O("ARABIC LIGATURE NOON WITH YEH","\u0646\u064a",A.asM)
A.b4C=w(["","","","\ufc8b"],x.s)
A.a7L=new B.O("ARABIC LIGATURE NOON WITH ZAIN","\u0646\u0632",A.b4C)
A.b0i=w(["\ufc35","","","\ufc7e"],x.s)
A.a5o=new B.O("ARABIC LIGATURE QAF WITH ALEF MAKSURA","\u0642\u0649",A.b0i)
A.aWi=w(["\ufc33","\ufcc2","",""],x.s)
A.a97=new B.O("ARABIC LIGATURE QAF WITH HAH","\u0642\u062d",A.aWi)
A.aXq=w(["\ufc34","\ufcc3","",""],x.s)
A.a7T=new B.O("ARABIC LIGATURE QAF WITH MEEM","\u0642\u0645",A.aXq)
A.b1o=w(["","\ufdb4","","\ufd7e"],x.s)
A.a7N=new B.O("ARABIC LIGATURE QAF WITH MEEM WITH HAH","\u0642\u0645\u062d",A.b1o)
A.b66=w(["","","","\ufd7f"],x.s)
A.a6X=new B.O("ARABIC LIGATURE QAF WITH MEEM WITH MEEM","\u0642\u0645\u0645",A.b66)
A.b4e=w(["","","","\ufdb2"],x.s)
A.a5u=new B.O("ARABIC LIGATURE QAF WITH MEEM WITH YEH","\u0642\u0645\u064a",A.b4e)
A.aXh=w(["\ufc36","","","\ufc7f"],x.s)
A.a8Z=new B.O("ARABIC LIGATURE QAF WITH YEH","\u0642\u064a",A.aXh)
A.b1Z=w(["\ufdf1","","",""],x.s)
A.a7f=new B.O(y.m,"\u0642\u0644\u06d2",A.b1Z)
A.aUL=w(["\ufc5c","","",""],x.s)
A.a7M=new B.O(y.G,"\u0631\u0670",A.aUL)
A.aXJ=w(["\ufd05","","","\ufd21"],x.s)
A.a7_=new B.O("ARABIC LIGATURE SAD WITH ALEF MAKSURA","\u0635\u0649",A.aXJ)
A.aCw=w(["\ufc20","\ufcb1","",""],x.s)
A.a55=new B.O("ARABIC LIGATURE SAD WITH HAH","\u0635\u062d",A.aCw)
A.aQF=w(["","\ufd65","","\ufd64"],x.s)
A.a5E=new B.O("ARABIC LIGATURE SAD WITH HAH WITH HAH","\u0635\u062d\u062d",A.aQF)
A.aD6=w(["","","","\ufda9"],x.s)
A.a6E=new B.O("ARABIC LIGATURE SAD WITH HAH WITH YEH","\u0635\u062d\u064a",A.aD6)
A.b0e=w(["","\ufcb2","",""],x.s)
A.a6O=new B.O("ARABIC LIGATURE SAD WITH KHAH","\u0635\u062e",A.b0e)
A.b2b=w(["\ufc21","\ufcb3","",""],x.s)
A.a9g=new B.O("ARABIC LIGATURE SAD WITH MEEM","\u0635\u0645",A.b2b)
A.b2R=w(["","\ufdc5","","\ufd66"],x.s)
A.a7E=new B.O("ARABIC LIGATURE SAD WITH MEEM WITH MEEM","\u0635\u0645\u0645",A.b2R)
A.agt=w(["\ufd0f","","","\ufd2b"],x.s)
A.a96=new B.O("ARABIC LIGATURE SAD WITH REH","\u0635\u0631",A.agt)
A.aH9=w(["\ufd06","","","\ufd22"],x.s)
A.a7I=new B.O("ARABIC LIGATURE SAD WITH YEH","\u0635\u064a",A.aH9)
A.asQ=w(["\ufdf0","","",""],x.s)
A.a5G=new B.O(y.K,"\u0635\u0644\u06d2",A.asQ)
A.b5C=w(["\ufcfb","","","\ufd17"],x.s)
A.a7C=new B.O("ARABIC LIGATURE SEEN WITH ALEF MAKSURA","\u0633\u0649",A.b5C)
A.aU2=w(["\ufc1d","\ufcae","\ufd35",""],x.s)
A.a9m=new B.O("ARABIC LIGATURE SEEN WITH HAH","\u0633\u062d",A.aU2)
A.aYZ=w(["","\ufd5c","",""],x.s)
A.a8M=new B.O("ARABIC LIGATURE SEEN WITH HAH WITH JEEM","\u0633\u062d\u062c",A.aYZ)
A.b2w=w(["","\ufd31","\ufce8",""],x.s)
A.a8w=new B.O("ARABIC LIGATURE SEEN WITH HEH","\u0633\u0647",A.b2w)
A.b23=w(["\ufc1c","\ufcad","\ufd34",""],x.s)
A.a7b=new B.O("ARABIC LIGATURE SEEN WITH JEEM","\u0633\u062c",A.b23)
A.b5E=w(["","","","\ufd5e"],x.s)
A.a6v=new B.O(y.i,"\u0633\u062c\u0649",A.b5E)
A.b5H=w(["","\ufd5d","",""],x.s)
A.a6s=new B.O("ARABIC LIGATURE SEEN WITH JEEM WITH HAH","\u0633\u062c\u062d",A.b5H)
A.aZd=w(["\ufc1e","\ufcaf","\ufd36",""],x.s)
A.a8D=new B.O("ARABIC LIGATURE SEEN WITH KHAH","\u0633\u062e",A.aZd)
A.b_l=w(["","","","\ufda8"],x.s)
A.a5z=new B.O(y.v,"\u0633\u062e\u0649",A.b_l)
A.aEV=w(["","","","\ufdc6"],x.s)
A.a5b=new B.O("ARABIC LIGATURE SEEN WITH KHAH WITH YEH","\u0633\u062e\u064a",A.aEV)
A.b1B=w(["\ufc1f","\ufcb0","\ufce7",""],x.s)
A.a72=new B.O("ARABIC LIGATURE SEEN WITH MEEM","\u0633\u0645",A.b1B)
A.b0M=w(["","\ufd60","","\ufd5f"],x.s)
A.a5O=new B.O("ARABIC LIGATURE SEEN WITH MEEM WITH HAH","\u0633\u0645\u062d",A.b0M)
A.b1m=w(["","\ufd61","",""],x.s)
A.a6G=new B.O("ARABIC LIGATURE SEEN WITH MEEM WITH JEEM","\u0633\u0645\u062c",A.b1m)
A.a9P=w(["","\ufd63","","\ufd62"],x.s)
A.a64=new B.O("ARABIC LIGATURE SEEN WITH MEEM WITH MEEM","\u0633\u0645\u0645",A.a9P)
A.b2T=w(["\ufd0e","","","\ufd2a"],x.s)
A.a8o=new B.O("ARABIC LIGATURE SEEN WITH REH","\u0633\u0631",A.b2T)
A.b_t=w(["\ufcfc","","","\ufd18"],x.s)
A.a8j=new B.O("ARABIC LIGATURE SEEN WITH YEH","\u0633\u064a",A.b_t)
A.aXy=w(["\ufc5e","\ufc5e","\ufc5e","\ufc5e"],x.s)
A.a68=new B.O(y.H,"(?:\u064c\u0651|\u0651\u064c)",A.aXy)
A.aUv=w(["\ufc5f","\ufc5f","\ufc5f","\ufc5f"],x.s)
A.a8g=new B.O(y.x,"(?:\u064d\u0651|\u0651\u064d)",A.aUv)
A.aJD=w(["\ufc60","\ufc60","\ufc60","\ufc60"],x.s)
A.a4Z=new B.O(y.n,"(?:\u064e\u0651|\u0651\u064e)",A.aJD)
A.aHc=w(["\ufc61","\ufc61","\ufc61","\ufc61"],x.s)
A.a8X=new B.O(y.F,"(?:\u064f\u0651|\u0651\u064f)",A.aHc)
A.b1j=w(["\ufc62","\ufc62","\ufc62","\ufc62"],x.s)
A.a6P=new B.O(y.Q,"(?:\u0650\u0651|\u0651\u0650)",A.b1j)
A.b2S=w(["\ufc63","","",""],x.s)
A.a9d=new B.O(y.p,"(?:\u0651\u0670|\u0670\u0651)",A.b2S)
A.G4=w(["\ufcf2","\ufcf2","\ufcf2","\ufcf2"],x.s)
A.a5m=new B.O(y.e,"\u0640(?:\u064e\u0651|\u0651\u064e)",A.G4)
A.GG=w(["\ufcf3","\ufcf3","\ufcf3","\ufcf3"],x.s)
A.a6N=new B.O(y.r,"\u0640(?:\u064f\u0651|\u0651\u064f)",A.GG)
A.H5=w(["\ufcf4","\ufcf4","\ufcf4","\ufcf4"],x.s)
A.a8z=new B.O(y.T,"\u0640(?:\u0650\u0651|\u0651\u0650)",A.H5)
A.a6L=new B.O("ARABIC LIGATURE SHADDA WITH FATHA","\u0640(?:\u064e\u0651|\u0651\u064e)",A.G4)
A.a6H=new B.O("ARABIC LIGATURE SHADDA WITH DAMMA","\u0640(?:\u064f\u0651|\u0651\u064f)",A.GG)
A.a5X=new B.O("ARABIC LIGATURE SHADDA WITH KASRA","\u0640(?:\u0650\u0651|\u0651\u0650)",A.H5)
A.b3D=w(["\ufcfd","","","\ufd19"],x.s)
A.a7y=new B.O("ARABIC LIGATURE SHEEN WITH ALEF MAKSURA","\u0634\u0649",A.b3D)
A.aYj=w(["\ufd0a","\ufd2e","\ufd38","\ufd26"],x.s)
A.a5v=new B.O("ARABIC LIGATURE SHEEN WITH HAH","\u0634\u062d",A.aYj)
A.aYK=w(["","\ufd68","","\ufd67"],x.s)
A.a7v=new B.O("ARABIC LIGATURE SHEEN WITH HAH WITH MEEM","\u0634\u062d\u0645",A.aYK)
A.aUK=w(["","","","\ufdaa"],x.s)
A.a82=new B.O("ARABIC LIGATURE SHEEN WITH HAH WITH YEH","\u0634\u062d\u064a",A.aUK)
A.aU8=w(["","\ufd32","\ufcea",""],x.s)
A.a85=new B.O("ARABIC LIGATURE SHEEN WITH HEH","\u0634\u0647",A.aU8)
A.b3N=w(["\ufd09","\ufd2d","\ufd37","\ufd25"],x.s)
A.a6_=new B.O("ARABIC LIGATURE SHEEN WITH JEEM","\u0634\u062c",A.b3N)
A.aVU=w(["","","","\ufd69"],x.s)
A.a8G=new B.O("ARABIC LIGATURE SHEEN WITH JEEM WITH YEH","\u0634\u062c\u064a",A.aVU)
A.aVT=w(["\ufd0b","\ufd2f","\ufd39","\ufd27"],x.s)
A.a5q=new B.O("ARABIC LIGATURE SHEEN WITH KHAH","\u0634\u062e",A.aVT)
A.aDB=w(["\ufd0c","\ufd30","\ufce9","\ufd28"],x.s)
A.a5S=new B.O("ARABIC LIGATURE SHEEN WITH MEEM","\u0634\u0645",A.aDB)
A.aX5=w(["","\ufd6b","","\ufd6a"],x.s)
A.a7u=new B.O(y.b,"\u0634\u0645\u062e",A.aX5)
A.b69=w(["","\ufd6d","","\ufd6c"],x.s)
A.a71=new B.O(y.f,"\u0634\u0645\u0645",A.b69)
A.aXC=w(["\ufd0d","","","\ufd29"],x.s)
A.a8_=new B.O("ARABIC LIGATURE SHEEN WITH REH","\u0634\u0631",A.aXC)
A.aZp=w(["\ufcfe","","","\ufd1a"],x.s)
A.a6Q=new B.O("ARABIC LIGATURE SHEEN WITH YEH","\u0634\u064a",A.aZp)
A.b1f=w(["\ufcf5","","","\ufd11"],x.s)
A.a7S=new B.O("ARABIC LIGATURE TAH WITH ALEF MAKSURA","\u0637\u0649",A.b1f)
A.b4N=w(["\ufc26","\ufcb8","",""],x.s)
A.a7O=new B.O("ARABIC LIGATURE TAH WITH HAH","\u0637\u062d",A.b4N)
A.aZc=w(["\ufc27","\ufd33","\ufd3a",""],x.s)
A.a6o=new B.O("ARABIC LIGATURE TAH WITH MEEM","\u0637\u0645",A.aZc)
A.b3R=w(["","\ufd72","","\ufd71"],x.s)
A.a5p=new B.O("ARABIC LIGATURE TAH WITH MEEM WITH HAH","\u0637\u0645\u062d",A.b3R)
A.b3y=w(["","\ufd73","",""],x.s)
A.a8J=new B.O("ARABIC LIGATURE TAH WITH MEEM WITH MEEM","\u0637\u0645\u0645",A.b3y)
A.aPj=w(["","","","\ufd74"],x.s)
A.a4Y=new B.O("ARABIC LIGATURE TAH WITH MEEM WITH YEH","\u0637\u0645\u064a",A.aPj)
A.at9=w(["\ufcf6","","","\ufd12"],x.s)
A.a7J=new B.O("ARABIC LIGATURE TAH WITH YEH","\u0637\u064a",A.at9)
A.amd=w(["\ufc0f","","","\ufc74"],x.s)
A.a7A=new B.O("ARABIC LIGATURE TEH WITH ALEF MAKSURA","\u062a\u0649",A.amd)
A.b_B=w(["\ufc0c","\ufca2","",""],x.s)
A.a7c=new B.O("ARABIC LIGATURE TEH WITH HAH","\u062a\u062d",A.b_B)
A.b1J=w(["","\ufd52","","\ufd51"],x.s)
A.a84=new B.O("ARABIC LIGATURE TEH WITH HAH WITH JEEM","\u062a\u062d\u062c",A.b1J)
A.aGW=w(["","\ufd53","",""],x.s)
A.a9o=new B.O("ARABIC LIGATURE TEH WITH HAH WITH MEEM","\u062a\u062d\u0645",A.aGW)
A.b1l=w(["","\ufca5","\ufce4",""],x.s)
A.a9i=new B.O("ARABIC LIGATURE TEH WITH HEH","\u062a\u0647",A.b1l)
A.aVY=w(["\ufc0b","\ufca1","",""],x.s)
A.a6x=new B.O("ARABIC LIGATURE TEH WITH JEEM","\u062a\u062c",A.aVY)
A.b3p=w(["","","","\ufda0"],x.s)
A.a5U=new B.O(y.g,"\u062a\u062c\u0649",A.b3p)
A.aXG=w(["","\ufd50","",""],x.s)
A.a5K=new B.O("ARABIC LIGATURE TEH WITH JEEM WITH MEEM","\u062a\u062c\u0645",A.aXG)
A.aVS=w(["","","","\ufd9f"],x.s)
A.a8U=new B.O("ARABIC LIGATURE TEH WITH JEEM WITH YEH","\u062a\u062c\u064a",A.aVS)
A.ayJ=w(["\ufc0d","\ufca3","",""],x.s)
A.a8d=new B.O("ARABIC LIGATURE TEH WITH KHAH","\u062a\u062e",A.ayJ)
A.b3v=w(["","","","\ufda2"],x.s)
A.a65=new B.O(y.L,"\u062a\u062e\u0649",A.b3v)
A.b5r=w(["","\ufd54","",""],x.s)
A.a6F=new B.O("ARABIC LIGATURE TEH WITH KHAH WITH MEEM","\u062a\u062e\u0645",A.b5r)
A.aXO=w(["","","","\ufda1"],x.s)
A.a6b=new B.O("ARABIC LIGATURE TEH WITH KHAH WITH YEH","\u062a\u062e\u064a",A.aXO)
A.b4O=w(["\ufc0e","\ufca4","\ufce3","\ufc72"],x.s)
A.a9c=new B.O("ARABIC LIGATURE TEH WITH MEEM","\u062a\u0645",A.b4O)
A.b5k=w(["","","","\ufda4"],x.s)
A.a5R=new B.O(y.u,"\u062a\u0645\u0649",A.b5k)
A.aH_=w(["","\ufd56","",""],x.s)
A.a86=new B.O("ARABIC LIGATURE TEH WITH MEEM WITH HAH","\u062a\u0645\u062d",A.aH_)
A.b_4=w(["","\ufd55","",""],x.s)
A.a8n=new B.O("ARABIC LIGATURE TEH WITH MEEM WITH JEEM","\u062a\u0645\u062c",A.b_4)
A.b3U=w(["","\ufd57","",""],x.s)
A.a7B=new B.O("ARABIC LIGATURE TEH WITH MEEM WITH KHAH","\u062a\u0645\u062e",A.b3U)
A.aYH=w(["","","","\ufda3"],x.s)
A.a9e=new B.O("ARABIC LIGATURE TEH WITH MEEM WITH YEH","\u062a\u0645\u064a",A.aYH)
A.b_T=w(["","","","\ufc73"],x.s)
A.a78=new B.O("ARABIC LIGATURE TEH WITH NOON","\u062a\u0646",A.b_T)
A.b25=w(["","","","\ufc70"],x.s)
A.a8k=new B.O("ARABIC LIGATURE TEH WITH REH","\u062a\u0631",A.b25)
A.b0k=w(["\ufc10","","","\ufc75"],x.s)
A.a98=new B.O("ARABIC LIGATURE TEH WITH YEH","\u062a\u064a",A.b0k)
A.b_a=w(["","","","\ufc71"],x.s)
A.a9p=new B.O("ARABIC LIGATURE TEH WITH ZAIN","\u062a\u0632",A.b_a)
A.b1F=w(["\ufc5b","","",""],x.s)
A.a6h=new B.O(y.I,"\u0630\u0670",A.b1F)
A.aN3=w(["\ufc13","","","\ufc7a"],x.s)
A.a53=new B.O("ARABIC LIGATURE THEH WITH ALEF MAKSURA","\u062b\u0649",A.aN3)
A.aWa=w(["","","\ufce6",""],x.s)
A.a7j=new B.O("ARABIC LIGATURE THEH WITH HEH","\u062b\u0647",A.aWa)
A.aWz=w(["\ufc11","","",""],x.s)
A.a8H=new B.O("ARABIC LIGATURE THEH WITH JEEM","\u062b\u062c",A.aWz)
A.aFB=w(["\ufc12","\ufca6","\ufce5","\ufc78"],x.s)
A.a9q=new B.O("ARABIC LIGATURE THEH WITH MEEM","\u062b\u0645",A.aFB)
A.b42=w(["","","","\ufc79"],x.s)
A.a8L=new B.O("ARABIC LIGATURE THEH WITH NOON","\u062b\u0646",A.b42)
A.aXg=w(["","","","\ufc76"],x.s)
A.a9f=new B.O("ARABIC LIGATURE THEH WITH REH","\u062b\u0631",A.aXg)
A.b28=w(["\ufc14","","","\ufc7b"],x.s)
A.a9n=new B.O("ARABIC LIGATURE THEH WITH YEH","\u062b\u064a",A.b28)
A.b2H=w(["","","","\ufc77"],x.s)
A.a6R=new B.O("ARABIC LIGATURE THEH WITH ZAIN","\u062b\u0632",A.b2H)
A.b5_=w(["\ufbf9","\ufbfb","","\ufbfa"],x.s)
A.a66=new B.O(y.M,"\u0626\u0649",A.b5_)
A.aUY=w(["\ufc59","","","\ufc95"],x.s)
A.a6D=new B.O("ARABIC LIGATURE YEH WITH ALEF MAKSURA","\u064a\u0649",A.aUY)
A.b1H=w(["\ufc56","\ufcdb","",""],x.s)
A.a8R=new B.O("ARABIC LIGATURE YEH WITH HAH","\u064a\u062d",A.b1H)
A.aZ4=w(["","","","\ufdae"],x.s)
A.a8I=new B.O("ARABIC LIGATURE YEH WITH HAH WITH YEH","\u064a\u062d\u064a",A.aZ4)
A.b4R=w(["\ufbec","","","\ufbed"],x.s)
A.a54=new B.O(y.A,"\u0626\u06d5",A.b4R)
A.b60=w(["\ufbea","","","\ufbeb"],x.s)
A.a8S=new B.O(y.j,"\u0626\u0627",A.b60)
A.b4h=w(["\ufc03","","","\ufc68"],x.s)
A.a8f=new B.O(y.R,"\u0626\u0649",A.b4h)
A.asO=w(["\ufbf6","\ufbf8","","\ufbf7"],x.s)
A.a5d=new B.O(y.O,"\u0626\u06d0",A.asO)
A.aYb=w(["\ufc01","\ufc98","",""],x.s)
A.a8a=new B.O(y.V,"\u0626\u062d",A.aYb)
A.b3z=w(["","\ufc9b","\ufce0",""],x.s)
A.a7P=new B.O(y.U,"\u0626\u0647",A.b3z)
A.b0t=w(["\ufc00","\ufc97","",""],x.s)
A.a7m=new B.O(y.q,"\u0626\u062c",A.b0t)
A.b5h=w(["","\ufc99","",""],x.s)
A.a9k=new B.O(y.S,"\u0626\u062e",A.b5h)
A.b5y=w(["\ufc02","\ufc9a","\ufcdf","\ufc66"],x.s)
A.a8E=new B.O(y.o,"\u0626\u0645",A.b5y)
A.b_b=w(["","","","\ufc67"],x.s)
A.a6U=new B.O(y.D,"\u0626\u0646",A.b_b)
A.b1t=w(["\ufbf2","","","\ufbf3"],x.s)
A.a6S=new B.O(y.W,"\u0626\u06c6",A.b1t)
A.aEX=w(["","","","\ufc64"],x.s)
A.a8p=new B.O(y.a,"\u0626\u0631",A.aEX)
A.aWZ=w(["\ufbf0","","","\ufbf1"],x.s)
A.a73=new B.O(y.X,"\u0626\u06c7",A.aWZ)
A.aVg=w(["\ufbee","","","\ufbef"],x.s)
A.a8b=new B.O(y.aK,"\u0626\u0648",A.aVg)
A.aEY=w(["\ufc04","","","\ufc69"],x.s)
A.a6k=new B.O(y.cN,"\u0626\u064a",A.aEY)
A.b39=w(["\ufbf4","","","\ufbf5"],x.s)
A.a5Y=new B.O(y.aQ,"\u0626\u06c8",A.b39)
A.b27=w(["","","","\ufc65"],x.s)
A.a7d=new B.O(y.Z,"\u0626\u0632",A.b27)
A.b3m=w(["","\ufcde","\ufcf1",""],x.s)
A.a7D=new B.O("ARABIC LIGATURE YEH WITH HEH","\u064a\u0647",A.b3m)
A.b4r=w(["\ufc55","\ufcda","",""],x.s)
A.a7a=new B.O("ARABIC LIGATURE YEH WITH JEEM","\u064a\u062c",A.b4r)
A.b4Z=w(["","","","\ufdaf"],x.s)
A.a5g=new B.O("ARABIC LIGATURE YEH WITH JEEM WITH YEH","\u064a\u062c\u064a",A.b4Z)
A.b_G=w(["\ufc57","\ufcdc","",""],x.s)
A.a5Q=new B.O("ARABIC LIGATURE YEH WITH KHAH","\u064a\u062e",A.b_G)
A.aZ2=w(["\ufc58","\ufcdd","\ufcf0","\ufc93"],x.s)
A.a59=new B.O("ARABIC LIGATURE YEH WITH MEEM","\u064a\u0645",A.aZ2)
A.b4V=w(["","\ufd9d","","\ufd9c"],x.s)
A.a6z=new B.O("ARABIC LIGATURE YEH WITH MEEM WITH MEEM","\u064a\u0645\u0645",A.b4V)
A.alY=w(["","","","\ufdb0"],x.s)
A.a8W=new B.O("ARABIC LIGATURE YEH WITH MEEM WITH YEH","\u064a\u0645\u064a",A.alY)
A.b3_=w(["","","","\ufc94"],x.s)
A.a6T=new B.O("ARABIC LIGATURE YEH WITH NOON","\u064a\u0646",A.b3_)
A.aWL=w(["","","","\ufc91"],x.s)
A.a6a=new B.O("ARABIC LIGATURE YEH WITH REH","\u064a\u0631",A.aWL)
A.b3u=w(["\ufc5a","","","\ufc96"],x.s)
A.a57=new B.O("ARABIC LIGATURE YEH WITH YEH","\u064a\u064a",A.b3u)
A.b4w=w(["","","","\ufc92"],x.s)
A.a5C=new B.O("ARABIC LIGATURE YEH WITH ZAIN","\u064a\u0632",A.b4w)
A.aYe=w(["\ufc28","\ufcb9","\ufd3b",""],x.s)
A.a6M=new B.O("ARABIC LIGATURE ZAH WITH MEEM","\u0638\u0645",A.aYe)
A.aXb=w([A.a6q,A.a7r,A.a5J,A.a5H,A.a5T,A.a9b,A.a7Q,A.a7t,A.a6d,A.a7W,A.a5h,A.a5t,A.a6i,A.a5_,A.a8t,A.a7h,A.a76,A.a7z,A.a5c,A.a56,A.a5V,A.a7R,A.a90,A.a6t,A.a7F,A.a69,A.a6e,A.a5w,A.a7x,A.a51,A.a9t,A.a7k,A.a7o,A.a8Q,A.a6V,A.a5M,A.a8i,A.a8K,A.a5Z,A.a88,A.a5i,A.a5k,A.a8P,A.a99,A.a6J,A.a8x,A.a6Z,A.a75,A.a8q,A.a7p,A.a6u,A.a91,A.a7V,A.a8l,A.a8F,A.a63,A.a7n,A.a9h,A.a77,A.a89,A.a7g,A.a74,A.a6I,A.a6m,A.a9j,A.a8v,A.a8c,A.a8T,A.a5I,A.a8N,A.a6w,A.a7Y,A.a87,A.a5F,A.a5B,A.a8s,A.a67,A.a4X,A.a5A,A.a52,A.a5j,A.a70,A.a6K,A.a50,A.a6p,A.a79,A.a6A,A.a6j,A.a93,A.a8m,A.a58,A.a83,A.a8Y,A.a5n,A.a8u,A.a62,A.a8O,A.a8C,A.a5e,A.a7K,A.a6f,A.a7X,A.a9_,A.a5s,A.a5W,A.a7e,A.a5P,A.a5N,A.a7w,A.a8h,A.a5r,A.a6y,A.a5L,A.a7l,A.a6r,A.a61,A.a60,A.a7H,A.a6g,A.a8V,A.a6Y,A.a80,A.a6l,A.a95,A.a9l,A.a9r,A.a7s,A.a8e,A.a5D,A.a5x,A.a6c,A.a5y,A.a8r,A.a7Z,A.a7G,A.a5f,A.a8A,A.a5l,A.a9s,A.a8B,A.a7U,A.a5a,A.a81,A.a6C,A.a8y,A.a6n,A.a94,A.a7q,A.a92,A.a6W,A.a9a,A.a6B,A.a7i,A.a7L,A.a5o,A.a97,A.a7T,A.a7N,A.a6X,A.a5u,A.a8Z,A.a7f,A.a7M,A.a7_,A.a55,A.a5E,A.a6E,A.a6O,A.a9g,A.a7E,A.a96,A.a7I,A.a5G,A.a7C,A.a9m,A.a8M,A.a8w,A.a7b,A.a6v,A.a6s,A.a8D,A.a5z,A.a5b,A.a72,A.a5O,A.a6G,A.a64,A.a8o,A.a8j,A.a68,A.a8g,A.a4Z,A.a8X,A.a6P,A.a9d,A.a5m,A.a6N,A.a8z,A.a6L,A.a6H,A.a5X,A.a7y,A.a5v,A.a7v,A.a82,A.a85,A.a6_,A.a8G,A.a5q,A.a5S,A.a7u,A.a71,A.a8_,A.a6Q,A.a7S,A.a7O,A.a6o,A.a5p,A.a8J,A.a4Y,A.a7J,A.a7A,A.a7c,A.a84,A.a9o,A.a9i,A.a6x,A.a5U,A.a5K,A.a8U,A.a8d,A.a65,A.a6F,A.a6b,A.a9c,A.a5R,A.a86,A.a8n,A.a7B,A.a9e,A.a78,A.a8k,A.a98,A.a9p,A.a6h,A.a53,A.a7j,A.a8H,A.a9q,A.a8L,A.a9f,A.a9n,A.a6R,A.a66,A.a6D,A.a8R,A.a8I,A.a54,A.a8S,A.a8f,A.a5d,A.a8a,A.a7P,A.a7m,A.a9k,A.a8E,A.a6U,A.a6S,A.a8p,A.a73,A.a8b,A.a6k,A.a5Y,A.a7d,A.a7D,A.a7a,A.a5g,A.a5Q,A.a59,A.a6z,A.a8W,A.a6T,A.a6a,A.a57,A.a5C,A.a6M],C.a5("y<O>"))
A.b97={"\u0621":0,"\u0622":1,"\u0623":2,"\u0624":3,"\u0625":4,"\u0626":5,"\u0627":6,"\u0628":7,"\u0629":8,"\u062a":9,"\u062b":10,"\u062c":11,"\u062d":12,"\u062e":13,"\u062f":14,"\u0630":15,"\u0631":16,"\u0632":17,"\u0633":18,"\u0634":19,"\u0635":20,"\u0636":21,"\u0637":22,"\u0638":23,"\u0639":24,"\u063a":25,"\u0640":26,"\u0641":27,"\u0642":28,"\u0643":29,"\u0644":30,"\u0645":31,"\u0646":32,"\u0647":33,"\u0648":34,"\u0649":35,"\u064a":36,"\u0671":37,"\u0677":38,"\u0679":39,"\u067a":40,"\u067b":41,"\u067e":42,"\u067f":43,"\u0680":44,"\u0683":45,"\u0684":46,"\u0686":47,"\u0687":48,"\u0688":49,"\u068c":50,"\u068d":51,"\u068e":52,"\u0691":53,"\u0698":54,"\u06a4":55,"\u06a6":56,"\u06a9":57,"\u06ad":58,"\u06af":59,"\u06b1":60,"\u06b3":61,"\u06ba":62,"\u06bb":63,"\u06be":64,"\u06c0":65,"\u06c1":66,"\u06c5":67,"\u06c6":68,"\u06c7":69,"\u06c8":70,"\u06c9":71,"\u06cb":72,"\u06cc":73,"\u06d0":74,"\u06d2":75,"\u06d3":76,"\u200d":77}
A.aZI=w(["\ufe80","","",""],x.s)
A.aYR=w(["\ufe81","","","\ufe82"],x.s)
A.aTL=w(["\ufe83","","","\ufe84"],x.s)
A.ayH=w(["\ufe85","","","\ufe86"],x.s)
A.aYv=w(["\ufe87","","","\ufe88"],x.s)
A.b5S=w(["\ufe89","\ufe8b","\ufe8c","\ufe8a"],x.s)
A.aUG=w(["\ufe8d","","","\ufe8e"],x.s)
A.b0S=w(["\ufe8f","\ufe91","\ufe92","\ufe90"],x.s)
A.aYf=w(["\ufe93","","","\ufe94"],x.s)
A.b52=w(["\ufe95","\ufe97","\ufe98","\ufe96"],x.s)
A.aVv=w(["\ufe99","\ufe9b","\ufe9c","\ufe9a"],x.s)
A.b1e=w(["\ufe9d","\ufe9f","\ufea0","\ufe9e"],x.s)
A.b4b=w(["\ufea1","\ufea3","\ufea4","\ufea2"],x.s)
A.aZP=w(["\ufea5","\ufea7","\ufea8","\ufea6"],x.s)
A.aY5=w(["\ufea9","","","\ufeaa"],x.s)
A.aZf=w(["\ufeab","","","\ufeac"],x.s)
A.aXS=w(["\ufead","","","\ufeae"],x.s)
A.b3s=w(["\ufeaf","","","\ufeb0"],x.s)
A.b34=w(["\ufeb1","\ufeb3","\ufeb4","\ufeb2"],x.s)
A.b1q=w(["\ufeb5","\ufeb7","\ufeb8","\ufeb6"],x.s)
A.aTK=w(["\ufeb9","\ufebb","\ufebc","\ufeba"],x.s)
A.at5=w(["\ufebd","\ufebf","\ufec0","\ufebe"],x.s)
A.aXV=w(["\ufec1","\ufec3","\ufec4","\ufec2"],x.s)
A.aTT=w(["\ufec5","\ufec7","\ufec8","\ufec6"],x.s)
A.b5Y=w(["\ufec9","\ufecb","\ufecc","\ufeca"],x.s)
A.b2t=w(["\ufecd","\ufecf","\ufed0","\ufece"],x.s)
A.b3k=w(["\u0640","\u0640","\u0640","\u0640"],x.s)
A.alX=w(["\ufed1","\ufed3","\ufed4","\ufed2"],x.s)
A.b4P=w(["\ufed5","\ufed7","\ufed8","\ufed6"],x.s)
A.b_w=w(["\ufed9","\ufedb","\ufedc","\ufeda"],x.s)
A.aQC=w(["\ufedd","\ufedf","\ufee0","\ufede"],x.s)
A.aVI=w(["\ufee1","\ufee3","\ufee4","\ufee2"],x.s)
A.b1s=w(["\ufee5","\ufee7","\ufee8","\ufee6"],x.s)
A.b3c=w(["\ufee9","\ufeeb","\ufeec","\ufeea"],x.s)
A.b4x=w(["\ufeed","","","\ufeee"],x.s)
A.aZW=w(["\ufeef","\ufbe8","\ufbe9","\ufef0"],x.s)
A.aTG=w(["\ufef1","\ufef3","\ufef4","\ufef2"],x.s)
A.aYW=w(["\ufb50","","","\ufb51"],x.s)
A.b0V=w(["\ufbdd","","",""],x.s)
A.b2x=w(["\ufb66","\ufb68","\ufb69","\ufb67"],x.s)
A.b2V=w(["\ufb5e","\ufb60","\ufb61","\ufb5f"],x.s)
A.b6h=w(["\ufb52","\ufb54","\ufb55","\ufb53"],x.s)
A.b2h=w(["\ufb56","\ufb58","\ufb59","\ufb57"],x.s)
A.aWh=w(["\ufb62","\ufb64","\ufb65","\ufb63"],x.s)
A.b04=w(["\ufb5a","\ufb5c","\ufb5d","\ufb5b"],x.s)
A.aXZ=w(["\ufb76","\ufb78","\ufb79","\ufb77"],x.s)
A.b4S=w(["\ufb72","\ufb74","\ufb75","\ufb73"],x.s)
A.aYx=w(["\ufb7a","\ufb7c","\ufb7d","\ufb7b"],x.s)
A.b4J=w(["\ufb7e","\ufb80","\ufb81","\ufb7f"],x.s)
A.aTJ=w(["\ufb88","","","\ufb89"],x.s)
A.b00=w(["\ufb84","","","\ufb85"],x.s)
A.b50=w(["\ufb82","","","\ufb83"],x.s)
A.aXd=w(["\ufb86","","","\ufb87"],x.s)
A.b3i=w(["\ufb8c","","","\ufb8d"],x.s)
A.b6i=w(["\ufb8a","","","\ufb8b"],x.s)
A.b4E=w(["\ufb6a","\ufb6c","\ufb6d","\ufb6b"],x.s)
A.aTE=w(["\ufb6e","\ufb70","\ufb71","\ufb6f"],x.s)
A.ayI=w(["\ufb8e","\ufb90","\ufb91","\ufb8f"],x.s)
A.b1u=w(["\ufbd3","\ufbd5","\ufbd6","\ufbd4"],x.s)
A.aZq=w(["\ufb92","\ufb94","\ufb95","\ufb93"],x.s)
A.b1L=w(["\ufb9a","\ufb9c","\ufb9d","\ufb9b"],x.s)
A.b_n=w(["\ufb96","\ufb98","\ufb99","\ufb97"],x.s)
A.aUI=w(["\ufb9e","","","\ufb9f"],x.s)
A.b36=w(["\ufba0","\ufba2","\ufba3","\ufba1"],x.s)
A.b1S=w(["\ufbaa","\ufbac","\ufbad","\ufbab"],x.s)
A.aYm=w(["\ufba4","","","\ufba5"],x.s)
A.aWW=w(["\ufba6","\ufba8","\ufba9","\ufba7"],x.s)
A.aZL=w(["\ufbe0","","","\ufbe1"],x.s)
A.aZU=w(["\ufbd9","","","\ufbda"],x.s)
A.b_Q=w(["\ufbd7","","","\ufbd8"],x.s)
A.aiL=w(["\ufbdb","","","\ufbdc"],x.s)
A.b3S=w(["\ufbe2","","","\ufbe3"],x.s)
A.b5U=w(["\ufbde","","","\ufbdf"],x.s)
A.aX9=w(["\ufbfc","\ufbfe","\ufbff","\ufbfd"],x.s)
A.b__=w(["\ufbe4","\ufbe6","\ufbe7","\ufbe5"],x.s)
A.aVZ=w(["\ufbae","","","\ufbaf"],x.s)
A.aYF=w(["\ufbb0","","","\ufbb1"],x.s)
A.asN=w(["\u200d","\u200d","\u200d","\u200d"],x.s)
A.io=new C.c5(A.b97,[A.aZI,A.aYR,A.aTL,A.ayH,A.aYv,A.b5S,A.aUG,A.b0S,A.aYf,A.b52,A.aVv,A.b1e,A.b4b,A.aZP,A.aY5,A.aZf,A.aXS,A.b3s,A.b34,A.b1q,A.aTK,A.at5,A.aXV,A.aTT,A.b5Y,A.b2t,A.b3k,A.alX,A.b4P,A.b_w,A.aQC,A.aVI,A.b1s,A.b3c,A.b4x,A.aZW,A.aTG,A.aYW,A.b0V,A.b2x,A.b2V,A.b6h,A.b2h,A.aWh,A.b04,A.aXZ,A.b4S,A.aYx,A.b4J,A.aTJ,A.b00,A.b50,A.aXd,A.b3i,A.b6i,A.b4E,A.aTE,A.ayI,A.b1u,A.aZq,A.b1L,A.b_n,A.aUI,A.b36,A.b1S,A.aYm,A.aWW,A.aZL,A.aZU,A.b_Q,A.aiL,A.b3S,A.b5U,A.aX9,A.b__,A.aVZ,A.aYF,A.asN],C.a5("c5<h,A<h>>"))
A.b9h={[y.z]:0,"ARABIC LIGATURE JALLAJALALOUHOU":1,[y.l]:2,"ARABIC LIGATURE ALLAH":3,"ARABIC LIGATURE AKBAR":4,"ARABIC LIGATURE ALAYHE":5,"ARABIC LIGATURE MOHAMMAD":6,"ARABIC LIGATURE RASOUL":7,"ARABIC LIGATURE SALAM":8,"ARABIC LIGATURE SALLA":9,"ARABIC LIGATURE WASALLAM":10,"RIAL SIGN":11,"ARABIC LIGATURE LAM WITH ALEF":12,[y.B]:13,[y.E]:14,[y.N]:15,"ARABIC LIGATURE AIN WITH ALEF MAKSURA":16,"ARABIC LIGATURE AIN WITH JEEM":17,"ARABIC LIGATURE AIN WITH JEEM WITH MEEM":18,"ARABIC LIGATURE AIN WITH MEEM":19,[y.y]:20,"ARABIC LIGATURE AIN WITH MEEM WITH MEEM":21,"ARABIC LIGATURE AIN WITH MEEM WITH YEH":22,"ARABIC LIGATURE AIN WITH YEH":23,[y.k]:24,"ARABIC LIGATURE ALEF WITH FATHATAN":25,"ARABIC LIGATURE BEH WITH ALEF MAKSURA":26,"ARABIC LIGATURE BEH WITH HAH":27,"ARABIC LIGATURE BEH WITH HAH WITH YEH":28,"ARABIC LIGATURE BEH WITH HEH":29,"ARABIC LIGATURE BEH WITH JEEM":30,"ARABIC LIGATURE BEH WITH KHAH":31,"ARABIC LIGATURE BEH WITH KHAH WITH YEH":32,"ARABIC LIGATURE BEH WITH MEEM":33,"ARABIC LIGATURE BEH WITH NOON":34,"ARABIC LIGATURE BEH WITH REH":35,"ARABIC LIGATURE BEH WITH YEH":36,"ARABIC LIGATURE BEH WITH ZAIN":37,"ARABIC LIGATURE DAD WITH ALEF MAKSURA":38,"ARABIC LIGATURE DAD WITH HAH":39,[y.P]:40,"ARABIC LIGATURE DAD WITH HAH WITH YEH":41,"ARABIC LIGATURE DAD WITH JEEM":42,"ARABIC LIGATURE DAD WITH KHAH":43,"ARABIC LIGATURE DAD WITH KHAH WITH MEEM":44,"ARABIC LIGATURE DAD WITH MEEM":45,"ARABIC LIGATURE DAD WITH REH":46,"ARABIC LIGATURE DAD WITH YEH":47,"ARABIC LIGATURE FEH WITH ALEF MAKSURA":48,"ARABIC LIGATURE FEH WITH HAH":49,"ARABIC LIGATURE FEH WITH JEEM":50,"ARABIC LIGATURE FEH WITH KHAH":51,"ARABIC LIGATURE FEH WITH KHAH WITH MEEM":52,"ARABIC LIGATURE FEH WITH MEEM":53,"ARABIC LIGATURE FEH WITH MEEM WITH YEH":54,"ARABIC LIGATURE FEH WITH YEH":55,"ARABIC LIGATURE GHAIN WITH ALEF MAKSURA":56,"ARABIC LIGATURE GHAIN WITH JEEM":57,"ARABIC LIGATURE GHAIN WITH MEEM":58,[y.h]:59,[y.Y]:60,"ARABIC LIGATURE GHAIN WITH MEEM WITH YEH":61,"ARABIC LIGATURE GHAIN WITH YEH":62,"ARABIC LIGATURE HAH WITH ALEF MAKSURA":63,"ARABIC LIGATURE HAH WITH JEEM":64,"ARABIC LIGATURE HAH WITH JEEM WITH YEH":65,"ARABIC LIGATURE HAH WITH MEEM":66,[y.t]:67,"ARABIC LIGATURE HAH WITH MEEM WITH YEH":68,"ARABIC LIGATURE HAH WITH YEH":69,"ARABIC LIGATURE HEH WITH ALEF MAKSURA":70,"ARABIC LIGATURE HEH WITH JEEM":71,"ARABIC LIGATURE HEH WITH MEEM":72,"ARABIC LIGATURE HEH WITH MEEM WITH JEEM":73,"ARABIC LIGATURE HEH WITH MEEM WITH MEEM":74,[y.c]:75,"ARABIC LIGATURE HEH WITH YEH":76,"ARABIC LIGATURE JEEM WITH ALEF MAKSURA":77,"ARABIC LIGATURE JEEM WITH HAH":78,[y.s]:79,"ARABIC LIGATURE JEEM WITH HAH WITH YEH":80,"ARABIC LIGATURE JEEM WITH MEEM":81,[y._]:82,"ARABIC LIGATURE JEEM WITH MEEM WITH HAH":83,"ARABIC LIGATURE JEEM WITH MEEM WITH YEH":84,"ARABIC LIGATURE JEEM WITH YEH":85,"ARABIC LIGATURE KAF WITH ALEF":86,"ARABIC LIGATURE KAF WITH ALEF MAKSURA":87,"ARABIC LIGATURE KAF WITH HAH":88,"ARABIC LIGATURE KAF WITH JEEM":89,"ARABIC LIGATURE KAF WITH KHAH":90,"ARABIC LIGATURE KAF WITH LAM":91,"ARABIC LIGATURE KAF WITH MEEM":92,"ARABIC LIGATURE KAF WITH MEEM WITH MEEM":93,"ARABIC LIGATURE KAF WITH MEEM WITH YEH":94,"ARABIC LIGATURE KAF WITH YEH":95,"ARABIC LIGATURE KHAH WITH ALEF MAKSURA":96,"ARABIC LIGATURE KHAH WITH HAH":97,"ARABIC LIGATURE KHAH WITH JEEM":98,"ARABIC LIGATURE KHAH WITH MEEM":99,"ARABIC LIGATURE KHAH WITH YEH":100,"ARABIC LIGATURE LAM WITH ALEF MAKSURA":101,"ARABIC LIGATURE LAM WITH HAH":102,[y.C]:103,"ARABIC LIGATURE LAM WITH HAH WITH MEEM":104,"ARABIC LIGATURE LAM WITH HAH WITH YEH":105,"ARABIC LIGATURE LAM WITH HEH":106,"ARABIC LIGATURE LAM WITH JEEM":107,"ARABIC LIGATURE LAM WITH JEEM WITH JEEM":108,"ARABIC LIGATURE LAM WITH JEEM WITH MEEM":109,"ARABIC LIGATURE LAM WITH JEEM WITH YEH":110,"ARABIC LIGATURE LAM WITH KHAH":111,"ARABIC LIGATURE LAM WITH KHAH WITH MEEM":112,"ARABIC LIGATURE LAM WITH MEEM":113,"ARABIC LIGATURE LAM WITH MEEM WITH HAH":114,"ARABIC LIGATURE LAM WITH MEEM WITH YEH":115,"ARABIC LIGATURE LAM WITH YEH":116,"ARABIC LIGATURE MEEM WITH ALEF":117,"ARABIC LIGATURE MEEM WITH ALEF MAKSURA":118,"ARABIC LIGATURE MEEM WITH HAH":119,"ARABIC LIGATURE MEEM WITH HAH WITH JEEM":120,"ARABIC LIGATURE MEEM WITH HAH WITH MEEM":121,"ARABIC LIGATURE MEEM WITH HAH WITH YEH":122,"ARABIC LIGATURE MEEM WITH JEEM":123,"ARABIC LIGATURE MEEM WITH JEEM WITH HAH":124,"ARABIC LIGATURE MEEM WITH JEEM WITH KHAH":125,"ARABIC LIGATURE MEEM WITH JEEM WITH MEEM":126,"ARABIC LIGATURE MEEM WITH JEEM WITH YEH":127,"ARABIC LIGATURE MEEM WITH KHAH":128,"ARABIC LIGATURE MEEM WITH KHAH WITH JEEM":129,"ARABIC LIGATURE MEEM WITH KHAH WITH MEEM":130,"ARABIC LIGATURE MEEM WITH KHAH WITH YEH":131,"ARABIC LIGATURE MEEM WITH MEEM":132,"ARABIC LIGATURE MEEM WITH MEEM WITH YEH":133,"ARABIC LIGATURE MEEM WITH YEH":134,"ARABIC LIGATURE NOON WITH ALEF MAKSURA":135,"ARABIC LIGATURE NOON WITH HAH":136,[y.d]:137,"ARABIC LIGATURE NOON WITH HAH WITH MEEM":138,"ARABIC LIGATURE NOON WITH HAH WITH YEH":139,"ARABIC LIGATURE NOON WITH HEH":140,"ARABIC LIGATURE NOON WITH JEEM":141,[y.w]:142,"ARABIC LIGATURE NOON WITH JEEM WITH HAH":143,"ARABIC LIGATURE NOON WITH JEEM WITH MEEM":144,"ARABIC LIGATURE NOON WITH JEEM WITH YEH":145,"ARABIC LIGATURE NOON WITH KHAH":146,"ARABIC LIGATURE NOON WITH MEEM":147,[y.J]:148,"ARABIC LIGATURE NOON WITH MEEM WITH YEH":149,"ARABIC LIGATURE NOON WITH NOON":150,"ARABIC LIGATURE NOON WITH REH":151,"ARABIC LIGATURE NOON WITH YEH":152,"ARABIC LIGATURE NOON WITH ZAIN":153,"ARABIC LIGATURE QAF WITH ALEF MAKSURA":154,"ARABIC LIGATURE QAF WITH HAH":155,"ARABIC LIGATURE QAF WITH MEEM":156,"ARABIC LIGATURE QAF WITH MEEM WITH HAH":157,"ARABIC LIGATURE QAF WITH MEEM WITH MEEM":158,"ARABIC LIGATURE QAF WITH MEEM WITH YEH":159,"ARABIC LIGATURE QAF WITH YEH":160,[y.m]:161,[y.G]:162,"ARABIC LIGATURE SAD WITH ALEF MAKSURA":163,"ARABIC LIGATURE SAD WITH HAH":164,"ARABIC LIGATURE SAD WITH HAH WITH HAH":165,"ARABIC LIGATURE SAD WITH HAH WITH YEH":166,"ARABIC LIGATURE SAD WITH KHAH":167,"ARABIC LIGATURE SAD WITH MEEM":168,"ARABIC LIGATURE SAD WITH MEEM WITH MEEM":169,"ARABIC LIGATURE SAD WITH REH":170,"ARABIC LIGATURE SAD WITH YEH":171,[y.K]:172,"ARABIC LIGATURE SEEN WITH ALEF MAKSURA":173,"ARABIC LIGATURE SEEN WITH HAH":174,"ARABIC LIGATURE SEEN WITH HAH WITH JEEM":175,"ARABIC LIGATURE SEEN WITH HEH":176,"ARABIC LIGATURE SEEN WITH JEEM":177,[y.i]:178,"ARABIC LIGATURE SEEN WITH JEEM WITH HAH":179,"ARABIC LIGATURE SEEN WITH KHAH":180,[y.v]:181,"ARABIC LIGATURE SEEN WITH KHAH WITH YEH":182,"ARABIC LIGATURE SEEN WITH MEEM":183,"ARABIC LIGATURE SEEN WITH MEEM WITH HAH":184,"ARABIC LIGATURE SEEN WITH MEEM WITH JEEM":185,"ARABIC LIGATURE SEEN WITH MEEM WITH MEEM":186,"ARABIC LIGATURE SEEN WITH REH":187,"ARABIC LIGATURE SEEN WITH YEH":188,"ARABIC LIGATURE SHADDA WITH DAMMA":189,[y.F]:190,[y.r]:191,[y.H]:192,"ARABIC LIGATURE SHADDA WITH FATHA":193,[y.n]:194,[y.e]:195,"ARABIC LIGATURE SHADDA WITH KASRA":196,[y.Q]:197,[y.T]:198,[y.x]:199,[y.p]:200,"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF ISOLATED FORM":201,"ARABIC LIGATURE SHEEN WITH ALEF MAKSURA":202,"ARABIC LIGATURE SHEEN WITH HAH":203,"ARABIC LIGATURE SHEEN WITH HAH WITH MEEM":204,"ARABIC LIGATURE SHEEN WITH HAH WITH YEH":205,"ARABIC LIGATURE SHEEN WITH HEH":206,"ARABIC LIGATURE SHEEN WITH JEEM":207,"ARABIC LIGATURE SHEEN WITH JEEM WITH YEH":208,"ARABIC LIGATURE SHEEN WITH KHAH":209,"ARABIC LIGATURE SHEEN WITH MEEM":210,[y.b]:211,[y.f]:212,"ARABIC LIGATURE SHEEN WITH REH":213,"ARABIC LIGATURE SHEEN WITH YEH":214,"ARABIC LIGATURE TAH WITH ALEF MAKSURA":215,"ARABIC LIGATURE TAH WITH HAH":216,"ARABIC LIGATURE TAH WITH MEEM":217,"ARABIC LIGATURE TAH WITH MEEM WITH HAH":218,"ARABIC LIGATURE TAH WITH MEEM WITH MEEM":219,"ARABIC LIGATURE TAH WITH MEEM WITH YEH":220,"ARABIC LIGATURE TAH WITH YEH":221,"ARABIC LIGATURE TEH WITH ALEF MAKSURA":222,"ARABIC LIGATURE TEH WITH HAH":223,"ARABIC LIGATURE TEH WITH HAH WITH JEEM":224,"ARABIC LIGATURE TEH WITH HAH WITH MEEM":225,"ARABIC LIGATURE TEH WITH HEH":226,"ARABIC LIGATURE TEH WITH JEEM":227,[y.g]:228,"ARABIC LIGATURE TEH WITH JEEM WITH MEEM":229,"ARABIC LIGATURE TEH WITH JEEM WITH YEH":230,"ARABIC LIGATURE TEH WITH KHAH":231,[y.L]:232,"ARABIC LIGATURE TEH WITH KHAH WITH MEEM":233,"ARABIC LIGATURE TEH WITH KHAH WITH YEH":234,"ARABIC LIGATURE TEH WITH MEEM":235,[y.u]:236,"ARABIC LIGATURE TEH WITH MEEM WITH HAH":237,"ARABIC LIGATURE TEH WITH MEEM WITH JEEM":238,"ARABIC LIGATURE TEH WITH MEEM WITH KHAH":239,"ARABIC LIGATURE TEH WITH MEEM WITH YEH":240,"ARABIC LIGATURE TEH WITH NOON":241,"ARABIC LIGATURE TEH WITH REH":242,"ARABIC LIGATURE TEH WITH YEH":243,"ARABIC LIGATURE TEH WITH ZAIN":244,[y.I]:245,"ARABIC LIGATURE THEH WITH ALEF MAKSURA":246,"ARABIC LIGATURE THEH WITH HEH":247,"ARABIC LIGATURE THEH WITH JEEM":248,"ARABIC LIGATURE THEH WITH MEEM":249,"ARABIC LIGATURE THEH WITH NOON":250,"ARABIC LIGATURE THEH WITH REH":251,"ARABIC LIGATURE THEH WITH YEH":252,"ARABIC LIGATURE THEH WITH ZAIN":253,[y.M]:254,"ARABIC LIGATURE YEH WITH ALEF MAKSURA":255,"ARABIC LIGATURE YEH WITH HAH":256,"ARABIC LIGATURE YEH WITH HAH WITH YEH":257,[y.A]:258,[y.j]:259,[y.R]:260,[y.O]:261,[y.V]:262,[y.U]:263,[y.q]:264,[y.S]:265,[y.o]:266,[y.D]:267,[y.W]:268,[y.a]:269,[y.X]:270,[y.aK]:271,[y.cN]:272,[y.aQ]:273,[y.Z]:274,"ARABIC LIGATURE YEH WITH HEH":275,"ARABIC LIGATURE YEH WITH JEEM":276,"ARABIC LIGATURE YEH WITH JEEM WITH YEH":277,"ARABIC LIGATURE YEH WITH KHAH":278,"ARABIC LIGATURE YEH WITH MEEM":279,"ARABIC LIGATURE YEH WITH MEEM WITH MEEM":280,"ARABIC LIGATURE YEH WITH MEEM WITH YEH":281,"ARABIC LIGATURE YEH WITH NOON":282,"ARABIC LIGATURE YEH WITH REH":283,"ARABIC LIGATURE YEH WITH YEH":284,"ARABIC LIGATURE YEH WITH ZAIN":285,"ARABIC LIGATURE ZAH WITH MEEM":286}
A.Mg=new C.c5(A.b9h,[!1,!1,!1,!0,!1,!1,!1,!1,!1,!1,!1,!1,!0,!0,!0,!0,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1],x.o)
A.bk2=new D.FV(!0,null,null,null,null,null,F.c_,10,null,null,null,null,null,null,null,null,null,null,null,null)
A.bvh=new B.aQX(0,"start")
A.bvi=new B.aQY(0,"start")})();(function lazyInitializers(){var w=a.lazyFinal
w($,"bSm","bjT",()=>C.bL("[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06dc\u06df-\u06e8\u06ea-\u06ed\u08d4-\u08e1\u08d4-\u08ed\u08e3-\u08ff]",!0,!0))})()};
(a=>{a["URT9tH7V8s9WKCw9eWWm8u4AnUY="]=a.current})($__dart_deferred_initializers__);