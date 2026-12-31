((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,D={K8:function K8(d){this.a=d},a_n:function a_n(d){this.a=d},atf:function atf(){},axV:function axV(d,e){this.a=d
this.b=e},axZ:function axZ(d,e,f,g,h,i,j,k,l){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.f=_.e=null
_.w=_.r=$
_.x=h
_.y=i
_.z=j
_.Q=k
_.as=l
_.at=null
_.ax=0
_.ay=7},
bcu(d,e){return D.bPd(d,e)},
bPd(d,e){var x=0,w=A.r(y.h),v,u=2,t=[],s,r,q
var $async$bcu=A.n(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d(A.It(D.bPQ(),d,null,y.p,y.n),$async$bcu)
case 7:s=g
if(s!=null&&s.length<d.length){v=new A.UU(s,"image/jpeg")
x=1
break}u=2
x=6
break
case 4:u=3
q=t.pop()
x=6
break
case 3:x=2
break
case 6:v=new A.UU(d,e)
x=1
break
case 1:return A.p(v,w)
case 2:return A.o(t.at(-1),w)}})
return A.q($async$bcu,w)},
bM5(d){var x,w,v,u,t,s,r,q,p,o=null,n=E.bjj(d)
if(n==null)return o
x=E.btF(n)
if(Math.max(x.gbf(0),x.gap(0))>1500)x=x.gbf(0)>=x.gap(0)?E.bjf(x,o,F.th,1500):E.bjf(x,1500,F.th,o)
w=new Uint8Array(64)
v=new Uint8Array(64)
u=new Float32Array(64)
t=new Float32Array(64)
s=A.aR(65535,o,!1,y.j)
r=y.d
q=A.aR(65535,o,!1,r)
p=A.aR(64,o,!1,r)
r=A.aR(64,o,!1,r)
w=new D.axZ(w,v,u,t,s,q,p,r,new Int32Array(2048))
w.e=w.Hu(B.H8,B.nR)
w.f=w.Hu(B.GC,B.nR)
w.r=w.Hu(B.F8,B.Gn)
w.w=w.Hu(B.Gs,B.GH)
w.aF1()
w.aF7()
w.am0(80)
return w.aUJ(x,B.AV)},
bQn(d){switch(d.toLowerCase()){case"png":return"image/png"
case"webp":return"image/webp"
case"heic":return"image/heic"
case"heif":return"image/heif"
case"gif":return"image/gif"
default:return"image/jpeg"}}},B
J=c[1]
A=c[0]
C=c[2]
E=c[14]
F=c[21]
D=a.updateHolder(c[8],D)
B=c[22]
D.K8.prototype={
bx(d){return new D.K8(this.a)},
gbC(){return F.ae},
gp(d){return 4},
gcA(){return null},
h(d,e){var x
if(e>=0&&e<4){x=e<<3>>>0
x=C.j.dt((this.a&C.j.c0(255,x))>>>0,x)}else x=0
return x},
j(d,e,f){},
eF(d,e){},
gbE(d){return this.h(0,0)},
gU(d){return this.h(0,0)},
sU(d,e){},
ga0(){return this.h(0,1)},
sa0(d){},
ga3(d){return this.h(0,2)},
sa3(d,e){},
ga9(d){return this.h(0,3)},
gcU(){return this.ga9(this)/255},
gf7(){return E.fF(this)},
gT(d){return new E.eJ(this)},
l(d,e){var x,w,v=this
if(e==null)return!1
x=!1
if(y.o.b(e))if(e.gp(e)===v.gp(v)){x=e.gv(e)
w=A.F(v,A.m(v).i("u.E"))
x=x===A.ao(w)}return x},
gv(d){var x=A.F(this,A.m(this).i("u.E"))
return A.ao(x)},
$ici:1}
D.a_n.prototype={
ga9(d){return 255},
gcU(){return 1},
gp(d){return 3}}
D.atf.prototype={}
D.axV.prototype={
G(){return"JpegChroma."+this.b}}
D.axZ.prototype={
am0(d){d=C.j.B(C.j.an(d,1,100))
if(this.at===d)return
this.aF6(d<50?C.n.f6(5000/d):C.j.f6(200-d*2))
this.at=d},
aUJ(b0,b1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9=E.NF(!0,8192)
a8.rL(a9,216)
a8.rL(a9,224)
a9.hS(16)
a9.aH(74)
a9.aH(70)
a9.aH(73)
a9.aH(70)
a9.aH(0)
a9.aH(1)
a9.aH(1)
a9.aH(0)
a9.hS(1)
a9.hS(1)
a9.aH(0)
a9.aH(0)
a8.aPP(a9,b0.gqg())
a8.aPS(a9)
x=b0.gbf(0)
w=b0.gap(0)
a8.rL(a9,192)
a9.hS(17)
a9.aH(8)
a9.hS(w)
a9.hS(x)
a9.aH(3)
a9.aH(1)
x=b1===B.AV
a9.aH(x?17:34)
a9.aH(0)
a9.aH(2)
a9.aH(17)
a9.aH(1)
a9.aH(3)
a9.aH(17)
a9.aH(1)
a8.aPR(a9)
a8.rL(a9,218)
a9.hS(12)
a9.aH(3)
a9.aH(1)
a9.aH(0)
a9.aH(2)
a9.aH(17)
a9.aH(3)
a9.aH(17)
a9.aH(0)
a9.aH(63)
a9.aH(0)
a8.ax=0
a8.ay=7
v=b0.gbf(0)
u=b0.gap(0)
if(x){t=new Float32Array(64)
s=new Float32Array(64)
r=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=8)for(m=0;m<v;m+=8){a8.Bo(b0,m,n,v,u,t,s,r)
l=a8.e
k=a8.r
k===$&&A.a()
q=a8.pT(a9,t,x,q,l,k)
k=a8.f
l=a8.w
l===$&&A.a()
p=a8.pT(a9,s,w,p,k,l)
o=a8.pT(a9,r,w,o,a8.f,a8.w)}}else{x=y.f
t=J.hP(4,x)
for(j=0;j<4;++j)t[j]=new Float32Array(64)
s=J.hP(4,x)
for(j=0;j<4;++j)s[j]=new Float32Array(64)
r=J.hP(4,x)
for(j=0;j<4;++j)r[j]=new Float32Array(64)
i=new Float32Array(64)
h=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=16)for(l=n+8,m=0;m<v;m+=16){k=t[0]
g=s[0]
f=r[0]
a8.Bo(b0,m,n,v,u,k,g,f)
e=m+8
d=t[1]
a0=s[1]
a1=r[1]
a8.Bo(b0,e,n,v,u,d,a0,a1)
a2=t[2]
a3=s[2]
a4=r[2]
a8.Bo(b0,m,l,v,u,a2,a3,a4)
a5=t[3]
a6=s[3]
a7=r[3]
a8.Bo(b0,e,l,v,u,a5,a6,a7)
a8.a3o(i,g,a0,a3,a6)
a8.a3o(h,f,a1,a4,a7)
a7=a8.e
a4=a8.r
a4===$&&A.a()
q=a8.pT(a9,a5,x,a8.pT(a9,a2,x,a8.pT(a9,d,x,a8.pT(a9,k,x,q,a7,a4),a8.e,a8.r),a8.e,a8.r),a8.e,a8.r)
a4=a8.f
a7=a8.w
a7===$&&A.a()
p=a8.pT(a9,i,w,p,a4,a7)
o=a8.pT(a9,h,w,o,a8.f,a8.w)}}x=a8.ay
if(x>=0){++x
a8.pZ(a9,A.b([C.j.bX(1,x)-1,x],y.r))}a8.rL(a9,217)
return J.ch(C.E.gY(a9.c),0,a9.a)},
Bo(d,e,f,g,h,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i
for(x=this.as,w=a0.$flags|0,v=a1.$flags|0,u=a2.$flags|0,t=f+1,s=0;s<64;++s){r=s>>>3
q=f+r
p=e+(s&7)
if(q>=h)q-=t+r-h
if(p>=g)p-=p-g+1
o=d.a
n=o==null?null:o.bM(p,q,null)
if(n==null)n=new E.dD()
if(n.gbC()!==F.ae)n=n.lq(F.ae)
if(n.gp(n)>3){m=n.gcU()
l=1-m
n.sU(0,C.n.aQ(n.gU(n)*m+B.qX.h(0,0)*l))
n.sa0(C.n.aQ(n.ga0()*m+B.qX.h(0,0)*l))
n.sa3(0,C.n.aQ(n.ga3(n)*m+B.qX.h(0,0)*l))}k=C.n.B(n.gU(n))
j=C.n.B(n.ga0())
i=C.n.B(n.ga3(n))
o=C.j.L(x[k]+x[j+256]+x[i+512],16)
w&2&&A.l(a0)
a0[s]=o-128
o=C.j.L(x[k+768]+x[j+1024]+x[i+1280],16)
v&2&&A.l(a1)
a1[s]=o-128
o=C.j.L(x[k+1280]+x[j+1536]+x[i+1792],16)
u&2&&A.l(a2)
a2[s]=o-128}},
a3o(d,e,f,g,h){var x,w,v,u,t,s,r,q
for(x=d.$flags|0,w=0;w<64;++w){if(w<32)v=C.j.aB(w,8)<4?e:f
else v=C.j.aB(w,8)<4?g:h
u=(C.j.aW(C.j.aB(w,32),8)<<4>>>0)+(C.j.aB(w,4)<<1>>>0)
t=v[u]
s=v[u+1]
r=v[u+8]
q=v[u+9]
x&2&&A.l(d)
d[w]=(t+s+r+q)/4}},
rL(d,e){d.aH(255)
d.aH(e&255)},
aF6(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(x=g.a,w=x.$flags|0,v=0;v<64;++v){u=C.n.f6((B.b08[v]*d+50)/100)
if(u<1)u=1
else if(u>255)u=255
t=B.nZ[v]
w&2&&A.l(x)
x[t]=u}for(w=g.b,t=w.$flags|0,s=0;s<64;++s){r=C.n.f6((B.aJE[s]*d+50)/100)
if(r<1)r=1
else if(r>255)r=255
q=B.nZ[s]
t&2&&A.l(w)
w[q]=r}for(t=g.c,q=t.$flags|0,p=g.d,o=p.$flags|0,n=0,m=0;m<8;++m)for(l=0;l<8;++l){k=B.nZ[n]
j=x[k]
i=B.Gj[m]
h=B.Gj[l]
q&2&&A.l(t)
t[n]=1/(j*i*h*8)
k=w[k]
o&2&&A.l(p)
p[n]=1/(k*i*h*8);++n}},
Hu(d,e){var x,w,v,u,t,s=y.r,r=A.b([A.b([],s)],y.F)
for(x=0,w=0,v=1;v<=16;++v){for(u=1;u<=d[v];++u){t=e[w]
if(r.length<=t)C.m.sp(r,t+1)
r[t]=A.b([x,v],s);++w;++x}x*=2}return r},
aF1(){var x,w,v,u,t,s,r,q,p,o,n
for(x=this.y,w=this.x,v=y.r,u=1,t=2,s=1;s<=15;++s){for(r=u;r<t;++r){q=32767+r
x[q]=s
w[q]=A.b([r,s],v)}for(q=t-1,p=-q,o=-u;p<=o;++p){n=32767+p
x[n]=s
w[n]=A.b([q+p,s],v)}u=u<<1>>>0
t=t<<1>>>0}},
aF7(){var x,w,v
for(x=this.as,w=x.$flags|0,v=0;v<256;++v){w&2&&A.l(x)
x[v]=19595*v
x[v+256]=38470*v
x[v+512]=7471*v+32768
x[v+768]=-11059*v
x[v+1024]=-21709*v
x[v+1280]=32768*v+8421375
x[v+1536]=-27439*v
x[v+1792]=-5329*v}},
ayO(d4,d5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
for(x=d4.$flags|0,w=0,v=0;v<8;++v){u=d4[w]
t=w+1
s=d4[t]
r=w+2
q=d4[r]
p=w+3
o=d4[p]
n=w+4
m=d4[n]
l=w+5
k=d4[l]
j=w+6
i=d4[j]
h=w+7
g=d4[h]
f=u+g
e=u-g
d=s+i
a0=s-i
a1=q+k
a2=q-k
a3=o+m
a4=f+a3
a5=f-a3
a6=d+a1
x&2&&A.l(d4)
d4[w]=a4+a6
d4[n]=a4-a6
a7=(d-a1+a5)*0.707106781
d4[r]=a5+a7
d4[j]=a5-a7
a4=o-m+a2
a8=a0+e
a9=(a4-a8)*0.382683433
b0=0.5411961*a4+a9
b1=1.306562965*a8+a9
b2=(a2+a0)*0.707106781
b3=e+b2
b4=e-b2
d4[l]=b4+b0
d4[p]=b4-b0
d4[t]=b3+b1
d4[h]=b3-b1
w+=8}for(w=0,v=0;v<8;++v){u=d4[w]
t=w+8
s=d4[t]
r=w+16
q=d4[r]
p=w+24
o=d4[p]
n=w+32
m=d4[n]
l=w+40
k=d4[l]
j=w+48
i=d4[j]
h=w+56
g=d4[h]
b5=u+g
b6=u-g
b7=s+i
b8=s-i
b9=q+k
c0=q-k
c1=o+m
c2=b5+c1
c3=b5-c1
c4=b7+b9
x&2&&A.l(d4)
d4[w]=c2+c4
d4[n]=c2-c4
c5=(b7-b9+c3)*0.707106781
d4[r]=c3+c5
d4[j]=c3-c5
c2=o-m+c0
c6=b8+b6
c7=(c2-c6)*0.382683433
c8=0.5411961*c2+c7
c9=1.306562965*c6+c7
d0=(c0+b8)*0.707106781
d1=b6+d0
d2=b6-d0
d4[l]=d2+c8
d4[p]=d2-c8
d4[t]=d1+c9
d4[h]=d1-c9;++w}for(x=this.z,v=0;v<64;++v){d3=d4[v]*d5[v]
x[v]=d3>0?C.n.B(d3+0.5):C.n.B(d3-0.5)}return x},
aPP(d,e){var x,w
if(e.ga1(0))return
x=E.NF(!1,8192)
e.eC(0,x)
w=J.ch(C.E.gY(x.c),0,x.a)
this.rL(d,225)
d.hS(w.length+8)
d.jO(1165519206)
d.hS(0)
d.o2(w)},
aPS(d){var x,w,v
this.rL(d,219)
d.hS(132)
d.aH(0)
for(x=this.a,w=0;w<64;++w)d.aH(x[w])
d.aH(1)
for(x=this.b,v=0;v<64;++v)d.aH(x[v])},
aPR(d){var x,w,v,u,t,s,r,q
this.rL(d,196)
d.hS(418)
d.aH(0)
for(x=0;x<16;){++x
d.aH(B.H8[x])}for(w=0;w<=11;++w)d.aH(B.nR[w])
d.aH(16)
for(v=0;v<16;){++v
d.aH(B.F8[v])}for(u=0;u<=161;++u)d.aH(B.Gn[u])
d.aH(1)
for(t=0;t<16;){++t
d.aH(B.GC[t])}for(s=0;s<=11;++s)d.aH(B.nR[s])
d.aH(17)
for(r=0;r<16;){++r
d.aH(B.Gs[r])}for(q=0;q<=161;++q)d.aH(B.GH[q])},
pT(d,e,f,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=a2[0],h=a2[240],g=j.ayO(e,f)
for(x=j.Q,w=0;w<64;++w)x[B.nZ[w]]=g[w]
v=x[0]
v.toString
u=v-a0
if(u===0){t=a1[0]
t.toString
j.pZ(d,t)}else{s=32767+u
a1.toString
t=j.y[s]
t.toString
t=a1[t]
t.toString
j.pZ(d,t)
t=j.x[s]
t.toString
j.pZ(d,t)}r=63
for(;;){if(!(r>0&&x[r]===0))break;--r}if(r===0){i.toString
j.pZ(d,i)
return v}for(t=j.y,q=j.x,p=1;p<=r;){o=p
for(;;){if(!(x[o]===0&&o<=r))break;++o}n=o-p
if(n>=16){m=C.j.L(n,4)
for(l=1;l<=m;++l){h.toString
j.pZ(d,h)}n&=15}k=x[o]
k.toString
s=32767+k
k=t[s]
k.toString
k=a2[(n<<4>>>0)+k]
k.toString
j.pZ(d,k)
k=q[s]
k.toString
j.pZ(d,k)
p=o+1}if(r!==63){i.toString
j.pZ(d,i)}return v},
pZ(d,e){var x,w=this,v=e[0],u=e[1]-1
while(u>=0){if((v&C.j.bX(1,u))>>>0!==0)w.ax=(w.ax|C.j.bX(1,w.ay))>>>0;--u
if(--w.ay<0){x=w.ax
if(x===255){d.aH(255)
d.aH(0)}else d.aH(x)
w.ay=7
w.ax=0}}}}
var z=a.updateTypes(["bg?(bg)"]);(function installTearOffs(){var x=a._static_1
x(D,"bPQ","bM5",0)})();(function inheritance(){var x=a.inherit
x(D.K8,A.u)
x(D.a_n,D.K8)
x(D.atf,A.K)
x(D.axV,A.pJ)
x(D.axZ,D.atf)})()
A.pU(b.typeUniverse,JSON.parse('{"K8":{"ci":[],"u":["ap"],"u.E":"ap"},"a_n":{"ci":[],"u":["ap"],"u.E":"ap"}}'))
var y={o:A.a5("ci"),f:A.a5("a12"),r:A.a5("y<t>"),F:A.a5("y<A<t>?>"),h:A.a5("+bytes,mimeType(bg,h)"),p:A.a5("bg"),j:A.a5("A<t>?"),n:A.a5("bg?"),d:A.a5("t?")};(function constants(){var x=a.makeConstList
B.qX=new D.a_n(4294967295)
B.AV=new D.axV(0,"yuv444")
B.F8=x([0,0,2,1,3,3,2,4,3,5,5,4,4,0,0,1,125],y.r)
B.aJE=x([17,18,24,47,99,99,99,99,18,21,26,66,99,99,99,99,24,26,56,99,99,99,99,99,47,66,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99],y.r)
B.nR=x([0,1,2,3,4,5,6,7,8,9,10,11],y.r)
B.Gj=x([1,1.387039845,1.306562965,1.175875602,1,0.785694958,0.5411961,0.275899379],A.a5("y<U>"))
B.Gn=x([1,2,3,0,4,17,5,18,33,49,65,6,19,81,97,7,34,113,20,50,129,145,161,8,35,66,177,193,21,82,209,240,36,51,98,114,130,9,10,22,23,24,25,26,37,38,39,40,41,42,52,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,225,226,227,228,229,230,231,232,233,234,241,242,243,244,245,246,247,248,249,250],y.r)
B.nZ=x([0,1,5,6,14,15,27,28,2,4,7,13,16,26,29,42,3,8,12,17,25,30,41,43,9,11,18,24,31,40,44,53,10,19,23,32,39,45,52,54,20,22,33,38,46,51,55,60,21,34,37,47,50,56,59,61,35,36,48,49,57,58,62,63],y.r)
B.Gs=x([0,0,2,1,2,4,4,3,4,7,5,4,4,0,1,2,119],y.r)
B.GC=x([0,0,3,1,1,1,1,1,1,1,1,1,0,0,0,0,0],y.r)
B.GH=x([0,1,2,3,17,4,5,33,49,6,18,65,81,7,97,113,19,34,50,129,8,20,66,145,161,177,193,9,35,51,82,240,21,98,114,209,10,22,36,52,225,37,241,23,24,25,26,38,39,40,41,42,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,130,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,226,227,228,229,230,231,232,233,234,242,243,244,245,246,247,248,249,250],y.r)
B.b08=x([16,11,10,16,24,40,51,61,12,12,14,19,26,58,60,55,14,13,16,24,40,57,69,56,14,17,22,29,51,87,80,62,18,22,37,56,68,109,103,77,24,35,55,64,81,104,113,92,49,64,78,87,103,121,120,101,72,92,95,98,112,100,103,99],y.r)
B.H8=x([0,0,1,5,1,1,1,1,1,1,0,0,0,0,0,0,0],y.r)})()};
(a=>{a["dUYsX4dX9ctrn5YtSYS0NYG72u8="]=a.current})($__dart_deferred_initializers__);