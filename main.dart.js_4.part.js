((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,C,E,D,F,B={
biS(d){return new C.fz(B.bIK(d),x.e)},
bIK(d){return function(){var w=d
var v=0,u=1,t=[],s,r
return function $async$biS(e,f,g){if(f===1){t.push(g)
v=u}for(;;)switch(v){case 0:s=w.length,r=0
case 2:if(!(r<s)){v=4
break}v=5
return e.b=w[r],1
case 5:case 3:++r
v=2
break
case 4:return 0
case 1:return e.c=t.at(-1),3}}}},
lD:function lD(d,e){this.a=d
this.b=e},
amZ:function amZ(){this.d=this.c=null},
Q:function Q(d,e,f){this.a=d
this.b=e
this.c=f},
an_:function an_(){},
bmM(d,e,f,g,h){return new B.ZM(e,d,h,g,f)},
aaq:function aaq(d,e,f,g,h,i,j){var _=this
_.b=d
_.c=e
_.d=f
_.e=g
_.f=h
_.r=i
_.w=j
_.a=null},
ZM:function ZM(d,e,f,g,h){var _=this
_.d=d
_.f=e
_.z=f
_.Q=g
_.as=h
_.a=_.b=null},
bsu(d,e,f){return new B.a9M(f,e,new B.a9N(),d)},
aS_:function aS_(d,e){this.a=d
this.b=e},
aS0:function aS0(d,e){this.a=d
this.b=e},
VW:function VW(d,e,f){this.a=d
this.b=e
this.c=f},
a9N:function a9N(){this.b=this.a=0},
a9M:function a9M(d,e,f,g){var _=this
_.f=d
_.w=e
_.z=f
_.b=g
_.a=null},
ak_:function ak_(){},
alu(d){var w,v,u
try{w=new B.amZ().b2P(d)
v=C.eX(B.bRB(w),0,null)
return v}catch(u){return d}},
BS(d){var w=0,v=C.r(x.H),u,t,s,r,q
var $async$BS=C.n(function(e,f){if(e===1)return C.o(f,v)
for(;;)switch(w){case 0:if(d.length===0){w=1
break}t=D
s=C
r=B.bRY()
q=C
w=5
return C.d(D.alx(),$async$BS)
case 5:w=4
return C.d(s.IN(r,new q.ag2(f,d),null,x.I,x.D),$async$BS)
case 4:w=3
return C.d(t.alA(f),$async$BS)
case 3:case 1:return C.p(u,v)}})
return C.q($async$BS,v)},
bMO(d){var w=C.qg(d.a),v=D.a0J()
v.Dj(D.a3Z(new B.bbV(d,new D.w1(w,null)),null,20,null,F.iP))
return v.h1(0)},
bbV:function bbV(d,e){this.a=d
this.b=e},
bQ6(d,e){var w
if(!e.a6(0,d))return!1
w=e.h(0,d)
return w[3].length!==0||w[2].length!==0},
bQ5(d,e){var w
if(!e.a6(0,d))return!1
w=e.h(0,d)
return w[1].length!==0||w[2].length!==0},
bQ7(d,e){if(!e.a6(0,d))return!1
return e.h(0,d)[2].length!==0},
bRB(d){var w,v,u,t,s,r=D.bmP(d).a,q=C.b([],x.t)
for(w=r.length,v=0;v<r.length;r.length===w||(0,C.z)(r),++v){u=r[v]
t=u.c
s=C.b(t.slice(0),C.a0(t))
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
B.lD.prototype={}
B.amZ.prototype={
aFM(){var w,v,u,t,s=this
if(s.c!=null)return
w=C.b([],x.s)
s.d=C.w(x.S,x.h)
for(v=0,u=0;u<286;++u){t=A.aXE[u]
if(A.WQ.aYZ(t.a)){w.push("("+t.b+")")
s.d.j(0,v,t.c);++v}}if(w.length!==0)s.c=C.bN(E.m.bt(w,"|"),!0,!0)},
aAH(d){var w=this.d
if(w==null)return null
return w.h(0,d)},
b2P(a3){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2=this
if(a3.length===0)return""
w=C.b([],x.L)
for(v=0;v<B.biS(a3).gp(0);++v){u=B.biS(a3).bR(0,v)
t=$.bld()
if(t.b.test(u))continue
if(!A.iq.a6(0,u))w.push(new B.lD(u,-1))
else if(w.length===0)w.push(new B.lD(u,0))
else{s=E.m.gai(w)
if(s.b===-1)w.push(new B.lD(u,0))
else if(!B.bQ6(u,A.iq))w.push(new B.lD(u,0))
else{t=s.a
if(!B.bQ5(t,A.iq))w.push(new B.lD(u,0))
else if(s.b===3&&!B.bQ7(t,A.iq))w.push(new B.lD(u,0))
else if(s.b===0){s.b=1
w.push(new B.lD(u,3))}else{s.b=2
w.push(new B.lD(u,3))}}}t=w.length
t=t>1&&w[t-2].a==="\u200d"
if(t)E.m.ef(w,w.length-2)}if(w.length!==0&&E.m.gai(w).a==="\u200d")w.pop()
a2.aFM()
if(a2.c!=null){t=$.bld()
r=C.e4(a3,t,"")
t=a2.c.vu(0,r)
q=C.F(t,C.m(t).i("u.E"))
for(t=C.a0(q).i("c6<1>"),p=new C.c6(q,t),p=new C.b4(p,p.gp(0),t.i("b4<ab.E>")),t=t.i("ab.E");p.q();){o=p.d
o=(o==null?t.a(o):o).b
m=o.length-1
l=0
for(;;){if(!(l<m)){n=-1
break}k=l+1
if(o[k]!=null){n=l
break}l=k}if(n===-1)continue
j=a2.aAH(n)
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
w[i]=new B.lD(o,-1)
for(d=i+1;d<h;++d)w[d]=new B.lD("",-1)}}a0=new C.de("")
for(v=0;v<w.length;++v){a1=w[v]
t=a1.a
if(t.length!==0){p=a1.b
if(p===-1||p===255)a0.a+=t
else if(A.iq.a6(0,t)){t=A.iq.h(0,t)[a1.b]
a0.a+=t}else a0.a+=t}}t=a0.a
return t.charCodeAt(0)==0?t:t}}
B.Q.prototype={}
B.an_.prototype={
aYZ(d){var w
if(A.Mp.a6(0,d)){w=A.Mp.h(0,d)
w.toString
return w}if(A.Ms.a6(0,d)){w=A.Ms.h(0,d)
w.toString
return w}return!1}}
B.aaq.prototype={
dB(d,e,f){this.a=new D.eq(0,0,E.i.ao(1/0,e.a,e.b),E.i.ao(1/0,e.c,e.d))},
jK(d,e){return this.dB(d,e,!1)},
fN(a1){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0=this
a0.lb(a1)
w=C.b([],x.B)
v=a0.a
u=v.c
v=v.d
t=a0.f
s=a0.r
r=s.w
r.toString
u=a0.d.agR(a0.b,t,r,v,a0.w,u)
v=new C.ei(u.a(),u.$ti.i("ei<1>"))
u=a1.b
q=x.a
while(v.q()){p=v.b
if(p instanceof C.or){if(p.e){u.toString
o=a0.a
n=o.a
m=p.a
l=o.b
o=o.d
k=p.b
j=p.d
i=u.e
new D.fl(C.b([n+m,l+o-k-j,p.c,j],q)).ed(u.d,i)
j=new C.b0(" re ")
i.d2(j.gp(0))
E.E.eS(i.a,i.b,j)
i.b=i.b+j.gp(0)}}else if(p instanceof C.x8)w.push(p)}u.P_(a0.e)
u.aWe()
if(t){h=s.goR(0).wX(a1)
for(v=w.length,s=s.b,g=0;g<w.length;w.length===v||(0,C.z)(w),++g){f=w[g]
t=f.e
e=h.Pj(t)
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
default:d=null}u.P_(s)
u.aVm(h,n,t,d,p+o-f.b-e.f*r-n)}}}}
B.ZM.prototype={
K(d){var w,v,u=this,t=x.Y.a(d.c.h(0,C.cb(x.w)))
t.toString
w=u.Q
v=t.a.aUe(new D.jC(F.ph),new D.jC(F.wp),new D.jC(F.wq),new D.jC(F.wr),new D.jC(F.ph),w*0.2,1).bc(null)
return new D.hX(u.z,w,new B.aaq(u.d,null,u.f,F.ow,u.as,v,0))}}
B.aS_.prototype={
G(){return"WrapAlignment."+this.b}}
B.aS0.prototype={
G(){return"WrapCrossAlignment."+this.b}}
B.VW.prototype={}
B.a9N.prototype={
fi(d){this.a=d.a
this.b=d.b},
bx(d){var w=new B.a9N()
w.a=this.a
w.b=this.b
return w},
k(d){return C.I(this).k(0)+" first:"+this.a+" last:"+this.b}}
B.a9M.prototype={
gns(){return!0},
gtx(){return this.z.b<this.b.length},
a4G(d){switch(0){case 0:return d.a.c}},
a4q(d){switch(0){case 0:return d.a.d}},
aAM(d,e){switch(0){case 0:return new D.dv(d,e)}},
aAi(d,e,f){var w=e-f
switch(0){case 0:return d?w:0}},
dB(b5,b6,b7){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2=this,b3=b2.b,b4=b3.length
if(b4===0||b2.z.a>=b4){b2.a=new D.eq(0,0,E.i.ao(0,b6.a,b6.b),E.i.ao(0,b6.c,b6.d))
return}w=D.y2(b5)
switch(0){case 0:v=b6.b
u=new D.hv(0,v,0,1/0)
t=w===F.fq
break}s=C.b([],x.q)
r=C.w(x.l,x.S)
for(b4=b2.z,q=E.m.h4(b3,b4.a),p=q.length,o=b2.f,n=b2.w,m=0,l=0,k=0,j=0,i=0,h=0;h<q.length;q.length===p||(0,C.z)(q),++h){g=q[h]
g.dB(b5,u,!0)
f=b2.a4G(g)
f.toString
e=b2.a4q(g)
e.toString
if(i>0&&k+o+f>v){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.VW(k,j,i))
k=0
j=0
i=0}k+=f
if(i>0)k+=o
j=Math.max(j,e);++i
r.j(0,g,s.length)}if(i>0){m=Math.max(m,k)
l+=j
if(s.length!==0)l+=n
s.push(new B.VW(k,j,i))}d=s.length
switch(0){case 0:q=b6.be(new D.dv(m,l))
a0=q.a
a1=q.b
b2.a=new D.eq(0,0,a0,a1)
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
for(q=E.m.h4(b3,a4),o=q.length,h=0;h<q.length;q.length===o||(0,C.z)(q),++h){g=q[h]
if(r.h(0,g)!==a6)break;++a4
b0=b2.a4G(g)
n=b2.a4q(g)
n.toString
b1=b2.aAi(!0,j,n)
if(t){b0.toString
a8-=b0}n=b2.aAM(a8,a5+b1)
f=g.a
g.a=new D.eq(n.a,n.b,f.c,f.d)
if(t)a8-=a3
else{b0.toString
a8+=b0+a3}}a5-=a2
a5=a5
b4.b=a4}},
jK(d,e){return this.dB(d,e,!1)},
fN(d){var w,v,u,t,s,r=this
r.lb(d)
w=d.b
w.fC()
v=C.ew()
u=r.a
t=u.a
u=u.b
v.dL(t,u,0,1)
w.ra(0,v)
for(u=r.z,u=E.m.c7(r.b,u.a,u.b),t=u.length,s=0;s<u.length;u.length===t||(0,C.z)(u),++s)u[s].fN(d)
w.pe(0)},
u_(d,e){var w=this.z
w.a=e.a
w.b=e.b
w.a=e.b},
fC(){return this.z}}
B.ak_.prototype={}
var z=a.updateTypes(["A<cL>(iX)","a8<bl>(+font,labels(bl,A<+code,name(i,i)>))"])
B.bbV.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=x.p,o=C.b([],p)
for(w=J.as(this.a.b),v=this.b;w.q();){u=w.gI(w)
t=D.fM(B.alu(u.b),q,D.i_(q,q,q,q,q,q,v,q,q,F.c2,q,q,12,q,F.ct,q,!0,q,q,q,q),q,q)
s=u.a
r=s.length===13?E.q.af(s,0,12):s
o.push(new G.CO(H.hE,F.Mc,H.ks,F.rh,H.lb,new G.yg(),C.b([t,B.bmM(new C.JB(!1),r,!0,50,100),D.fM(s,q,A.bkI,q,q)],p)))}return C.b([B.bsu(o,20,20)],p)},
$S:z+0};(function installTearOffs(){var w=a._static_1
w(B,"bRY","bMO",1)})();(function inheritance(){var w=a.mixin,v=a.inheritMany,u=a.inherit
v(C.M,[B.lD,B.amZ,B.Q,B.an_,B.VW])
u(B.aaq,D.cL)
u(B.ZM,D.FK)
v(C.pT,[B.aS_,B.aS0])
u(B.a9N,D.GK)
u(B.ak_,G.Nz)
u(B.a9M,B.ak_)
u(B.bbV,C.iW)
w(B.ak_,D.fo)})()
C.q3(b.typeUniverse,JSON.parse('{"aaq":{"cL":[]},"ZM":{"fo":[],"cL":[]},"a9M":{"fo":[],"cL":[]}}'))
var y={y:"ARABIC LIGATURE AIN WITH MEEM WITH ALEF MAKSURA",k:"ARABIC LIGATURE ALEF MAKSURA WITH SUPERSCRIPT ALEF",z:"ARABIC LIGATURE BISMILLAH AR-RAHMAN AR-RAHEEM",P:"ARABIC LIGATURE DAD WITH HAH WITH ALEF MAKSURA",h:"ARABIC LIGATURE GHAIN WITH MEEM WITH ALEF MAKSURA",Y:"ARABIC LIGATURE GHAIN WITH MEEM WITH MEEM",t:"ARABIC LIGATURE HAH WITH MEEM WITH ALEF MAKSURA",c:"ARABIC LIGATURE HEH WITH SUPERSCRIPT ALEF",s:"ARABIC LIGATURE JEEM WITH HAH WITH ALEF MAKSURA",_:"ARABIC LIGATURE JEEM WITH MEEM WITH ALEF MAKSURA",B:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA ABOVE",E:"ARABIC LIGATURE LAM WITH ALEF WITH HAMZA BELOW",N:"ARABIC LIGATURE LAM WITH ALEF WITH MADDA ABOVE",C:"ARABIC LIGATURE LAM WITH HAH WITH ALEF MAKSURA",d:"ARABIC LIGATURE NOON WITH HAH WITH ALEF MAKSURA",w:"ARABIC LIGATURE NOON WITH JEEM WITH ALEF MAKSURA",J:"ARABIC LIGATURE NOON WITH MEEM WITH ALEF MAKSURA",m:"ARABIC LIGATURE QALA USED AS KORANIC STOP SIGN",G:"ARABIC LIGATURE REH WITH SUPERSCRIPT ALEF",K:"ARABIC LIGATURE SALLA USED AS KORANIC STOP SIGN",l:"ARABIC LIGATURE SALLALLAHOU ALAYHE WASALLAM",i:"ARABIC LIGATURE SEEN WITH JEEM WITH ALEF MAKSURA",v:"ARABIC LIGATURE SEEN WITH KHAH WITH ALEF MAKSURA",F:"ARABIC LIGATURE SHADDA WITH DAMMA ISOLATED FORM",r:"ARABIC LIGATURE SHADDA WITH DAMMA MEDIAL FORM",H:"ARABIC LIGATURE SHADDA WITH DAMMATAN ISOLATED FORM",n:"ARABIC LIGATURE SHADDA WITH FATHA ISOLATED FORM",e:"ARABIC LIGATURE SHADDA WITH FATHA MEDIAL FORM",Q:"ARABIC LIGATURE SHADDA WITH KASRA ISOLATED FORM",T:"ARABIC LIGATURE SHADDA WITH KASRA MEDIAL FORM",x:"ARABIC LIGATURE SHADDA WITH KASRATAN ISOLATED FORM",p:"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF",b:"ARABIC LIGATURE SHEEN WITH MEEM WITH KHAH",f:"ARABIC LIGATURE SHEEN WITH MEEM WITH MEEM",g:"ARABIC LIGATURE TEH WITH JEEM WITH ALEF MAKSURA",L:"ARABIC LIGATURE TEH WITH KHAH WITH ALEF MAKSURA",u:"ARABIC LIGATURE TEH WITH MEEM WITH ALEF MAKSURA",I:"ARABIC LIGATURE THAL WITH SUPERSCRIPT ALEF",M:"ARABIC LIGATURE UIGHUR KIRGHIZ YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",A:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH AE",j:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF",R:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ALEF MAKSURA",O:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH E",V:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HAH",U:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH HEH",q:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH JEEM",S:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH KHAH",o:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH MEEM",D:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH NOON",W:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH OE",a:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH REH",X:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH U",aK:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH WAW",cN:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YEH",aQ:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH YU",Z:"ARABIC LIGATURE YEH WITH HAMZA ABOVE WITH ZAIN"}
var x=(function rtii(){var w=C.a3
return{o:w("c4<i,D>"),B:w("y<x8>"),s:w("y<i>"),p:w("y<cL>"),L:w("y<lD>"),q:w("y<VW>"),t:w("y<t>"),a:w("y<ap>"),h:w("A<i>"),I:w("+font,labels(bl,A<+code,name(i,i)>)"),w:w("vZ"),D:w("bl"),l:w("cL"),e:w("fz<i>"),S:w("t"),Y:w("vZ?"),H:w("~")}})();(function constants(){var w=a.makeConstList
A.Mp=new C.c4(E.bV,[],x.o)
A.WQ=new B.an_()
A.b6g=w(["\ufdfd","","",""],x.s)
A.a6T=new B.Q(y.z,"\u0628\u0633\u0645 \u0627\u0644\u0644\u0647 \u0627\u0644\u0631\u062d\u0645\u0646 \u0627\u0644\u0631\u062d\u064a\u0645",A.b6g)
A.b6d=w(["\ufdfb","","",""],x.s)
A.a7U=new B.Q("ARABIC LIGATURE JALLAJALALOUHOU","\u062c\u0644 \u062c\u0644\u0627\u0644\u0647",A.b6d)
A.b47=w(["\ufdfa","","",""],x.s)
A.a6b=new B.Q(y.l,"\u0635\u0644\u0649 \u0627\u0644\u0644\u0647 \u0639\u0644\u064a\u0647 \u0648\u0633\u0644\u0645",A.b47)
A.aW0=w(["\ufdf2","","",""],x.s)
A.a69=new B.Q("ARABIC LIGATURE ALLAH","\u0627\u0644\u0644\u0647",A.aW0)
A.amJ=w(["\ufdf3","","",""],x.s)
A.a6l=new B.Q("ARABIC LIGATURE AKBAR","\u0623\u0643\u0628\u0631",A.amJ)
A.aL1=w(["\ufdf7","","",""],x.s)
A.a9E=new B.Q("ARABIC LIGATURE ALAYHE","\u0639\u0644\u064a\u0647",A.aL1)
A.b2U=w(["\ufdf4","","",""],x.s)
A.a8i=new B.Q("ARABIC LIGATURE MOHAMMAD","\u0645\u062d\u0645\u062f",A.b2U)
A.b_i=w(["\ufdf6","","",""],x.s)
A.a7W=new B.Q("ARABIC LIGATURE RASOUL","\u0631\u0633\u0648\u0644",A.b_i)
A.aa2=w(["\ufdf5","","",""],x.s)
A.a6G=new B.Q("ARABIC LIGATURE SALAM","\u0635\u0644\u0639\u0645",A.aa2)
A.aHN=w(["\ufdf9","","",""],x.s)
A.a8o=new B.Q("ARABIC LIGATURE SALLA","\u0635\u0644\u0649",A.aHN)
A.aY3=w(["\ufdf8","","",""],x.s)
A.a5K=new B.Q("ARABIC LIGATURE WASALLAM","\u0648\u0633\u0644\u0645",A.aY3)
A.b69=w(["\ufdfc","","",""],x.s)
A.a5W=new B.Q("RIAL SIGN","\u0631[\u06cc\u064a]\u0627\u0644",A.b69)
A.aUA=w(["\ufcf7","","","\ufd13"],x.s)
A.a6L=new B.Q("ARABIC LIGATURE AIN WITH ALEF MAKSURA","\u0639\u0649",A.aUA)
A.aZb=w(["\ufc29","\ufcba","",""],x.s)
A.a5s=new B.Q("ARABIC LIGATURE AIN WITH JEEM","\u0639\u062c",A.aZb)
A.aZ0=w(["","\ufdc4","","\ufd75"],x.s)
A.a8W=new B.Q("ARABIC LIGATURE AIN WITH JEEM WITH MEEM","\u0639\u062c\u0645",A.aZ0)
A.aV7=w(["\ufc2a","\ufcbb","",""],x.s)
A.a7K=new B.Q("ARABIC LIGATURE AIN WITH MEEM","\u0639\u0645",A.aV7)
A.b4L=w(["","","","\ufd78"],x.s)
A.a7z=new B.Q(y.y,"\u0639\u0645\u0649",A.b4L)
A.aWc=w(["","\ufd77","","\ufd76"],x.s)
A.a81=new B.Q("ARABIC LIGATURE AIN WITH MEEM WITH MEEM","\u0639\u0645\u0645",A.aWc)
A.aXz=w(["","","","\ufdb6"],x.s)
A.a5F=new B.Q("ARABIC LIGATURE AIN WITH MEEM WITH YEH","\u0639\u0645\u064a",A.aXz)
A.b_A=w(["\ufcf8","","","\ufd14"],x.s)
A.a5z=new B.Q("ARABIC LIGATURE AIN WITH YEH","\u0639\u064a",A.b_A)
A.aze=w(["\ufc5d","","","\ufc90"],x.s)
A.a6n=new B.Q(y.k,"\u0649\u0670",A.aze)
A.b_Y=w(["\ufd3d","","","\ufd3c"],x.s)
A.a8j=new B.Q("ARABIC LIGATURE ALEF WITH FATHATAN","\u0627\u064b",A.b_Y)
A.b4U=w(["\ufc09","","","\ufc6e"],x.s)
A.a9t=new B.Q("ARABIC LIGATURE BEH WITH ALEF MAKSURA","\u0628\u0649",A.b4U)
A.azj=w(["\ufc06","\ufc9d","",""],x.s)
A.a6W=new B.Q("ARABIC LIGATURE BEH WITH HAH","\u0628\u062d",A.azj)
A.b27=w(["","","","\ufdc2"],x.s)
A.a87=new B.Q("ARABIC LIGATURE BEH WITH HAH WITH YEH","\u0628\u062d\u064a",A.b27)
A.b0A=w(["","\ufca0","\ufce2",""],x.s)
A.a6C=new B.Q("ARABIC LIGATURE BEH WITH HEH","\u0628\u0647",A.b0A)
A.b0S=w(["\ufc05","\ufc9c","",""],x.s)
A.a6H=new B.Q("ARABIC LIGATURE BEH WITH JEEM","\u0628\u062c",A.b0S)
A.az7=w(["\ufc07","\ufc9e","",""],x.s)
A.a5Z=new B.Q("ARABIC LIGATURE BEH WITH KHAH","\u0628\u062e",A.az7)
A.aUg=w(["","","","\ufd9e"],x.s)
A.a8_=new B.Q("ARABIC LIGATURE BEH WITH KHAH WITH YEH","\u0628\u062e\u064a",A.aUg)
A.aXp=w(["\ufc08","\ufc9f","\ufce1","\ufc6c"],x.s)
A.a5u=new B.Q("ARABIC LIGATURE BEH WITH MEEM","\u0628\u0645",A.aXp)
A.b_6=w(["","","","\ufc6d"],x.s)
A.a9W=new B.Q("ARABIC LIGATURE BEH WITH NOON","\u0628\u0646",A.b_6)
A.b6v=w(["","","","\ufc6a"],x.s)
A.a7N=new B.Q("ARABIC LIGATURE BEH WITH REH","\u0628\u0631",A.b6v)
A.aWt=w(["\ufc0a","","","\ufc6f"],x.s)
A.a7R=new B.Q("ARABIC LIGATURE BEH WITH YEH","\u0628\u064a",A.aWt)
A.aYe=w(["","","","\ufc6b"],x.s)
A.a9i=new B.Q("ARABIC LIGATURE BEH WITH ZAIN","\u0628\u0632",A.aYe)
A.b4P=w(["\ufd07","","","\ufd23"],x.s)
A.a7n=new B.Q("ARABIC LIGATURE DAD WITH ALEF MAKSURA","\u0636\u0649",A.b4P)
A.b2m=w(["\ufc23","\ufcb5","",""],x.s)
A.a6e=new B.Q("ARABIC LIGATURE DAD WITH HAH","\u0636\u062d",A.b2m)
A.b66=w(["","","","\ufd6e"],x.s)
A.a8L=new B.Q(y.P,"\u0636\u062d\u0649",A.b66)
A.aHy=w(["","","","\ufdab"],x.s)
A.a9c=new B.Q("ARABIC LIGATURE DAD WITH HAH WITH YEH","\u0636\u062d\u064a",A.aHy)
A.aYW=w(["\ufc22","\ufcb4","",""],x.s)
A.a6r=new B.Q("ARABIC LIGATURE DAD WITH JEEM","\u0636\u062c",A.aYW)
A.aa6=w(["\ufc24","\ufcb6","",""],x.s)
A.a8B=new B.Q("ARABIC LIGATURE DAD WITH KHAH","\u0636\u062e",A.aa6)
A.aVw=w(["","\ufd70","","\ufd6f"],x.s)
A.a5L=new B.Q("ARABIC LIGATURE DAD WITH KHAH WITH MEEM","\u0636\u062e\u0645",A.aVw)
A.aWV=w(["\ufc25","\ufcb7","",""],x.s)
A.a5N=new B.Q("ARABIC LIGATURE DAD WITH MEEM","\u0636\u0645",A.aWV)
A.aPW=w(["\ufd10","","","\ufd2c"],x.s)
A.a9h=new B.Q("ARABIC LIGATURE DAD WITH REH","\u0636\u0631",A.aPW)
A.aVS=w(["\ufd08","","","\ufd24"],x.s)
A.a9C=new B.Q("ARABIC LIGATURE DAD WITH YEH","\u0636\u064a",A.aVS)
A.aWQ=w(["\ufc31","","","\ufc7c"],x.s)
A.a7b=new B.Q("ARABIC LIGATURE FEH WITH ALEF MAKSURA","\u0641\u0649",A.aWQ)
A.b5t=w(["\ufc2e","\ufcbf","",""],x.s)
A.a9_=new B.Q("ARABIC LIGATURE FEH WITH HAH","\u0641\u062d",A.b5t)
A.aJF=w(["\ufc2d","\ufcbe","",""],x.s)
A.a7r=new B.Q("ARABIC LIGATURE FEH WITH JEEM","\u0641\u062c",A.aJF)
A.b_y=w(["\ufc2f","\ufcc0","",""],x.s)
A.a7y=new B.Q("ARABIC LIGATURE FEH WITH KHAH","\u0641\u062e",A.b_y)
A.b4g=w(["","\ufd7d","","\ufd7c"],x.s)
A.a8T=new B.Q("ARABIC LIGATURE FEH WITH KHAH WITH MEEM","\u0641\u062e\u0645",A.b4g)
A.aYR=w(["\ufc30","\ufcc1","",""],x.s)
A.a7S=new B.Q("ARABIC LIGATURE FEH WITH MEEM","\u0641\u0645",A.aYR)
A.aUP=w(["","","","\ufdc1"],x.s)
A.a6X=new B.Q("ARABIC LIGATURE FEH WITH MEEM WITH YEH","\u0641\u0645\u064a",A.aUP)
A.b2N=w(["\ufc32","","","\ufc7d"],x.s)
A.a9u=new B.Q("ARABIC LIGATURE FEH WITH YEH","\u0641\u064a",A.b2N)
A.atE=w(["\ufcf9","","","\ufd15"],x.s)
A.a8n=new B.Q("ARABIC LIGATURE GHAIN WITH ALEF MAKSURA","\u063a\u0649",A.atE)
A.aUM=w(["\ufc2b","\ufcbc","",""],x.s)
A.a8O=new B.Q("ARABIC LIGATURE GHAIN WITH JEEM","\u063a\u062c",A.aUM)
A.aVt=w(["\ufc2c","\ufcbd","",""],x.s)
A.a97=new B.Q("ARABIC LIGATURE GHAIN WITH MEEM","\u063a\u0645",A.aVt)
A.aXm=w(["","","","\ufd7b"],x.s)
A.a6w=new B.Q(y.h,"\u063a\u0645\u0649",A.aXm)
A.aZJ=w(["","","","\ufd79"],x.s)
A.a7Q=new B.Q(y.Y,"\u063a\u0645\u0645",A.aZJ)
A.aF5=w(["","","","\ufd7a"],x.s)
A.a9K=new B.Q("ARABIC LIGATURE GHAIN WITH MEEM WITH YEH","\u063a\u0645\u064a",A.aF5)
A.aWs=w(["\ufcfa","","","\ufd16"],x.s)
A.a7A=new B.Q("ARABIC LIGATURE GHAIN WITH YEH","\u063a\u064a",A.aWs)
A.aVy=w(["\ufcff","","","\ufd1b"],x.s)
A.a8C=new B.Q("ARABIC LIGATURE HAH WITH ALEF MAKSURA","\u062d\u0649",A.aVy)
A.aZs=w(["\ufc17","\ufca9","",""],x.s)
A.a7J=new B.Q("ARABIC LIGATURE HAH WITH JEEM","\u062d\u062c",A.aZs)
A.aX9=w(["","","","\ufdbf"],x.s)
A.a7x=new B.Q("ARABIC LIGATURE HAH WITH JEEM WITH YEH","\u062d\u062c\u064a",A.aX9)
A.aY1=w(["\ufc18","\ufcaa","",""],x.s)
A.a7a=new B.Q("ARABIC LIGATURE HAH WITH MEEM","\u062d\u0645",A.aY1)
A.b30=w(["","","","\ufd5b"],x.s)
A.a6P=new B.Q(y.t,"\u062d\u0645\u0649",A.b30)
A.aYw=w(["","","","\ufd5a"],x.s)
A.a9M=new B.Q("ARABIC LIGATURE HAH WITH MEEM WITH YEH","\u062d\u0645\u064a",A.aYw)
A.aZh=w(["\ufd00","","","\ufd1c"],x.s)
A.a8Y=new B.Q("ARABIC LIGATURE HAH WITH YEH","\u062d\u064a",A.aZh)
A.aVW=w(["\ufc53","","",""],x.s)
A.a8F=new B.Q("ARABIC LIGATURE HEH WITH ALEF MAKSURA","\u0647\u0649",A.aVW)
A.aUX=w(["\ufc51","\ufcd7","",""],x.s)
A.a9l=new B.Q("ARABIC LIGATURE HEH WITH JEEM","\u0647\u062c",A.aUX)
A.aJH=w(["\ufc52","\ufcd8","",""],x.s)
A.a6a=new B.Q("ARABIC LIGATURE HEH WITH MEEM","\u0647\u0645",A.aJH)
A.aYX=w(["","\ufd93","",""],x.s)
A.a9f=new B.Q("ARABIC LIGATURE HEH WITH MEEM WITH JEEM","\u0647\u0645\u062c",A.aYX)
A.b0I=w(["","\ufd94","",""],x.s)
A.a6Z=new B.Q("ARABIC LIGATURE HEH WITH MEEM WITH MEEM","\u0647\u0645\u0645",A.b0I)
A.aYF=w(["","\ufcd9","",""],x.s)
A.a8q=new B.Q(y.c,"\u0647\u0670",A.aYF)
A.ams=w(["\ufc54","","",""],x.s)
A.a8A=new B.Q("ARABIC LIGATURE HEH WITH YEH","\u0647\u064a",A.ams)
A.b5F=w(["\ufd01","","","\ufd1d"],x.s)
A.a67=new B.Q("ARABIC LIGATURE JEEM WITH ALEF MAKSURA","\u062c\u0649",A.b5F)
A.b5Y=w(["\ufc15","\ufca7","",""],x.s)
A.a63=new B.Q("ARABIC LIGATURE JEEM WITH HAH","\u062c\u062d",A.b5Y)
A.b5E=w(["","","","\ufda6"],x.s)
A.a8V=new B.Q(y.s,"\u062c\u062d\u0649",A.b5E)
A.aU9=w(["","","","\ufdbe"],x.s)
A.a6A=new B.Q("ARABIC LIGATURE JEEM WITH HAH WITH YEH","\u062c\u062d\u064a",A.aU9)
A.aJC=w(["\ufc16","\ufca8","",""],x.s)
A.a5p=new B.Q("ARABIC LIGATURE JEEM WITH MEEM","\u062c\u0645",A.aJC)
A.b2k=w(["","","","\ufda7"],x.s)
A.a62=new B.Q(y._,"\u062c\u0645\u0649",A.b2k)
A.aY6=w(["","\ufd59","","\ufd58"],x.s)
A.a5v=new B.Q("ARABIC LIGATURE JEEM WITH MEEM WITH HAH","\u062c\u0645\u062d",A.aY6)
A.b6x=w(["","","","\ufda5"],x.s)
A.a5M=new B.Q("ARABIC LIGATURE JEEM WITH MEEM WITH YEH","\u062c\u0645\u064a",A.b6x)
A.b5d=w(["\ufd02","","","\ufd1e"],x.s)
A.a7t=new B.Q("ARABIC LIGATURE JEEM WITH YEH","\u062c\u064a",A.b5d)
A.b2y=w(["\ufc37","","","\ufc80"],x.s)
A.a7c=new B.Q("ARABIC LIGATURE KAF WITH ALEF","\u0643\u0627",A.b2y)
A.aXg=w(["\ufc3d","","","\ufc83"],x.s)
A.a5t=new B.Q("ARABIC LIGATURE KAF WITH ALEF MAKSURA","\u0643\u0649",A.aXg)
A.aWx=w(["\ufc39","\ufcc5","",""],x.s)
A.a6S=new B.Q("ARABIC LIGATURE KAF WITH HAH","\u0643\u062d",A.aWx)
A.b_2=w(["\ufc38","\ufcc4","",""],x.s)
A.a7C=new B.Q("ARABIC LIGATURE KAF WITH JEEM","\u0643\u062c",A.b_2)
A.aUo=w(["\ufc3a","\ufcc6","",""],x.s)
A.a72=new B.Q("ARABIC LIGATURE KAF WITH KHAH","\u0643\u062e",A.aUo)
A.aUz=w(["\ufc3b","\ufcc7","\ufceb","\ufc81"],x.s)
A.a6M=new B.Q("ARABIC LIGATURE KAF WITH LAM","\u0643\u0644",A.aUz)
A.b54=w(["\ufc3c","\ufcc8","\ufcec","\ufc82"],x.s)
A.a9w=new B.Q("ARABIC LIGATURE KAF WITH MEEM","\u0643\u0645",A.b54)
A.b2R=w(["","\ufdc3","","\ufdbb"],x.s)
A.a8P=new B.Q("ARABIC LIGATURE KAF WITH MEEM WITH MEEM","\u0643\u0645\u0645",A.b2R)
A.aVs=w(["","","","\ufdb7"],x.s)
A.a5B=new B.Q("ARABIC LIGATURE KAF WITH MEEM WITH YEH","\u0643\u0645\u064a",A.aVs)
A.b4C=w(["\ufc3e","","","\ufc84"],x.s)
A.a8w=new B.Q("ARABIC LIGATURE KAF WITH YEH","\u0643\u064a",A.b4C)
A.aHE=w(["\ufd03","","","\ufd1f"],x.s)
A.a9q=new B.Q("ARABIC LIGATURE KHAH WITH ALEF MAKSURA","\u062e\u0649",A.aHE)
A.aX4=w(["\ufc1a","","",""],x.s)
A.a5Q=new B.Q("ARABIC LIGATURE KHAH WITH HAH","\u062e\u062d",A.aX4)
A.b2b=w(["\ufc19","\ufcab","",""],x.s)
A.a8X=new B.Q("ARABIC LIGATURE KHAH WITH JEEM","\u062e\u062c",A.b2b)
A.b1J=w(["\ufc1b","\ufcac","",""],x.s)
A.a6v=new B.Q("ARABIC LIGATURE KHAH WITH MEEM","\u062e\u0645",A.b1J)
A.b3t=w(["\ufd04","","","\ufd20"],x.s)
A.a9g=new B.Q("ARABIC LIGATURE KHAH WITH YEH","\u062e\u064a",A.b3t)
A.aXc=w(["\ufefb","","","\ufefc"],x.s)
A.a94=new B.Q("ARABIC LIGATURE LAM WITH ALEF","\u0644\u0627",A.aXc)
A.b09=w(["\ufc43","","","\ufc86"],x.s)
A.a5H=new B.Q("ARABIC LIGATURE LAM WITH ALEF MAKSURA","\u0644\u0649",A.b09)
A.aVb=w(["\ufef7","","","\ufef8"],x.s)
A.a8c=new B.Q(y.B,"\u0644\u0623",A.aVb)
A.aa1=w(["\ufef9","","","\ufefa"],x.s)
A.a6I=new B.Q(y.E,"\u0644\u0625",A.aa1)
A.b5B=w(["\ufef5","","","\ufef6"],x.s)
A.a8p=new B.Q(y.N,"\u0644\u0622",A.b5B)
A.b_R=w(["\ufc40","\ufcca","",""],x.s)
A.a9s=new B.Q("ARABIC LIGATURE LAM WITH HAH","\u0644\u062d",A.b_R)
A.aWF=w(["","","","\ufd82"],x.s)
A.a5V=new B.Q(y.C,"\u0644\u062d\u0649",A.aWF)
A.atc=w(["","\ufdb5","","\ufd80"],x.s)
A.a6o=new B.Q("ARABIC LIGATURE LAM WITH HAH WITH MEEM","\u0644\u062d\u0645",A.atc)
A.aUT=w(["","","","\ufd81"],x.s)
A.a7H=new B.Q("ARABIC LIGATURE LAM WITH HAH WITH YEH","\u0644\u062d\u064a",A.aUT)
A.aXs=w(["","\ufccd","",""],x.s)
A.a6h=new B.Q("ARABIC LIGATURE LAM WITH HEH","\u0644\u0647",A.aXs)
A.aZL=w(["\ufc3f","\ufcc9","",""],x.s)
A.a6f=new B.Q("ARABIC LIGATURE LAM WITH JEEM","\u0644\u062c",A.aZL)
A.aZN=w(["","\ufd83","","\ufd84"],x.s)
A.a7Z=new B.Q("ARABIC LIGATURE LAM WITH JEEM WITH JEEM","\u0644\u062c\u062c",A.aZN)
A.b50=w(["","\ufdba","","\ufdbc"],x.s)
A.a8K=new B.Q("ARABIC LIGATURE LAM WITH JEEM WITH MEEM","\u0644\u062c\u0645",A.b50)
A.aXi=w(["","","","\ufdac"],x.s)
A.a5U=new B.Q("ARABIC LIGATURE LAM WITH JEEM WITH YEH","\u0644\u062c\u064a",A.aXi)
A.amH=w(["\ufc41","\ufccb","",""],x.s)
A.a70=new B.Q("ARABIC LIGATURE LAM WITH KHAH","\u0644\u062e",A.amH)
A.aWY=w(["","\ufd86","","\ufd85"],x.s)
A.a6d=new B.Q("ARABIC LIGATURE LAM WITH KHAH WITH MEEM","\u0644\u062e\u0645",A.aWY)
A.aV9=w(["\ufc42","\ufccc","\ufced","\ufc85"],x.s)
A.a7O=new B.Q("ARABIC LIGATURE LAM WITH MEEM","\u0644\u0645",A.aV9)
A.b4V=w(["","\ufd88","","\ufd87"],x.s)
A.a6U=new B.Q("ARABIC LIGATURE LAM WITH MEEM WITH HAH","\u0644\u0645\u062d",A.b4V)
A.aVP=w(["","","","\ufdad"],x.s)
A.a6u=new B.Q("ARABIC LIGATURE LAM WITH MEEM WITH YEH","\u0644\u0645\u064a",A.aVP)
A.b4s=w(["\ufc44","","","\ufc87"],x.s)
A.a6t=new B.Q("ARABIC LIGATURE LAM WITH YEH","\u0644\u064a",A.b4s)
A.b4q=w(["","","","\ufc88"],x.s)
A.a89=new B.Q("ARABIC LIGATURE MEEM WITH ALEF","\u0645\u0627",A.b4q)
A.b4p=w(["\ufc49","","",""],x.s)
A.a6J=new B.Q("ARABIC LIGATURE MEEM WITH ALEF MAKSURA","\u0645\u0649",A.b4p)
A.b6q=w(["\ufc46","\ufccf","",""],x.s)
A.a9n=new B.Q("ARABIC LIGATURE MEEM WITH HAH","\u0645\u062d",A.b6q)
A.b41=w(["","\ufd89","",""],x.s)
A.a7q=new B.Q("ARABIC LIGATURE MEEM WITH HAH WITH JEEM","\u0645\u062d\u062c",A.b41)
A.b0f=w(["","\ufd8a","",""],x.s)
A.a8t=new B.Q("ARABIC LIGATURE MEEM WITH HAH WITH MEEM","\u0645\u062d\u0645",A.b0f)
A.b49=w(["","","","\ufd8b"],x.s)
A.a6O=new B.Q("ARABIC LIGATURE MEEM WITH HAH WITH YEH","\u0645\u062d\u064a",A.b49)
A.aJB=w(["\ufc45","\ufcce","",""],x.s)
A.a9y=new B.Q("ARABIC LIGATURE MEEM WITH JEEM","\u0645\u062c",A.aJB)
A.b4B=w(["","\ufd8c","",""],x.s)
A.a9O=new B.Q("ARABIC LIGATURE MEEM WITH JEEM WITH HAH","\u0645\u062c\u062d",A.b4B)
A.aW1=w(["","\ufd92","",""],x.s)
A.a9U=new B.Q("ARABIC LIGATURE MEEM WITH JEEM WITH KHAH","\u0645\u062c\u062e",A.aW1)
A.aUa=w(["","\ufd8d","",""],x.s)
A.a7V=new B.Q("ARABIC LIGATURE MEEM WITH JEEM WITH MEEM","\u0645\u062c\u0645",A.aUa)
A.aWT=w(["","","","\ufdc0"],x.s)
A.a8H=new B.Q("ARABIC LIGATURE MEEM WITH JEEM WITH YEH","\u0645\u062c\u064a",A.aWT)
A.b5y=w(["\ufc47","\ufcd0","",""],x.s)
A.a65=new B.Q("ARABIC LIGATURE MEEM WITH KHAH","\u0645\u062e",A.b5y)
A.b2u=w(["","\ufd8e","",""],x.s)
A.a6_=new B.Q("ARABIC LIGATURE MEEM WITH KHAH WITH JEEM","\u0645\u062e\u062c",A.b2u)
A.aPL=w(["","\ufd8f","",""],x.s)
A.a6F=new B.Q("ARABIC LIGATURE MEEM WITH KHAH WITH MEEM","\u0645\u062e\u0645",A.aPL)
A.aXk=w(["","","","\ufdb9"],x.s)
A.a60=new B.Q("ARABIC LIGATURE MEEM WITH KHAH WITH YEH","\u0645\u062e\u064a",A.aXk)
A.aHz=w(["\ufc48","\ufcd1","","\ufc89"],x.s)
A.a8U=new B.Q("ARABIC LIGATURE MEEM WITH MEEM","\u0645\u0645",A.aHz)
A.b_w=w(["","","","\ufdb1"],x.s)
A.a8r=new B.Q("ARABIC LIGATURE MEEM WITH MEEM WITH YEH","\u0645\u0645\u064a",A.b_w)
A.b3T=w(["\ufc4a","","",""],x.s)
A.a88=new B.Q("ARABIC LIGATURE MEEM WITH YEH","\u0645\u064a",A.b3T)
A.b20=w(["\ufc4f","","","\ufc8e"],x.s)
A.a5I=new B.Q("ARABIC LIGATURE NOON WITH ALEF MAKSURA","\u0646\u0649",A.b20)
A.aYd=w(["\ufc4c","\ufcd3","",""],x.s)
A.a92=new B.Q("ARABIC LIGATURE NOON WITH HAH","\u0646\u062d",A.aYd)
A.b4y=w(["","","","\ufd96"],x.s)
A.a5O=new B.Q(y.d,"\u0646\u062d\u0649",A.b4y)
A.atk=w(["","\ufd95","",""],x.s)
A.a9V=new B.Q("ARABIC LIGATURE NOON WITH HAH WITH MEEM","\u0646\u062d\u0645",A.atk)
A.aXl=w(["","","","\ufdb3"],x.s)
A.a93=new B.Q("ARABIC LIGATURE NOON WITH HAH WITH YEH","\u0646\u062d\u064a",A.aXl)
A.b0J=w(["","\ufcd6","\ufcef",""],x.s)
A.a8m=new B.Q("ARABIC LIGATURE NOON WITH HEH","\u0646\u0647",A.b0J)
A.aZ3=w(["\ufc4b","\ufcd2","",""],x.s)
A.a5D=new B.Q("ARABIC LIGATURE NOON WITH JEEM","\u0646\u062c",A.aZ3)
A.b1R=w(["","","","\ufd99"],x.s)
A.a8u=new B.Q(y.w,"\u0646\u062c\u0649",A.b1R)
A.aYZ=w(["","\ufdb8","","\ufdbd"],x.s)
A.a74=new B.Q("ARABIC LIGATURE NOON WITH JEEM WITH HAH","\u0646\u062c\u062d",A.aYZ)
A.b62=w(["","\ufd98","","\ufd97"],x.s)
A.a90=new B.Q("ARABIC LIGATURE NOON WITH JEEM WITH MEEM","\u0646\u062c\u0645",A.b62)
A.b0_=w(["","","","\ufdc7"],x.s)
A.a6Q=new B.Q("ARABIC LIGATURE NOON WITH JEEM WITH YEH","\u0646\u062c\u064a",A.b0_)
A.b3P=w(["\ufc4d","\ufcd4","",""],x.s)
A.a9x=new B.Q("ARABIC LIGATURE NOON WITH KHAH","\u0646\u062e",A.b3P)
A.b2X=w(["\ufc4e","\ufcd5","\ufcee","\ufc8c"],x.s)
A.a7T=new B.Q("ARABIC LIGATURE NOON WITH MEEM","\u0646\u0645",A.b2X)
A.b59=w(["","","","\ufd9b"],x.s)
A.a9v=new B.Q(y.J,"\u0646\u0645\u0649",A.b59)
A.b6n=w(["","","","\ufd9a"],x.s)
A.a7o=new B.Q("ARABIC LIGATURE NOON WITH MEEM WITH YEH","\u0646\u0645\u064a",A.b6n)
A.aZC=w(["","","","\ufc8d"],x.s)
A.a9D=new B.Q("ARABIC LIGATURE NOON WITH NOON","\u0646\u0646",A.aZC)
A.aZO=w(["","","","\ufc8a"],x.s)
A.a73=new B.Q("ARABIC LIGATURE NOON WITH REH","\u0646\u0631",A.aZO)
A.ate=w(["\ufc50","","","\ufc8f"],x.s)
A.a7L=new B.Q("ARABIC LIGATURE NOON WITH YEH","\u0646\u064a",A.ate)
A.b53=w(["","","","\ufc8b"],x.s)
A.a8d=new B.Q("ARABIC LIGATURE NOON WITH ZAIN","\u0646\u0632",A.b53)
A.b0L=w(["\ufc35","","","\ufc7e"],x.s)
A.a5R=new B.Q("ARABIC LIGATURE QAF WITH ALEF MAKSURA","\u0642\u0649",A.b0L)
A.aWL=w(["\ufc33","\ufcc2","",""],x.s)
A.a9A=new B.Q("ARABIC LIGATURE QAF WITH HAH","\u0642\u062d",A.aWL)
A.aXT=w(["\ufc34","\ufcc3","",""],x.s)
A.a8l=new B.Q("ARABIC LIGATURE QAF WITH MEEM","\u0642\u0645",A.aXT)
A.b1Q=w(["","\ufdb4","","\ufd7e"],x.s)
A.a8f=new B.Q("ARABIC LIGATURE QAF WITH MEEM WITH HAH","\u0642\u0645\u062d",A.b1Q)
A.b6y=w(["","","","\ufd7f"],x.s)
A.a7p=new B.Q("ARABIC LIGATURE QAF WITH MEEM WITH MEEM","\u0642\u0645\u0645",A.b6y)
A.b4G=w(["","","","\ufdb2"],x.s)
A.a5X=new B.Q("ARABIC LIGATURE QAF WITH MEEM WITH YEH","\u0642\u0645\u064a",A.b4G)
A.aXK=w(["\ufc36","","","\ufc7f"],x.s)
A.a9r=new B.Q("ARABIC LIGATURE QAF WITH YEH","\u0642\u064a",A.aXK)
A.b2q=w(["\ufdf1","","",""],x.s)
A.a7I=new B.Q(y.m,"\u0642\u0644\u06d2",A.b2q)
A.aVd=w(["\ufc5c","","",""],x.s)
A.a8e=new B.Q(y.G,"\u0631\u0670",A.aVd)
A.aYb=w(["\ufd05","","","\ufd21"],x.s)
A.a7s=new B.Q("ARABIC LIGATURE SAD WITH ALEF MAKSURA","\u0635\u0649",A.aYb)
A.aCZ=w(["\ufc20","\ufcb1","",""],x.s)
A.a5y=new B.Q("ARABIC LIGATURE SAD WITH HAH","\u0635\u062d",A.aCZ)
A.aR7=w(["","\ufd65","","\ufd64"],x.s)
A.a66=new B.Q("ARABIC LIGATURE SAD WITH HAH WITH HAH","\u0635\u062d\u062d",A.aR7)
A.aDz=w(["","","","\ufda9"],x.s)
A.a76=new B.Q("ARABIC LIGATURE SAD WITH HAH WITH YEH","\u0635\u062d\u064a",A.aDz)
A.b0H=w(["","\ufcb2","",""],x.s)
A.a7g=new B.Q("ARABIC LIGATURE SAD WITH KHAH","\u0635\u062e",A.b0H)
A.b2D=w(["\ufc21","\ufcb3","",""],x.s)
A.a9J=new B.Q("ARABIC LIGATURE SAD WITH MEEM","\u0635\u0645",A.b2D)
A.b3i=w(["","\ufdc5","","\ufd66"],x.s)
A.a86=new B.Q("ARABIC LIGATURE SAD WITH MEEM WITH MEEM","\u0635\u0645\u0645",A.b3i)
A.agW=w(["\ufd0f","","","\ufd2b"],x.s)
A.a9z=new B.Q("ARABIC LIGATURE SAD WITH REH","\u0635\u0631",A.agW)
A.aHC=w(["\ufd06","","","\ufd22"],x.s)
A.a8a=new B.Q("ARABIC LIGATURE SAD WITH YEH","\u0635\u064a",A.aHC)
A.ati=w(["\ufdf0","","",""],x.s)
A.a68=new B.Q(y.K,"\u0635\u0644\u06d2",A.ati)
A.b63=w(["\ufcfb","","","\ufd17"],x.s)
A.a84=new B.Q("ARABIC LIGATURE SEEN WITH ALEF MAKSURA","\u0633\u0649",A.b63)
A.aUv=w(["\ufc1d","\ufcae","\ufd35",""],x.s)
A.a9P=new B.Q("ARABIC LIGATURE SEEN WITH HAH","\u0633\u062d",A.aUv)
A.aZr=w(["","\ufd5c","",""],x.s)
A.a9e=new B.Q("ARABIC LIGATURE SEEN WITH HAH WITH JEEM","\u0633\u062d\u062c",A.aZr)
A.b2Y=w(["","\ufd31","\ufce8",""],x.s)
A.a8Z=new B.Q("ARABIC LIGATURE SEEN WITH HEH","\u0633\u0647",A.b2Y)
A.b2v=w(["\ufc1c","\ufcad","\ufd34",""],x.s)
A.a7E=new B.Q("ARABIC LIGATURE SEEN WITH JEEM","\u0633\u062c",A.b2v)
A.b65=w(["","","","\ufd5e"],x.s)
A.a6Y=new B.Q(y.i,"\u0633\u062c\u0649",A.b65)
A.b68=w(["","\ufd5d","",""],x.s)
A.a6V=new B.Q("ARABIC LIGATURE SEEN WITH JEEM WITH HAH","\u0633\u062c\u062d",A.b68)
A.aZG=w(["\ufc1e","\ufcaf","\ufd36",""],x.s)
A.a95=new B.Q("ARABIC LIGATURE SEEN WITH KHAH","\u0633\u062e",A.aZG)
A.b_O=w(["","","","\ufda8"],x.s)
A.a61=new B.Q(y.v,"\u0633\u062e\u0649",A.b_O)
A.aFn=w(["","","","\ufdc6"],x.s)
A.a5E=new B.Q("ARABIC LIGATURE SEEN WITH KHAH WITH YEH","\u0633\u062e\u064a",A.aFn)
A.b22=w(["\ufc1f","\ufcb0","\ufce7",""],x.s)
A.a7v=new B.Q("ARABIC LIGATURE SEEN WITH MEEM","\u0633\u0645",A.b22)
A.b1d=w(["","\ufd60","","\ufd5f"],x.s)
A.a6g=new B.Q("ARABIC LIGATURE SEEN WITH MEEM WITH HAH","\u0633\u0645\u062d",A.b1d)
A.b1O=w(["","\ufd61","",""],x.s)
A.a78=new B.Q("ARABIC LIGATURE SEEN WITH MEEM WITH JEEM","\u0633\u0645\u062c",A.b1O)
A.aah=w(["","\ufd63","","\ufd62"],x.s)
A.a6x=new B.Q("ARABIC LIGATURE SEEN WITH MEEM WITH MEEM","\u0633\u0645\u0645",A.aah)
A.b3k=w(["\ufd0e","","","\ufd2a"],x.s)
A.a8R=new B.Q("ARABIC LIGATURE SEEN WITH REH","\u0633\u0631",A.b3k)
A.b_W=w(["\ufcfc","","","\ufd18"],x.s)
A.a8M=new B.Q("ARABIC LIGATURE SEEN WITH YEH","\u0633\u064a",A.b_W)
A.aY0=w(["\ufc5e","\ufc5e","\ufc5e","\ufc5e"],x.s)
A.a6B=new B.Q(y.H,"(?:\u064c\u0651|\u0651\u064c)",A.aY0)
A.aUY=w(["\ufc5f","\ufc5f","\ufc5f","\ufc5f"],x.s)
A.a8J=new B.Q(y.x,"(?:\u064d\u0651|\u0651\u064d)",A.aUY)
A.aK5=w(["\ufc60","\ufc60","\ufc60","\ufc60"],x.s)
A.a5r=new B.Q(y.n,"(?:\u064e\u0651|\u0651\u064e)",A.aK5)
A.aHF=w(["\ufc61","\ufc61","\ufc61","\ufc61"],x.s)
A.a9p=new B.Q(y.F,"(?:\u064f\u0651|\u0651\u064f)",A.aHF)
A.b1L=w(["\ufc62","\ufc62","\ufc62","\ufc62"],x.s)
A.a7h=new B.Q(y.Q,"(?:\u0650\u0651|\u0651\u0650)",A.b1L)
A.b3j=w(["\ufc63","","",""],x.s)
A.a9G=new B.Q(y.p,"(?:\u0651\u0670|\u0670\u0651)",A.b3j)
A.Gd=w(["\ufcf2","\ufcf2","\ufcf2","\ufcf2"],x.s)
A.a5P=new B.Q(y.e,"\u0640(?:\u064e\u0651|\u0651\u064e)",A.Gd)
A.GQ=w(["\ufcf3","\ufcf3","\ufcf3","\ufcf3"],x.s)
A.a7f=new B.Q(y.r,"\u0640(?:\u064f\u0651|\u0651\u064f)",A.GQ)
A.Hh=w(["\ufcf4","\ufcf4","\ufcf4","\ufcf4"],x.s)
A.a91=new B.Q(y.T,"\u0640(?:\u0650\u0651|\u0651\u0650)",A.Hh)
A.a7d=new B.Q("ARABIC LIGATURE SHADDA WITH FATHA","\u0640(?:\u064e\u0651|\u0651\u064e)",A.Gd)
A.a79=new B.Q("ARABIC LIGATURE SHADDA WITH DAMMA","\u0640(?:\u064f\u0651|\u0651\u064f)",A.GQ)
A.a6p=new B.Q("ARABIC LIGATURE SHADDA WITH KASRA","\u0640(?:\u0650\u0651|\u0651\u0650)",A.Hh)
A.b44=w(["\ufcfd","","","\ufd19"],x.s)
A.a80=new B.Q("ARABIC LIGATURE SHEEN WITH ALEF MAKSURA","\u0634\u0649",A.b44)
A.aYM=w(["\ufd0a","\ufd2e","\ufd38","\ufd26"],x.s)
A.a5Y=new B.Q("ARABIC LIGATURE SHEEN WITH HAH","\u0634\u062d",A.aYM)
A.aZc=w(["","\ufd68","","\ufd67"],x.s)
A.a7Y=new B.Q("ARABIC LIGATURE SHEEN WITH HAH WITH MEEM","\u0634\u062d\u0645",A.aZc)
A.aVc=w(["","","","\ufdaa"],x.s)
A.a8v=new B.Q("ARABIC LIGATURE SHEEN WITH HAH WITH YEH","\u0634\u062d\u064a",A.aVc)
A.aUB=w(["","\ufd32","\ufcea",""],x.s)
A.a8y=new B.Q("ARABIC LIGATURE SHEEN WITH HEH","\u0634\u0647",A.aUB)
A.b4e=w(["\ufd09","\ufd2d","\ufd37","\ufd25"],x.s)
A.a6s=new B.Q("ARABIC LIGATURE SHEEN WITH JEEM","\u0634\u062c",A.b4e)
A.aWm=w(["","","","\ufd69"],x.s)
A.a98=new B.Q("ARABIC LIGATURE SHEEN WITH JEEM WITH YEH","\u0634\u062c\u064a",A.aWm)
A.aWl=w(["\ufd0b","\ufd2f","\ufd39","\ufd27"],x.s)
A.a5T=new B.Q("ARABIC LIGATURE SHEEN WITH KHAH","\u0634\u062e",A.aWl)
A.aE3=w(["\ufd0c","\ufd30","\ufce9","\ufd28"],x.s)
A.a6k=new B.Q("ARABIC LIGATURE SHEEN WITH MEEM","\u0634\u0645",A.aE3)
A.aXy=w(["","\ufd6b","","\ufd6a"],x.s)
A.a7X=new B.Q(y.b,"\u0634\u0645\u062e",A.aXy)
A.b6B=w(["","\ufd6d","","\ufd6c"],x.s)
A.a7u=new B.Q(y.f,"\u0634\u0645\u0645",A.b6B)
A.aY4=w(["\ufd0d","","","\ufd29"],x.s)
A.a8s=new B.Q("ARABIC LIGATURE SHEEN WITH REH","\u0634\u0631",A.aY4)
A.aZS=w(["\ufcfe","","","\ufd1a"],x.s)
A.a7i=new B.Q("ARABIC LIGATURE SHEEN WITH YEH","\u0634\u064a",A.aZS)
A.b1H=w(["\ufcf5","","","\ufd11"],x.s)
A.a8k=new B.Q("ARABIC LIGATURE TAH WITH ALEF MAKSURA","\u0637\u0649",A.b1H)
A.b5e=w(["\ufc26","\ufcb8","",""],x.s)
A.a8g=new B.Q("ARABIC LIGATURE TAH WITH HAH","\u0637\u062d",A.b5e)
A.aZF=w(["\ufc27","\ufd33","\ufd3a",""],x.s)
A.a6R=new B.Q("ARABIC LIGATURE TAH WITH MEEM","\u0637\u0645",A.aZF)
A.b4i=w(["","\ufd72","","\ufd71"],x.s)
A.a5S=new B.Q("ARABIC LIGATURE TAH WITH MEEM WITH HAH","\u0637\u0645\u062d",A.b4i)
A.b4_=w(["","\ufd73","",""],x.s)
A.a9b=new B.Q("ARABIC LIGATURE TAH WITH MEEM WITH MEEM","\u0637\u0645\u0645",A.b4_)
A.aPM=w(["","","","\ufd74"],x.s)
A.a5q=new B.Q("ARABIC LIGATURE TAH WITH MEEM WITH YEH","\u0637\u0645\u064a",A.aPM)
A.atC=w(["\ufcf6","","","\ufd12"],x.s)
A.a8b=new B.Q("ARABIC LIGATURE TAH WITH YEH","\u0637\u064a",A.atC)
A.amG=w(["\ufc0f","","","\ufc74"],x.s)
A.a82=new B.Q("ARABIC LIGATURE TEH WITH ALEF MAKSURA","\u062a\u0649",A.amG)
A.b03=w(["\ufc0c","\ufca2","",""],x.s)
A.a7F=new B.Q("ARABIC LIGATURE TEH WITH HAH","\u062a\u062d",A.b03)
A.b2a=w(["","\ufd52","","\ufd51"],x.s)
A.a8x=new B.Q("ARABIC LIGATURE TEH WITH HAH WITH JEEM","\u062a\u062d\u062c",A.b2a)
A.aHo=w(["","\ufd53","",""],x.s)
A.a9R=new B.Q("ARABIC LIGATURE TEH WITH HAH WITH MEEM","\u062a\u062d\u0645",A.aHo)
A.b1N=w(["","\ufca5","\ufce4",""],x.s)
A.a9L=new B.Q("ARABIC LIGATURE TEH WITH HEH","\u062a\u0647",A.b1N)
A.aWq=w(["\ufc0b","\ufca1","",""],x.s)
A.a7_=new B.Q("ARABIC LIGATURE TEH WITH JEEM","\u062a\u062c",A.aWq)
A.b3R=w(["","","","\ufda0"],x.s)
A.a6m=new B.Q(y.g,"\u062a\u062c\u0649",A.b3R)
A.aY8=w(["","\ufd50","",""],x.s)
A.a6c=new B.Q("ARABIC LIGATURE TEH WITH JEEM WITH MEEM","\u062a\u062c\u0645",A.aY8)
A.aWk=w(["","","","\ufd9f"],x.s)
A.a9m=new B.Q("ARABIC LIGATURE TEH WITH JEEM WITH YEH","\u062a\u062c\u064a",A.aWk)
A.azb=w(["\ufc0d","\ufca3","",""],x.s)
A.a8G=new B.Q("ARABIC LIGATURE TEH WITH KHAH","\u062a\u062e",A.azb)
A.b3X=w(["","","","\ufda2"],x.s)
A.a6y=new B.Q(y.L,"\u062a\u062e\u0649",A.b3X)
A.b5T=w(["","\ufd54","",""],x.s)
A.a77=new B.Q("ARABIC LIGATURE TEH WITH KHAH WITH MEEM","\u062a\u062e\u0645",A.b5T)
A.aYg=w(["","","","\ufda1"],x.s)
A.a6E=new B.Q("ARABIC LIGATURE TEH WITH KHAH WITH YEH","\u062a\u062e\u064a",A.aYg)
A.b5f=w(["\ufc0e","\ufca4","\ufce3","\ufc72"],x.s)
A.a9F=new B.Q("ARABIC LIGATURE TEH WITH MEEM","\u062a\u0645",A.b5f)
A.b5M=w(["","","","\ufda4"],x.s)
A.a6j=new B.Q(y.u,"\u062a\u0645\u0649",A.b5M)
A.aHs=w(["","\ufd56","",""],x.s)
A.a8z=new B.Q("ARABIC LIGATURE TEH WITH MEEM WITH HAH","\u062a\u0645\u062d",A.aHs)
A.b_x=w(["","\ufd55","",""],x.s)
A.a8Q=new B.Q("ARABIC LIGATURE TEH WITH MEEM WITH JEEM","\u062a\u0645\u062c",A.b_x)
A.b4l=w(["","\ufd57","",""],x.s)
A.a83=new B.Q("ARABIC LIGATURE TEH WITH MEEM WITH KHAH","\u062a\u0645\u062e",A.b4l)
A.aZ9=w(["","","","\ufda3"],x.s)
A.a9H=new B.Q("ARABIC LIGATURE TEH WITH MEEM WITH YEH","\u062a\u0645\u064a",A.aZ9)
A.b0l=w(["","","","\ufc73"],x.s)
A.a7B=new B.Q("ARABIC LIGATURE TEH WITH NOON","\u062a\u0646",A.b0l)
A.b2x=w(["","","","\ufc70"],x.s)
A.a8N=new B.Q("ARABIC LIGATURE TEH WITH REH","\u062a\u0631",A.b2x)
A.b0M=w(["\ufc10","","","\ufc75"],x.s)
A.a9B=new B.Q("ARABIC LIGATURE TEH WITH YEH","\u062a\u064a",A.b0M)
A.b_D=w(["","","","\ufc71"],x.s)
A.a9S=new B.Q("ARABIC LIGATURE TEH WITH ZAIN","\u062a\u0632",A.b_D)
A.b26=w(["\ufc5b","","",""],x.s)
A.a6K=new B.Q(y.I,"\u0630\u0670",A.b26)
A.aNw=w(["\ufc13","","","\ufc7a"],x.s)
A.a5w=new B.Q("ARABIC LIGATURE THEH WITH ALEF MAKSURA","\u062b\u0649",A.aNw)
A.aWD=w(["","","\ufce6",""],x.s)
A.a7M=new B.Q("ARABIC LIGATURE THEH WITH HEH","\u062b\u0647",A.aWD)
A.aX1=w(["\ufc11","","",""],x.s)
A.a99=new B.Q("ARABIC LIGATURE THEH WITH JEEM","\u062b\u062c",A.aX1)
A.aG3=w(["\ufc12","\ufca6","\ufce5","\ufc78"],x.s)
A.a9T=new B.Q("ARABIC LIGATURE THEH WITH MEEM","\u062b\u0645",A.aG3)
A.b4u=w(["","","","\ufc79"],x.s)
A.a9d=new B.Q("ARABIC LIGATURE THEH WITH NOON","\u062b\u0646",A.b4u)
A.aXJ=w(["","","","\ufc76"],x.s)
A.a9I=new B.Q("ARABIC LIGATURE THEH WITH REH","\u062b\u0631",A.aXJ)
A.b2A=w(["\ufc14","","","\ufc7b"],x.s)
A.a9Q=new B.Q("ARABIC LIGATURE THEH WITH YEH","\u062b\u064a",A.b2A)
A.b38=w(["","","","\ufc77"],x.s)
A.a7j=new B.Q("ARABIC LIGATURE THEH WITH ZAIN","\u062b\u0632",A.b38)
A.b5r=w(["\ufbf9","\ufbfb","","\ufbfa"],x.s)
A.a6z=new B.Q(y.M,"\u0626\u0649",A.b5r)
A.aVq=w(["\ufc59","","","\ufc95"],x.s)
A.a75=new B.Q("ARABIC LIGATURE YEH WITH ALEF MAKSURA","\u064a\u0649",A.aVq)
A.b28=w(["\ufc56","\ufcdb","",""],x.s)
A.a9j=new B.Q("ARABIC LIGATURE YEH WITH HAH","\u064a\u062d",A.b28)
A.aZx=w(["","","","\ufdae"],x.s)
A.a9a=new B.Q("ARABIC LIGATURE YEH WITH HAH WITH YEH","\u064a\u062d\u064a",A.aZx)
A.b5i=w(["\ufbec","","","\ufbed"],x.s)
A.a5x=new B.Q(y.A,"\u0626\u06d5",A.b5i)
A.b6s=w(["\ufbea","","","\ufbeb"],x.s)
A.a9k=new B.Q(y.j,"\u0626\u0627",A.b6s)
A.b4J=w(["\ufc03","","","\ufc68"],x.s)
A.a8I=new B.Q(y.R,"\u0626\u0649",A.b4J)
A.atg=w(["\ufbf6","\ufbf8","","\ufbf7"],x.s)
A.a5G=new B.Q(y.O,"\u0626\u06d0",A.atg)
A.aYE=w(["\ufc01","\ufc98","",""],x.s)
A.a8D=new B.Q(y.V,"\u0626\u062d",A.aYE)
A.b40=w(["","\ufc9b","\ufce0",""],x.s)
A.a8h=new B.Q(y.U,"\u0626\u0647",A.b40)
A.b0V=w(["\ufc00","\ufc97","",""],x.s)
A.a7P=new B.Q(y.q,"\u0626\u062c",A.b0V)
A.b5J=w(["","\ufc99","",""],x.s)
A.a9N=new B.Q(y.S,"\u0626\u062e",A.b5J)
A.b6_=w(["\ufc02","\ufc9a","\ufcdf","\ufc66"],x.s)
A.a96=new B.Q(y.o,"\u0626\u0645",A.b6_)
A.b_E=w(["","","","\ufc67"],x.s)
A.a7m=new B.Q(y.D,"\u0626\u0646",A.b_E)
A.b1V=w(["\ufbf2","","","\ufbf3"],x.s)
A.a7k=new B.Q(y.W,"\u0626\u06c6",A.b1V)
A.aFp=w(["","","","\ufc64"],x.s)
A.a8S=new B.Q(y.a,"\u0626\u0631",A.aFp)
A.aXr=w(["\ufbf0","","","\ufbf1"],x.s)
A.a7w=new B.Q(y.X,"\u0626\u06c7",A.aXr)
A.aVJ=w(["\ufbee","","","\ufbef"],x.s)
A.a8E=new B.Q(y.aK,"\u0626\u0648",A.aVJ)
A.aFq=w(["\ufc04","","","\ufc69"],x.s)
A.a6N=new B.Q(y.cN,"\u0626\u064a",A.aFq)
A.b3B=w(["\ufbf4","","","\ufbf5"],x.s)
A.a6q=new B.Q(y.aQ,"\u0626\u06c8",A.b3B)
A.b2z=w(["","","","\ufc65"],x.s)
A.a7G=new B.Q(y.Z,"\u0626\u0632",A.b2z)
A.b3O=w(["","\ufcde","\ufcf1",""],x.s)
A.a85=new B.Q("ARABIC LIGATURE YEH WITH HEH","\u064a\u0647",A.b3O)
A.b4T=w(["\ufc55","\ufcda","",""],x.s)
A.a7D=new B.Q("ARABIC LIGATURE YEH WITH JEEM","\u064a\u062c",A.b4T)
A.b5q=w(["","","","\ufdaf"],x.s)
A.a5J=new B.Q("ARABIC LIGATURE YEH WITH JEEM WITH YEH","\u064a\u062c\u064a",A.b5q)
A.b08=w(["\ufc57","\ufcdc","",""],x.s)
A.a6i=new B.Q("ARABIC LIGATURE YEH WITH KHAH","\u064a\u062e",A.b08)
A.aZv=w(["\ufc58","\ufcdd","\ufcf0","\ufc93"],x.s)
A.a5C=new B.Q("ARABIC LIGATURE YEH WITH MEEM","\u064a\u0645",A.aZv)
A.b5m=w(["","\ufd9d","","\ufd9c"],x.s)
A.a71=new B.Q("ARABIC LIGATURE YEH WITH MEEM WITH MEEM","\u064a\u0645\u0645",A.b5m)
A.amq=w(["","","","\ufdb0"],x.s)
A.a9o=new B.Q("ARABIC LIGATURE YEH WITH MEEM WITH YEH","\u064a\u0645\u064a",A.amq)
A.b3r=w(["","","","\ufc94"],x.s)
A.a7l=new B.Q("ARABIC LIGATURE YEH WITH NOON","\u064a\u0646",A.b3r)
A.aXd=w(["","","","\ufc91"],x.s)
A.a6D=new B.Q("ARABIC LIGATURE YEH WITH REH","\u064a\u0631",A.aXd)
A.b3W=w(["\ufc5a","","","\ufc96"],x.s)
A.a5A=new B.Q("ARABIC LIGATURE YEH WITH YEH","\u064a\u064a",A.b3W)
A.b4Y=w(["","","","\ufc92"],x.s)
A.a64=new B.Q("ARABIC LIGATURE YEH WITH ZAIN","\u064a\u0632",A.b4Y)
A.aYH=w(["\ufc28","\ufcb9","\ufd3b",""],x.s)
A.a7e=new B.Q("ARABIC LIGATURE ZAH WITH MEEM","\u0638\u0645",A.aYH)
A.aXE=w([A.a6T,A.a7U,A.a6b,A.a69,A.a6l,A.a9E,A.a8i,A.a7W,A.a6G,A.a8o,A.a5K,A.a5W,A.a6L,A.a5s,A.a8W,A.a7K,A.a7z,A.a81,A.a5F,A.a5z,A.a6n,A.a8j,A.a9t,A.a6W,A.a87,A.a6C,A.a6H,A.a5Z,A.a8_,A.a5u,A.a9W,A.a7N,A.a7R,A.a9i,A.a7n,A.a6e,A.a8L,A.a9c,A.a6r,A.a8B,A.a5L,A.a5N,A.a9h,A.a9C,A.a7b,A.a9_,A.a7r,A.a7y,A.a8T,A.a7S,A.a6X,A.a9u,A.a8n,A.a8O,A.a97,A.a6w,A.a7Q,A.a9K,A.a7A,A.a8C,A.a7J,A.a7x,A.a7a,A.a6P,A.a9M,A.a8Y,A.a8F,A.a9l,A.a6a,A.a9f,A.a6Z,A.a8q,A.a8A,A.a67,A.a63,A.a8V,A.a6A,A.a5p,A.a62,A.a5v,A.a5M,A.a7t,A.a7c,A.a5t,A.a6S,A.a7C,A.a72,A.a6M,A.a9w,A.a8P,A.a5B,A.a8w,A.a9q,A.a5Q,A.a8X,A.a6v,A.a9g,A.a94,A.a5H,A.a8c,A.a6I,A.a8p,A.a9s,A.a5V,A.a6o,A.a7H,A.a6h,A.a6f,A.a7Z,A.a8K,A.a5U,A.a70,A.a6d,A.a7O,A.a6U,A.a6u,A.a6t,A.a89,A.a6J,A.a9n,A.a7q,A.a8t,A.a6O,A.a9y,A.a9O,A.a9U,A.a7V,A.a8H,A.a65,A.a6_,A.a6F,A.a60,A.a8U,A.a8r,A.a88,A.a5I,A.a92,A.a5O,A.a9V,A.a93,A.a8m,A.a5D,A.a8u,A.a74,A.a90,A.a6Q,A.a9x,A.a7T,A.a9v,A.a7o,A.a9D,A.a73,A.a7L,A.a8d,A.a5R,A.a9A,A.a8l,A.a8f,A.a7p,A.a5X,A.a9r,A.a7I,A.a8e,A.a7s,A.a5y,A.a66,A.a76,A.a7g,A.a9J,A.a86,A.a9z,A.a8a,A.a68,A.a84,A.a9P,A.a9e,A.a8Z,A.a7E,A.a6Y,A.a6V,A.a95,A.a61,A.a5E,A.a7v,A.a6g,A.a78,A.a6x,A.a8R,A.a8M,A.a6B,A.a8J,A.a5r,A.a9p,A.a7h,A.a9G,A.a5P,A.a7f,A.a91,A.a7d,A.a79,A.a6p,A.a80,A.a5Y,A.a7Y,A.a8v,A.a8y,A.a6s,A.a98,A.a5T,A.a6k,A.a7X,A.a7u,A.a8s,A.a7i,A.a8k,A.a8g,A.a6R,A.a5S,A.a9b,A.a5q,A.a8b,A.a82,A.a7F,A.a8x,A.a9R,A.a9L,A.a7_,A.a6m,A.a6c,A.a9m,A.a8G,A.a6y,A.a77,A.a6E,A.a9F,A.a6j,A.a8z,A.a8Q,A.a83,A.a9H,A.a7B,A.a8N,A.a9B,A.a9S,A.a6K,A.a5w,A.a7M,A.a99,A.a9T,A.a9d,A.a9I,A.a9Q,A.a7j,A.a6z,A.a75,A.a9j,A.a9a,A.a5x,A.a9k,A.a8I,A.a5G,A.a8D,A.a8h,A.a7P,A.a9N,A.a96,A.a7m,A.a7k,A.a8S,A.a7w,A.a8E,A.a6N,A.a6q,A.a7G,A.a85,A.a7D,A.a5J,A.a6i,A.a5C,A.a71,A.a9o,A.a7l,A.a6D,A.a5A,A.a64,A.a7e],C.a3("y<Q>"))
A.b9A={"\u0621":0,"\u0622":1,"\u0623":2,"\u0624":3,"\u0625":4,"\u0626":5,"\u0627":6,"\u0628":7,"\u0629":8,"\u062a":9,"\u062b":10,"\u062c":11,"\u062d":12,"\u062e":13,"\u062f":14,"\u0630":15,"\u0631":16,"\u0632":17,"\u0633":18,"\u0634":19,"\u0635":20,"\u0636":21,"\u0637":22,"\u0638":23,"\u0639":24,"\u063a":25,"\u0640":26,"\u0641":27,"\u0642":28,"\u0643":29,"\u0644":30,"\u0645":31,"\u0646":32,"\u0647":33,"\u0648":34,"\u0649":35,"\u064a":36,"\u0671":37,"\u0677":38,"\u0679":39,"\u067a":40,"\u067b":41,"\u067e":42,"\u067f":43,"\u0680":44,"\u0683":45,"\u0684":46,"\u0686":47,"\u0687":48,"\u0688":49,"\u068c":50,"\u068d":51,"\u068e":52,"\u0691":53,"\u0698":54,"\u06a4":55,"\u06a6":56,"\u06a9":57,"\u06ad":58,"\u06af":59,"\u06b1":60,"\u06b3":61,"\u06ba":62,"\u06bb":63,"\u06be":64,"\u06c0":65,"\u06c1":66,"\u06c5":67,"\u06c6":68,"\u06c7":69,"\u06c8":70,"\u06c9":71,"\u06cb":72,"\u06cc":73,"\u06d0":74,"\u06d2":75,"\u06d3":76,"\u200d":77}
A.b_a=w(["\ufe80","","",""],x.s)
A.aZj=w(["\ufe81","","","\ufe82"],x.s)
A.aUd=w(["\ufe83","","","\ufe84"],x.s)
A.az9=w(["\ufe85","","","\ufe86"],x.s)
A.aYY=w(["\ufe87","","","\ufe88"],x.s)
A.b6j=w(["\ufe89","\ufe8b","\ufe8c","\ufe8a"],x.s)
A.aV8=w(["\ufe8d","","","\ufe8e"],x.s)
A.b1j=w(["\ufe8f","\ufe91","\ufe92","\ufe90"],x.s)
A.aYI=w(["\ufe93","","","\ufe94"],x.s)
A.b5u=w(["\ufe95","\ufe97","\ufe98","\ufe96"],x.s)
A.aVY=w(["\ufe99","\ufe9b","\ufe9c","\ufe9a"],x.s)
A.b1G=w(["\ufe9d","\ufe9f","\ufea0","\ufe9e"],x.s)
A.b4D=w(["\ufea1","\ufea3","\ufea4","\ufea2"],x.s)
A.b_h=w(["\ufea5","\ufea7","\ufea8","\ufea6"],x.s)
A.aYy=w(["\ufea9","","","\ufeaa"],x.s)
A.aZI=w(["\ufeab","","","\ufeac"],x.s)
A.aYk=w(["\ufead","","","\ufeae"],x.s)
A.b3U=w(["\ufeaf","","","\ufeb0"],x.s)
A.b3w=w(["\ufeb1","\ufeb3","\ufeb4","\ufeb2"],x.s)
A.b1S=w(["\ufeb5","\ufeb7","\ufeb8","\ufeb6"],x.s)
A.aUc=w(["\ufeb9","\ufebb","\ufebc","\ufeba"],x.s)
A.aty=w(["\ufebd","\ufebf","\ufec0","\ufebe"],x.s)
A.aYn=w(["\ufec1","\ufec3","\ufec4","\ufec2"],x.s)
A.aUl=w(["\ufec5","\ufec7","\ufec8","\ufec6"],x.s)
A.b6p=w(["\ufec9","\ufecb","\ufecc","\ufeca"],x.s)
A.b2V=w(["\ufecd","\ufecf","\ufed0","\ufece"],x.s)
A.b3M=w(["\u0640","\u0640","\u0640","\u0640"],x.s)
A.amp=w(["\ufed1","\ufed3","\ufed4","\ufed2"],x.s)
A.b5g=w(["\ufed5","\ufed7","\ufed8","\ufed6"],x.s)
A.b_Z=w(["\ufed9","\ufedb","\ufedc","\ufeda"],x.s)
A.aR4=w(["\ufedd","\ufedf","\ufee0","\ufede"],x.s)
A.aWa=w(["\ufee1","\ufee3","\ufee4","\ufee2"],x.s)
A.b1U=w(["\ufee5","\ufee7","\ufee8","\ufee6"],x.s)
A.b3E=w(["\ufee9","\ufeeb","\ufeec","\ufeea"],x.s)
A.b4Z=w(["\ufeed","","","\ufeee"],x.s)
A.b_o=w(["\ufeef","\ufbe8","\ufbe9","\ufef0"],x.s)
A.aU8=w(["\ufef1","\ufef3","\ufef4","\ufef2"],x.s)
A.aZo=w(["\ufb50","","","\ufb51"],x.s)
A.b1m=w(["\ufbdd","","",""],x.s)
A.b2Z=w(["\ufb66","\ufb68","\ufb69","\ufb67"],x.s)
A.b3m=w(["\ufb5e","\ufb60","\ufb61","\ufb5f"],x.s)
A.b6J=w(["\ufb52","\ufb54","\ufb55","\ufb53"],x.s)
A.b2J=w(["\ufb56","\ufb58","\ufb59","\ufb57"],x.s)
A.aWK=w(["\ufb62","\ufb64","\ufb65","\ufb63"],x.s)
A.b0x=w(["\ufb5a","\ufb5c","\ufb5d","\ufb5b"],x.s)
A.aYr=w(["\ufb76","\ufb78","\ufb79","\ufb77"],x.s)
A.b5j=w(["\ufb72","\ufb74","\ufb75","\ufb73"],x.s)
A.aZ_=w(["\ufb7a","\ufb7c","\ufb7d","\ufb7b"],x.s)
A.b5a=w(["\ufb7e","\ufb80","\ufb81","\ufb7f"],x.s)
A.aUb=w(["\ufb88","","","\ufb89"],x.s)
A.b0t=w(["\ufb84","","","\ufb85"],x.s)
A.b5s=w(["\ufb82","","","\ufb83"],x.s)
A.aXG=w(["\ufb86","","","\ufb87"],x.s)
A.b3K=w(["\ufb8c","","","\ufb8d"],x.s)
A.b6K=w(["\ufb8a","","","\ufb8b"],x.s)
A.b55=w(["\ufb6a","\ufb6c","\ufb6d","\ufb6b"],x.s)
A.aU6=w(["\ufb6e","\ufb70","\ufb71","\ufb6f"],x.s)
A.aza=w(["\ufb8e","\ufb90","\ufb91","\ufb8f"],x.s)
A.b1W=w(["\ufbd3","\ufbd5","\ufbd6","\ufbd4"],x.s)
A.aZT=w(["\ufb92","\ufb94","\ufb95","\ufb93"],x.s)
A.b2c=w(["\ufb9a","\ufb9c","\ufb9d","\ufb9b"],x.s)
A.b_Q=w(["\ufb96","\ufb98","\ufb99","\ufb97"],x.s)
A.aVa=w(["\ufb9e","","","\ufb9f"],x.s)
A.b3y=w(["\ufba0","\ufba2","\ufba3","\ufba1"],x.s)
A.b2j=w(["\ufbaa","\ufbac","\ufbad","\ufbab"],x.s)
A.aYP=w(["\ufba4","","","\ufba5"],x.s)
A.aXo=w(["\ufba6","\ufba8","\ufba9","\ufba7"],x.s)
A.b_d=w(["\ufbe0","","","\ufbe1"],x.s)
A.b_m=w(["\ufbd9","","","\ufbda"],x.s)
A.b0i=w(["\ufbd7","","","\ufbd8"],x.s)
A.ajd=w(["\ufbdb","","","\ufbdc"],x.s)
A.b4j=w(["\ufbe2","","","\ufbe3"],x.s)
A.b6l=w(["\ufbde","","","\ufbdf"],x.s)
A.aXC=w(["\ufbfc","\ufbfe","\ufbff","\ufbfd"],x.s)
A.b_s=w(["\ufbe4","\ufbe6","\ufbe7","\ufbe5"],x.s)
A.aWr=w(["\ufbae","","","\ufbaf"],x.s)
A.aZ7=w(["\ufbb0","","","\ufbb1"],x.s)
A.atf=w(["\u200d","\u200d","\u200d","\u200d"],x.s)
A.iq=new C.c4(A.b9A,[A.b_a,A.aZj,A.aUd,A.az9,A.aYY,A.b6j,A.aV8,A.b1j,A.aYI,A.b5u,A.aVY,A.b1G,A.b4D,A.b_h,A.aYy,A.aZI,A.aYk,A.b3U,A.b3w,A.b1S,A.aUc,A.aty,A.aYn,A.aUl,A.b6p,A.b2V,A.b3M,A.amp,A.b5g,A.b_Z,A.aR4,A.aWa,A.b1U,A.b3E,A.b4Z,A.b_o,A.aU8,A.aZo,A.b1m,A.b2Z,A.b3m,A.b6J,A.b2J,A.aWK,A.b0x,A.aYr,A.b5j,A.aZ_,A.b5a,A.aUb,A.b0t,A.b5s,A.aXG,A.b3K,A.b6K,A.b55,A.aU6,A.aza,A.b1W,A.aZT,A.b2c,A.b_Q,A.aVa,A.b3y,A.b2j,A.aYP,A.aXo,A.b_d,A.b_m,A.b0i,A.ajd,A.b4j,A.b6l,A.aXC,A.b_s,A.aWr,A.aZ7,A.atf],C.a3("c4<i,A<i>>"))
A.b9L={[y.z]:0,"ARABIC LIGATURE JALLAJALALOUHOU":1,[y.l]:2,"ARABIC LIGATURE ALLAH":3,"ARABIC LIGATURE AKBAR":4,"ARABIC LIGATURE ALAYHE":5,"ARABIC LIGATURE MOHAMMAD":6,"ARABIC LIGATURE RASOUL":7,"ARABIC LIGATURE SALAM":8,"ARABIC LIGATURE SALLA":9,"ARABIC LIGATURE WASALLAM":10,"RIAL SIGN":11,"ARABIC LIGATURE LAM WITH ALEF":12,[y.B]:13,[y.E]:14,[y.N]:15,"ARABIC LIGATURE AIN WITH ALEF MAKSURA":16,"ARABIC LIGATURE AIN WITH JEEM":17,"ARABIC LIGATURE AIN WITH JEEM WITH MEEM":18,"ARABIC LIGATURE AIN WITH MEEM":19,[y.y]:20,"ARABIC LIGATURE AIN WITH MEEM WITH MEEM":21,"ARABIC LIGATURE AIN WITH MEEM WITH YEH":22,"ARABIC LIGATURE AIN WITH YEH":23,[y.k]:24,"ARABIC LIGATURE ALEF WITH FATHATAN":25,"ARABIC LIGATURE BEH WITH ALEF MAKSURA":26,"ARABIC LIGATURE BEH WITH HAH":27,"ARABIC LIGATURE BEH WITH HAH WITH YEH":28,"ARABIC LIGATURE BEH WITH HEH":29,"ARABIC LIGATURE BEH WITH JEEM":30,"ARABIC LIGATURE BEH WITH KHAH":31,"ARABIC LIGATURE BEH WITH KHAH WITH YEH":32,"ARABIC LIGATURE BEH WITH MEEM":33,"ARABIC LIGATURE BEH WITH NOON":34,"ARABIC LIGATURE BEH WITH REH":35,"ARABIC LIGATURE BEH WITH YEH":36,"ARABIC LIGATURE BEH WITH ZAIN":37,"ARABIC LIGATURE DAD WITH ALEF MAKSURA":38,"ARABIC LIGATURE DAD WITH HAH":39,[y.P]:40,"ARABIC LIGATURE DAD WITH HAH WITH YEH":41,"ARABIC LIGATURE DAD WITH JEEM":42,"ARABIC LIGATURE DAD WITH KHAH":43,"ARABIC LIGATURE DAD WITH KHAH WITH MEEM":44,"ARABIC LIGATURE DAD WITH MEEM":45,"ARABIC LIGATURE DAD WITH REH":46,"ARABIC LIGATURE DAD WITH YEH":47,"ARABIC LIGATURE FEH WITH ALEF MAKSURA":48,"ARABIC LIGATURE FEH WITH HAH":49,"ARABIC LIGATURE FEH WITH JEEM":50,"ARABIC LIGATURE FEH WITH KHAH":51,"ARABIC LIGATURE FEH WITH KHAH WITH MEEM":52,"ARABIC LIGATURE FEH WITH MEEM":53,"ARABIC LIGATURE FEH WITH MEEM WITH YEH":54,"ARABIC LIGATURE FEH WITH YEH":55,"ARABIC LIGATURE GHAIN WITH ALEF MAKSURA":56,"ARABIC LIGATURE GHAIN WITH JEEM":57,"ARABIC LIGATURE GHAIN WITH MEEM":58,[y.h]:59,[y.Y]:60,"ARABIC LIGATURE GHAIN WITH MEEM WITH YEH":61,"ARABIC LIGATURE GHAIN WITH YEH":62,"ARABIC LIGATURE HAH WITH ALEF MAKSURA":63,"ARABIC LIGATURE HAH WITH JEEM":64,"ARABIC LIGATURE HAH WITH JEEM WITH YEH":65,"ARABIC LIGATURE HAH WITH MEEM":66,[y.t]:67,"ARABIC LIGATURE HAH WITH MEEM WITH YEH":68,"ARABIC LIGATURE HAH WITH YEH":69,"ARABIC LIGATURE HEH WITH ALEF MAKSURA":70,"ARABIC LIGATURE HEH WITH JEEM":71,"ARABIC LIGATURE HEH WITH MEEM":72,"ARABIC LIGATURE HEH WITH MEEM WITH JEEM":73,"ARABIC LIGATURE HEH WITH MEEM WITH MEEM":74,[y.c]:75,"ARABIC LIGATURE HEH WITH YEH":76,"ARABIC LIGATURE JEEM WITH ALEF MAKSURA":77,"ARABIC LIGATURE JEEM WITH HAH":78,[y.s]:79,"ARABIC LIGATURE JEEM WITH HAH WITH YEH":80,"ARABIC LIGATURE JEEM WITH MEEM":81,[y._]:82,"ARABIC LIGATURE JEEM WITH MEEM WITH HAH":83,"ARABIC LIGATURE JEEM WITH MEEM WITH YEH":84,"ARABIC LIGATURE JEEM WITH YEH":85,"ARABIC LIGATURE KAF WITH ALEF":86,"ARABIC LIGATURE KAF WITH ALEF MAKSURA":87,"ARABIC LIGATURE KAF WITH HAH":88,"ARABIC LIGATURE KAF WITH JEEM":89,"ARABIC LIGATURE KAF WITH KHAH":90,"ARABIC LIGATURE KAF WITH LAM":91,"ARABIC LIGATURE KAF WITH MEEM":92,"ARABIC LIGATURE KAF WITH MEEM WITH MEEM":93,"ARABIC LIGATURE KAF WITH MEEM WITH YEH":94,"ARABIC LIGATURE KAF WITH YEH":95,"ARABIC LIGATURE KHAH WITH ALEF MAKSURA":96,"ARABIC LIGATURE KHAH WITH HAH":97,"ARABIC LIGATURE KHAH WITH JEEM":98,"ARABIC LIGATURE KHAH WITH MEEM":99,"ARABIC LIGATURE KHAH WITH YEH":100,"ARABIC LIGATURE LAM WITH ALEF MAKSURA":101,"ARABIC LIGATURE LAM WITH HAH":102,[y.C]:103,"ARABIC LIGATURE LAM WITH HAH WITH MEEM":104,"ARABIC LIGATURE LAM WITH HAH WITH YEH":105,"ARABIC LIGATURE LAM WITH HEH":106,"ARABIC LIGATURE LAM WITH JEEM":107,"ARABIC LIGATURE LAM WITH JEEM WITH JEEM":108,"ARABIC LIGATURE LAM WITH JEEM WITH MEEM":109,"ARABIC LIGATURE LAM WITH JEEM WITH YEH":110,"ARABIC LIGATURE LAM WITH KHAH":111,"ARABIC LIGATURE LAM WITH KHAH WITH MEEM":112,"ARABIC LIGATURE LAM WITH MEEM":113,"ARABIC LIGATURE LAM WITH MEEM WITH HAH":114,"ARABIC LIGATURE LAM WITH MEEM WITH YEH":115,"ARABIC LIGATURE LAM WITH YEH":116,"ARABIC LIGATURE MEEM WITH ALEF":117,"ARABIC LIGATURE MEEM WITH ALEF MAKSURA":118,"ARABIC LIGATURE MEEM WITH HAH":119,"ARABIC LIGATURE MEEM WITH HAH WITH JEEM":120,"ARABIC LIGATURE MEEM WITH HAH WITH MEEM":121,"ARABIC LIGATURE MEEM WITH HAH WITH YEH":122,"ARABIC LIGATURE MEEM WITH JEEM":123,"ARABIC LIGATURE MEEM WITH JEEM WITH HAH":124,"ARABIC LIGATURE MEEM WITH JEEM WITH KHAH":125,"ARABIC LIGATURE MEEM WITH JEEM WITH MEEM":126,"ARABIC LIGATURE MEEM WITH JEEM WITH YEH":127,"ARABIC LIGATURE MEEM WITH KHAH":128,"ARABIC LIGATURE MEEM WITH KHAH WITH JEEM":129,"ARABIC LIGATURE MEEM WITH KHAH WITH MEEM":130,"ARABIC LIGATURE MEEM WITH KHAH WITH YEH":131,"ARABIC LIGATURE MEEM WITH MEEM":132,"ARABIC LIGATURE MEEM WITH MEEM WITH YEH":133,"ARABIC LIGATURE MEEM WITH YEH":134,"ARABIC LIGATURE NOON WITH ALEF MAKSURA":135,"ARABIC LIGATURE NOON WITH HAH":136,[y.d]:137,"ARABIC LIGATURE NOON WITH HAH WITH MEEM":138,"ARABIC LIGATURE NOON WITH HAH WITH YEH":139,"ARABIC LIGATURE NOON WITH HEH":140,"ARABIC LIGATURE NOON WITH JEEM":141,[y.w]:142,"ARABIC LIGATURE NOON WITH JEEM WITH HAH":143,"ARABIC LIGATURE NOON WITH JEEM WITH MEEM":144,"ARABIC LIGATURE NOON WITH JEEM WITH YEH":145,"ARABIC LIGATURE NOON WITH KHAH":146,"ARABIC LIGATURE NOON WITH MEEM":147,[y.J]:148,"ARABIC LIGATURE NOON WITH MEEM WITH YEH":149,"ARABIC LIGATURE NOON WITH NOON":150,"ARABIC LIGATURE NOON WITH REH":151,"ARABIC LIGATURE NOON WITH YEH":152,"ARABIC LIGATURE NOON WITH ZAIN":153,"ARABIC LIGATURE QAF WITH ALEF MAKSURA":154,"ARABIC LIGATURE QAF WITH HAH":155,"ARABIC LIGATURE QAF WITH MEEM":156,"ARABIC LIGATURE QAF WITH MEEM WITH HAH":157,"ARABIC LIGATURE QAF WITH MEEM WITH MEEM":158,"ARABIC LIGATURE QAF WITH MEEM WITH YEH":159,"ARABIC LIGATURE QAF WITH YEH":160,[y.m]:161,[y.G]:162,"ARABIC LIGATURE SAD WITH ALEF MAKSURA":163,"ARABIC LIGATURE SAD WITH HAH":164,"ARABIC LIGATURE SAD WITH HAH WITH HAH":165,"ARABIC LIGATURE SAD WITH HAH WITH YEH":166,"ARABIC LIGATURE SAD WITH KHAH":167,"ARABIC LIGATURE SAD WITH MEEM":168,"ARABIC LIGATURE SAD WITH MEEM WITH MEEM":169,"ARABIC LIGATURE SAD WITH REH":170,"ARABIC LIGATURE SAD WITH YEH":171,[y.K]:172,"ARABIC LIGATURE SEEN WITH ALEF MAKSURA":173,"ARABIC LIGATURE SEEN WITH HAH":174,"ARABIC LIGATURE SEEN WITH HAH WITH JEEM":175,"ARABIC LIGATURE SEEN WITH HEH":176,"ARABIC LIGATURE SEEN WITH JEEM":177,[y.i]:178,"ARABIC LIGATURE SEEN WITH JEEM WITH HAH":179,"ARABIC LIGATURE SEEN WITH KHAH":180,[y.v]:181,"ARABIC LIGATURE SEEN WITH KHAH WITH YEH":182,"ARABIC LIGATURE SEEN WITH MEEM":183,"ARABIC LIGATURE SEEN WITH MEEM WITH HAH":184,"ARABIC LIGATURE SEEN WITH MEEM WITH JEEM":185,"ARABIC LIGATURE SEEN WITH MEEM WITH MEEM":186,"ARABIC LIGATURE SEEN WITH REH":187,"ARABIC LIGATURE SEEN WITH YEH":188,"ARABIC LIGATURE SHADDA WITH DAMMA":189,[y.F]:190,[y.r]:191,[y.H]:192,"ARABIC LIGATURE SHADDA WITH FATHA":193,[y.n]:194,[y.e]:195,"ARABIC LIGATURE SHADDA WITH KASRA":196,[y.Q]:197,[y.T]:198,[y.x]:199,[y.p]:200,"ARABIC LIGATURE SHADDA WITH SUPERSCRIPT ALEF ISOLATED FORM":201,"ARABIC LIGATURE SHEEN WITH ALEF MAKSURA":202,"ARABIC LIGATURE SHEEN WITH HAH":203,"ARABIC LIGATURE SHEEN WITH HAH WITH MEEM":204,"ARABIC LIGATURE SHEEN WITH HAH WITH YEH":205,"ARABIC LIGATURE SHEEN WITH HEH":206,"ARABIC LIGATURE SHEEN WITH JEEM":207,"ARABIC LIGATURE SHEEN WITH JEEM WITH YEH":208,"ARABIC LIGATURE SHEEN WITH KHAH":209,"ARABIC LIGATURE SHEEN WITH MEEM":210,[y.b]:211,[y.f]:212,"ARABIC LIGATURE SHEEN WITH REH":213,"ARABIC LIGATURE SHEEN WITH YEH":214,"ARABIC LIGATURE TAH WITH ALEF MAKSURA":215,"ARABIC LIGATURE TAH WITH HAH":216,"ARABIC LIGATURE TAH WITH MEEM":217,"ARABIC LIGATURE TAH WITH MEEM WITH HAH":218,"ARABIC LIGATURE TAH WITH MEEM WITH MEEM":219,"ARABIC LIGATURE TAH WITH MEEM WITH YEH":220,"ARABIC LIGATURE TAH WITH YEH":221,"ARABIC LIGATURE TEH WITH ALEF MAKSURA":222,"ARABIC LIGATURE TEH WITH HAH":223,"ARABIC LIGATURE TEH WITH HAH WITH JEEM":224,"ARABIC LIGATURE TEH WITH HAH WITH MEEM":225,"ARABIC LIGATURE TEH WITH HEH":226,"ARABIC LIGATURE TEH WITH JEEM":227,[y.g]:228,"ARABIC LIGATURE TEH WITH JEEM WITH MEEM":229,"ARABIC LIGATURE TEH WITH JEEM WITH YEH":230,"ARABIC LIGATURE TEH WITH KHAH":231,[y.L]:232,"ARABIC LIGATURE TEH WITH KHAH WITH MEEM":233,"ARABIC LIGATURE TEH WITH KHAH WITH YEH":234,"ARABIC LIGATURE TEH WITH MEEM":235,[y.u]:236,"ARABIC LIGATURE TEH WITH MEEM WITH HAH":237,"ARABIC LIGATURE TEH WITH MEEM WITH JEEM":238,"ARABIC LIGATURE TEH WITH MEEM WITH KHAH":239,"ARABIC LIGATURE TEH WITH MEEM WITH YEH":240,"ARABIC LIGATURE TEH WITH NOON":241,"ARABIC LIGATURE TEH WITH REH":242,"ARABIC LIGATURE TEH WITH YEH":243,"ARABIC LIGATURE TEH WITH ZAIN":244,[y.I]:245,"ARABIC LIGATURE THEH WITH ALEF MAKSURA":246,"ARABIC LIGATURE THEH WITH HEH":247,"ARABIC LIGATURE THEH WITH JEEM":248,"ARABIC LIGATURE THEH WITH MEEM":249,"ARABIC LIGATURE THEH WITH NOON":250,"ARABIC LIGATURE THEH WITH REH":251,"ARABIC LIGATURE THEH WITH YEH":252,"ARABIC LIGATURE THEH WITH ZAIN":253,[y.M]:254,"ARABIC LIGATURE YEH WITH ALEF MAKSURA":255,"ARABIC LIGATURE YEH WITH HAH":256,"ARABIC LIGATURE YEH WITH HAH WITH YEH":257,[y.A]:258,[y.j]:259,[y.R]:260,[y.O]:261,[y.V]:262,[y.U]:263,[y.q]:264,[y.S]:265,[y.o]:266,[y.D]:267,[y.W]:268,[y.a]:269,[y.X]:270,[y.aK]:271,[y.cN]:272,[y.aQ]:273,[y.Z]:274,"ARABIC LIGATURE YEH WITH HEH":275,"ARABIC LIGATURE YEH WITH JEEM":276,"ARABIC LIGATURE YEH WITH JEEM WITH YEH":277,"ARABIC LIGATURE YEH WITH KHAH":278,"ARABIC LIGATURE YEH WITH MEEM":279,"ARABIC LIGATURE YEH WITH MEEM WITH MEEM":280,"ARABIC LIGATURE YEH WITH MEEM WITH YEH":281,"ARABIC LIGATURE YEH WITH NOON":282,"ARABIC LIGATURE YEH WITH REH":283,"ARABIC LIGATURE YEH WITH YEH":284,"ARABIC LIGATURE YEH WITH ZAIN":285,"ARABIC LIGATURE ZAH WITH MEEM":286}
A.Ms=new C.c4(A.b9L,[!1,!1,!1,!0,!1,!1,!1,!1,!1,!1,!1,!1,!0,!0,!0,!0,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1,!1],x.o)
A.bkI=new D.Gc(!0,null,null,null,null,null,F.c2,10,null,null,null,null,null,null,null,null,null,null,null,null)
A.bw3=new B.aS_(0,"start")
A.bw4=new B.aS0(0,"start")})();(function lazyInitializers(){var w=a.lazyFinal
w($,"bTM","bld",()=>C.bN("[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06dc\u06df-\u06e8\u06ea-\u06ed\u08d4-\u08e1\u08d4-\u08ed\u08e3-\u08ff]",!0,!0))})()};
(a=>{a["5hOLIvauBCZ1xKWttm65eSAyyTo="]=a.current})($__dart_deferred_initializers__);