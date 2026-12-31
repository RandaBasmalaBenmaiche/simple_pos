((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,D={Ks:function Ks(d){this.a=d},a_O:function a_O(d){this.a=d},atN:function atN(){},ays:function ays(d,e){this.a=d
this.b=e},ayw:function ayw(d,e,f,g,h,i,j,k,l){var _=this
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
bdR(d,e){return D.bQD(d,e)},
bQD(d,e){var x=0,w=A.r(y.h),v,u=2,t=[],s,r,q
var $async$bdR=A.n(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d(A.IN(D.bRf(),d,null,y.p,y.n),$async$bdR)
case 7:s=g
if(s!=null&&s.length<d.length){v=new A.Vj(s,"image/jpeg")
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
case 6:v=new A.Vj(d,e)
x=1
break
case 1:return A.p(v,w)
case 2:return A.o(t.at(-1),w)}})
return A.q($async$bdR,w)},
bNw(d){var x,w,v,u,t,s,r,q,p,o=null,n=E.bkE(d)
if(n==null)return o
x=E.bv3(n)
if(Math.max(x.gbj(0),x.gaq(0))>1500)x=x.gbj(0)>=x.gaq(0)?E.bkB(x,o,F.to,1500):E.bkB(x,1500,F.to,o)
w=new Uint8Array(64)
v=new Uint8Array(64)
u=new Float32Array(64)
t=new Float32Array(64)
s=A.aQ(65535,o,!1,y.j)
r=y.d
q=A.aQ(65535,o,!1,r)
p=A.aQ(64,o,!1,r)
r=A.aQ(64,o,!1,r)
w=new D.ayw(w,v,u,t,s,q,p,r,new Int32Array(2048))
w.e=w.HI(B.Hk,B.nU)
w.f=w.HI(B.GM,B.nU)
w.r=w.HI(B.Fh,B.Gw)
w.w=w.HI(B.GC,B.GR)
w.aFJ()
w.aFP()
w.amy(80)
return w.aVB(x,B.B3)},
bRN(d){switch(d.toLowerCase()){case"png":return"image/png"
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
D.Ks.prototype={
bx(d){return new D.Ks(this.a)},
gbF(){return F.af},
gp(d){return 4},
gcC(){return null},
h(d,e){var x
if(e>=0&&e<4){x=e<<3>>>0
x=C.i.dw((this.a&C.i.c3(255,x))>>>0,x)}else x=0
return x},
j(d,e,f){},
eG(d,e){},
gbK(d){return this.h(0,0)},
gV(d){return this.h(0,0)},
sV(d,e){},
ga2(){return this.h(0,1)},
sa2(d){},
ga4(d){return this.h(0,2)},
sa4(d,e){},
gaa(d){return this.h(0,3)},
gcX(){return this.gaa(this)/255},
gfa(){return E.fH(this)},
gT(d){return new E.eL(this)},
l(d,e){var x,w,v=this
if(e==null)return!1
x=!1
if(y.o.b(e))if(e.gp(e)===v.gp(v)){x=e.gv(e)
w=A.F(v,A.m(v).i("u.E"))
x=x===A.ao(w)}return x},
gv(d){var x=A.F(this,A.m(this).i("u.E"))
return A.ao(x)},
$icl:1}
D.a_O.prototype={
gaa(d){return 255},
gcX(){return 1},
gp(d){return 3}}
D.atN.prototype={}
D.ays.prototype={
G(){return"JpegChroma."+this.b}}
D.ayw.prototype={
amy(d){d=C.i.B(C.i.ao(d,1,100))
if(this.at===d)return
this.aFO(d<50?C.n.f_(5000/d):C.i.f_(200-d*2))
this.at=d},
aVB(b0,b1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9=E.O1(!0,8192)
a8.rV(a9,216)
a8.rV(a9,224)
a9.hT(16)
a9.aJ(74)
a9.aJ(70)
a9.aJ(73)
a9.aJ(70)
a9.aJ(0)
a9.aJ(1)
a9.aJ(1)
a9.aJ(0)
a9.hT(1)
a9.hT(1)
a9.aJ(0)
a9.aJ(0)
a8.aQG(a9,b0.gql())
a8.aQJ(a9)
x=b0.gbj(0)
w=b0.gaq(0)
a8.rV(a9,192)
a9.hT(17)
a9.aJ(8)
a9.hT(w)
a9.hT(x)
a9.aJ(3)
a9.aJ(1)
x=b1===B.B3
a9.aJ(x?17:34)
a9.aJ(0)
a9.aJ(2)
a9.aJ(17)
a9.aJ(1)
a9.aJ(3)
a9.aJ(17)
a9.aJ(1)
a8.aQI(a9)
a8.rV(a9,218)
a9.hT(12)
a9.aJ(3)
a9.aJ(1)
a9.aJ(0)
a9.aJ(2)
a9.aJ(17)
a9.aJ(3)
a9.aJ(17)
a9.aJ(0)
a9.aJ(63)
a9.aJ(0)
a8.ax=0
a8.ay=7
v=b0.gbj(0)
u=b0.gaq(0)
if(x){t=new Float32Array(64)
s=new Float32Array(64)
r=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=8)for(m=0;m<v;m+=8){a8.Bt(b0,m,n,v,u,t,s,r)
l=a8.e
k=a8.r
k===$&&A.a()
q=a8.pW(a9,t,x,q,l,k)
k=a8.f
l=a8.w
l===$&&A.a()
p=a8.pW(a9,s,w,p,k,l)
o=a8.pW(a9,r,w,o,a8.f,a8.w)}}else{x=y.f
t=J.hQ(4,x)
for(j=0;j<4;++j)t[j]=new Float32Array(64)
s=J.hQ(4,x)
for(j=0;j<4;++j)s[j]=new Float32Array(64)
r=J.hQ(4,x)
for(j=0;j<4;++j)r[j]=new Float32Array(64)
i=new Float32Array(64)
h=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=16)for(l=n+8,m=0;m<v;m+=16){k=t[0]
g=s[0]
f=r[0]
a8.Bt(b0,m,n,v,u,k,g,f)
e=m+8
d=t[1]
a0=s[1]
a1=r[1]
a8.Bt(b0,e,n,v,u,d,a0,a1)
a2=t[2]
a3=s[2]
a4=r[2]
a8.Bt(b0,m,l,v,u,a2,a3,a4)
a5=t[3]
a6=s[3]
a7=r[3]
a8.Bt(b0,e,l,v,u,a5,a6,a7)
a8.a3L(i,g,a0,a3,a6)
a8.a3L(h,f,a1,a4,a7)
a7=a8.e
a4=a8.r
a4===$&&A.a()
q=a8.pW(a9,a5,x,a8.pW(a9,a2,x,a8.pW(a9,d,x,a8.pW(a9,k,x,q,a7,a4),a8.e,a8.r),a8.e,a8.r),a8.e,a8.r)
a4=a8.f
a7=a8.w
a7===$&&A.a()
p=a8.pW(a9,i,w,p,a4,a7)
o=a8.pW(a9,h,w,o,a8.f,a8.w)}}x=a8.ay
if(x>=0){++x
a8.q2(a9,A.b([C.i.c_(1,x)-1,x],y.r))}a8.rV(a9,217)
return J.ck(C.E.ga_(a9.c),0,a9.a)},
Bt(d,e,f,g,h,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i
for(x=this.as,w=a0.$flags|0,v=a1.$flags|0,u=a2.$flags|0,t=f+1,s=0;s<64;++s){r=s>>>3
q=f+r
p=e+(s&7)
if(q>=h)q-=t+r-h
if(p>=g)p-=p-g+1
o=d.a
n=o==null?null:o.bP(p,q,null)
if(n==null)n=new E.dF()
if(n.gbF()!==F.af)n=n.lz(F.af)
if(n.gp(n)>3){m=n.gcX()
l=1-m
n.sV(0,C.n.aI(n.gV(n)*m+B.r1.h(0,0)*l))
n.sa2(C.n.aI(n.ga2()*m+B.r1.h(0,0)*l))
n.sa4(0,C.n.aI(n.ga4(n)*m+B.r1.h(0,0)*l))}k=C.n.B(n.gV(n))
j=C.n.B(n.ga2())
i=C.n.B(n.ga4(n))
o=C.i.L(x[k]+x[j+256]+x[i+512],16)
w&2&&A.l(a0)
a0[s]=o-128
o=C.i.L(x[k+768]+x[j+1024]+x[i+1280],16)
v&2&&A.l(a1)
a1[s]=o-128
o=C.i.L(x[k+1280]+x[j+1536]+x[i+1792],16)
u&2&&A.l(a2)
a2[s]=o-128}},
a3L(d,e,f,g,h){var x,w,v,u,t,s,r,q
for(x=d.$flags|0,w=0;w<64;++w){if(w<32)v=C.i.aC(w,8)<4?e:f
else v=C.i.aC(w,8)<4?g:h
u=(C.i.aV(C.i.aC(w,32),8)<<4>>>0)+(C.i.aC(w,4)<<1>>>0)
t=v[u]
s=v[u+1]
r=v[u+8]
q=v[u+9]
x&2&&A.l(d)
d[w]=(t+s+r+q)/4}},
rV(d,e){d.aJ(255)
d.aJ(e&255)},
aFO(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(x=g.a,w=x.$flags|0,v=0;v<64;++v){u=C.n.f_((B.b0B[v]*d+50)/100)
if(u<1)u=1
else if(u>255)u=255
t=B.o1[v]
w&2&&A.l(x)
x[t]=u}for(w=g.b,t=w.$flags|0,s=0;s<64;++s){r=C.n.f_((B.aK6[s]*d+50)/100)
if(r<1)r=1
else if(r>255)r=255
q=B.o1[s]
t&2&&A.l(w)
w[q]=r}for(t=g.c,q=t.$flags|0,p=g.d,o=p.$flags|0,n=0,m=0;m<8;++m)for(l=0;l<8;++l){k=B.o1[n]
j=x[k]
i=B.Gs[m]
h=B.Gs[l]
q&2&&A.l(t)
t[n]=1/(j*i*h*8)
k=w[k]
o&2&&A.l(p)
p[n]=1/(k*i*h*8);++n}},
HI(d,e){var x,w,v,u,t,s=y.r,r=A.b([A.b([],s)],y.F)
for(x=0,w=0,v=1;v<=16;++v){for(u=1;u<=d[v];++u){t=e[w]
if(r.length<=t)C.m.sp(r,t+1)
r[t]=A.b([x,v],s);++w;++x}x*=2}return r},
aFJ(){var x,w,v,u,t,s,r,q,p,o,n
for(x=this.y,w=this.x,v=y.r,u=1,t=2,s=1;s<=15;++s){for(r=u;r<t;++r){q=32767+r
x[q]=s
w[q]=A.b([r,s],v)}for(q=t-1,p=-q,o=-u;p<=o;++p){n=32767+p
x[n]=s
w[n]=A.b([q+p,s],v)}u=u<<1>>>0
t=t<<1>>>0}},
aFP(){var x,w,v
for(x=this.as,w=x.$flags|0,v=0;v<256;++v){w&2&&A.l(x)
x[v]=19595*v
x[v+256]=38470*v
x[v+512]=7471*v+32768
x[v+768]=-11059*v
x[v+1024]=-21709*v
x[v+1280]=32768*v+8421375
x[v+1536]=-27439*v
x[v+1792]=-5329*v}},
azu(d4,d5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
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
aQG(d,e){var x,w
if(e.ga3(0))return
x=E.O1(!1,8192)
e.eD(0,x)
w=J.ck(C.E.ga_(x.c),0,x.a)
this.rV(d,225)
d.hT(w.length+8)
d.jS(1165519206)
d.hT(0)
d.o6(w)},
aQJ(d){var x,w,v
this.rV(d,219)
d.hT(132)
d.aJ(0)
for(x=this.a,w=0;w<64;++w)d.aJ(x[w])
d.aJ(1)
for(x=this.b,v=0;v<64;++v)d.aJ(x[v])},
aQI(d){var x,w,v,u,t,s,r,q
this.rV(d,196)
d.hT(418)
d.aJ(0)
for(x=0;x<16;){++x
d.aJ(B.Hk[x])}for(w=0;w<=11;++w)d.aJ(B.nU[w])
d.aJ(16)
for(v=0;v<16;){++v
d.aJ(B.Fh[v])}for(u=0;u<=161;++u)d.aJ(B.Gw[u])
d.aJ(1)
for(t=0;t<16;){++t
d.aJ(B.GM[t])}for(s=0;s<=11;++s)d.aJ(B.nU[s])
d.aJ(17)
for(r=0;r<16;){++r
d.aJ(B.GC[r])}for(q=0;q<=161;++q)d.aJ(B.GR[q])},
pW(d,e,f,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=a2[0],h=a2[240],g=j.azu(e,f)
for(x=j.Q,w=0;w<64;++w)x[B.o1[w]]=g[w]
v=x[0]
v.toString
u=v-a0
if(u===0){t=a1[0]
t.toString
j.q2(d,t)}else{s=32767+u
a1.toString
t=j.y[s]
t.toString
t=a1[t]
t.toString
j.q2(d,t)
t=j.x[s]
t.toString
j.q2(d,t)}r=63
for(;;){if(!(r>0&&x[r]===0))break;--r}if(r===0){i.toString
j.q2(d,i)
return v}for(t=j.y,q=j.x,p=1;p<=r;){o=p
for(;;){if(!(x[o]===0&&o<=r))break;++o}n=o-p
if(n>=16){m=C.i.L(n,4)
for(l=1;l<=m;++l){h.toString
j.q2(d,h)}n&=15}k=x[o]
k.toString
s=32767+k
k=t[s]
k.toString
k=a2[(n<<4>>>0)+k]
k.toString
j.q2(d,k)
k=q[s]
k.toString
j.q2(d,k)
p=o+1}if(r!==63){i.toString
j.q2(d,i)}return v},
q2(d,e){var x,w=this,v=e[0],u=e[1]-1
while(u>=0){if((v&C.i.c_(1,u))>>>0!==0)w.ax=(w.ax|C.i.c_(1,w.ay))>>>0;--u
if(--w.ay<0){x=w.ax
if(x===255){d.aJ(255)
d.aJ(0)}else d.aJ(x)
w.ay=7
w.ax=0}}}}
var z=a.updateTypes(["bl?(bl)"]);(function installTearOffs(){var x=a._static_1
x(D,"bRf","bNw",0)})();(function inheritance(){var x=a.inherit
x(D.Ks,A.u)
x(D.a_O,D.Ks)
x(D.atN,A.M)
x(D.ays,A.pT)
x(D.ayw,D.atN)})()
A.q3(b.typeUniverse,JSON.parse('{"Ks":{"cl":[],"u":["ap"],"u.E":"ap"},"a_O":{"cl":[],"u":["ap"],"u.E":"ap"}}'))
var y={o:A.a3("cl"),f:A.a3("a1s"),r:A.a3("y<t>"),F:A.a3("y<A<t>?>"),h:A.a3("+bytes,mimeType(bl,i)"),p:A.a3("bl"),j:A.a3("A<t>?"),n:A.a3("bl?"),d:A.a3("t?")};(function constants(){var x=a.makeConstList
B.r1=new D.a_O(4294967295)
B.B3=new D.ays(0,"yuv444")
B.Fh=x([0,0,2,1,3,3,2,4,3,5,5,4,4,0,0,1,125],y.r)
B.aK6=x([17,18,24,47,99,99,99,99,18,21,26,66,99,99,99,99,24,26,56,99,99,99,99,99,47,66,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99],y.r)
B.nU=x([0,1,2,3,4,5,6,7,8,9,10,11],y.r)
B.Gs=x([1,1.387039845,1.306562965,1.175875602,1,0.785694958,0.5411961,0.275899379],A.a3("y<T>"))
B.Gw=x([1,2,3,0,4,17,5,18,33,49,65,6,19,81,97,7,34,113,20,50,129,145,161,8,35,66,177,193,21,82,209,240,36,51,98,114,130,9,10,22,23,24,25,26,37,38,39,40,41,42,52,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,225,226,227,228,229,230,231,232,233,234,241,242,243,244,245,246,247,248,249,250],y.r)
B.o1=x([0,1,5,6,14,15,27,28,2,4,7,13,16,26,29,42,3,8,12,17,25,30,41,43,9,11,18,24,31,40,44,53,10,19,23,32,39,45,52,54,20,22,33,38,46,51,55,60,21,34,37,47,50,56,59,61,35,36,48,49,57,58,62,63],y.r)
B.GC=x([0,0,2,1,2,4,4,3,4,7,5,4,4,0,1,2,119],y.r)
B.GM=x([0,0,3,1,1,1,1,1,1,1,1,1,0,0,0,0,0],y.r)
B.GR=x([0,1,2,3,17,4,5,33,49,6,18,65,81,7,97,113,19,34,50,129,8,20,66,145,161,177,193,9,35,51,82,240,21,98,114,209,10,22,36,52,225,37,241,23,24,25,26,38,39,40,41,42,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,130,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,226,227,228,229,230,231,232,233,234,242,243,244,245,246,247,248,249,250],y.r)
B.b0B=x([16,11,10,16,24,40,51,61,12,12,14,19,26,58,60,55,14,13,16,24,40,57,69,56,14,17,22,29,51,87,80,62,18,22,37,56,68,109,103,77,24,35,55,64,81,104,113,92,49,64,78,87,103,121,120,101,72,92,95,98,112,100,103,99],y.r)
B.Hk=x([0,0,1,5,1,1,1,1,1,1,0,0,0,0,0,0,0],y.r)})()};
(a=>{a["Q/u0LRw9A3I6PFc/qRK5kwKoTFY="]=a.current})($__dart_deferred_initializers__);