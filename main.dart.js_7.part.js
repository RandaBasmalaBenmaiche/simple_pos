((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,C,E,F,D={IY:function IY(d){this.a=d},YS:function YS(d){this.a=d},aqO:function aqO(){},avq:function avq(d,e){this.a=d
this.b=e},avu:function avu(d,e,f,g,h,i,j,k,l){var _=this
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
b7X(d,e){return D.bJ7(d,e)},
bJ7(d,e){var x=0,w=A.u(y.h),v,u=2,t=[],s,r,q
var $async$b7X=A.p(function(f,g){if(f===1){t.push(g)
x=u}for(;;)switch(x){case 0:u=4
x=7
return A.d(A.ajg(D.bJI(),d,null,y.p,y.n),$async$b7X)
case 7:s=g
if(s!=null&&s.length<d.length){v=new A.Tw(s,"image/jpeg")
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
case 6:v=new A.Tw(d,e)
x=1
break
case 1:return A.r(v,w)
case 2:return A.q(t.at(-1),w)}})
return A.t($async$b7X,w)},
bG9(d){var x,w,v,u,t,s,r,q,p,o=null,n=E.beB(d)
if(n==null)return o
x=E.boD(n)
if(Math.max(x.gbf(0),x.gao(0))>1500)x=x.gbf(0)>=x.gao(0)?E.bey(x,o,F.rF,1500):E.bey(x,1500,F.rF,o)
w=new Uint8Array(64)
v=new Uint8Array(64)
u=new Float32Array(64)
t=new Float32Array(64)
s=A.aQ(65535,o,!1,y.j)
r=y.d
q=A.aQ(65535,o,!1,r)
p=A.aQ(64,o,!1,r)
r=A.aQ(64,o,!1,r)
w=new D.avu(w,v,u,t,s,q,p,r,new Int32Array(2048))
w.e=w.Gy(B.Gb,B.nn)
w.f=w.Gy(B.FH,B.nn)
w.r=w.Gy(B.Ed,B.Fs)
w.w=w.Gy(B.Fx,B.FM)
w.aCY()
w.aD3()
w.akc(80)
return w.aS5(x,B.A_)},
bKe(d){switch(d.toLowerCase()){case"png":return"image/png"
case"webp":return"image/webp"
case"heic":return"image/heic"
case"heif":return"image/heif"
case"gif":return"image/gif"
default:return"image/jpeg"}}},B
J=c[1]
A=c[0]
C=c[2]
E=c[10]
F=c[14]
D=a.updateHolder(c[5],D)
B=c[15]
D.IY.prototype={
bx(d){return new D.IY(this.a)},
gbz(){return F.ac},
gn(d){return 4},
gcw(){return null},
h(d,e){var x
if(e>=0&&e<4){x=e<<3>>>0
x=C.k.dq((this.a&C.k.c0(255,x))>>>0,x)}else x=0
return x},
j(d,e,f){},
eD(d,e){},
gbA(d){return this.h(0,0)},
gS(d){return this.h(0,0)},
sS(d,e){},
ga_(){return this.h(0,1)},
sa_(d){},
ga0(d){return this.h(0,2)},
sa0(d,e){},
ga7(d){return this.h(0,3)},
gcR(){return this.ga7(this)/255},
gf4(){return E.fv(this)},
gU(d){return new E.ey(this)},
l(d,e){var x,w,v=this
if(e==null)return!1
x=!1
if(y.o.b(e))if(e.gn(e)===v.gn(v)){x=e.gv(e)
w=A.L(v,A.m(v).i("o.E"))
x=x===A.ao(w)}return x},
gv(d){var x=A.L(this,A.m(this).i("o.E"))
return A.ao(x)},
$ice:1}
D.YS.prototype={
ga7(d){return 255},
gcR(){return 1},
gn(d){return 3}}
D.aqO.prototype={}
D.avq.prototype={
G(){return"JpegChroma."+this.b}}
D.avu.prototype={
akc(d){d=C.k.B(C.k.av(d,1,100))
if(this.at===d)return
this.aD2(d<50?C.n.f3(5000/d):C.k.f3(200-d*2))
this.at=d},
aS5(b0,b1){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8=this,a9=E.Mi(!0,8192)
a8.rr(a9,216)
a8.rr(a9,224)
a9.hL(16)
a9.aF(74)
a9.aF(70)
a9.aF(73)
a9.aF(70)
a9.aF(0)
a9.aF(1)
a9.aF(1)
a9.aF(0)
a9.hL(1)
a9.hL(1)
a9.aF(0)
a9.aF(0)
a8.aNp(a9,b0.gq_())
a8.aNs(a9)
x=b0.gbf(0)
w=b0.gao(0)
a8.rr(a9,192)
a9.hL(17)
a9.aF(8)
a9.hL(w)
a9.hL(x)
a9.aF(3)
a9.aF(1)
x=b1===B.A_
a9.aF(x?17:34)
a9.aF(0)
a9.aF(2)
a9.aF(17)
a9.aF(1)
a9.aF(3)
a9.aF(17)
a9.aF(1)
a8.aNr(a9)
a8.rr(a9,218)
a9.hL(12)
a9.aF(3)
a9.aF(1)
a9.aF(0)
a9.aF(2)
a9.aF(17)
a9.aF(3)
a9.aF(17)
a9.aF(0)
a9.aF(63)
a9.aF(0)
a8.ax=0
a8.ay=7
v=b0.gbf(0)
u=b0.gao(0)
if(x){t=new Float32Array(64)
s=new Float32Array(64)
r=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=8)for(m=0;m<v;m+=8){a8.AN(b0,m,n,v,u,t,s,r)
l=a8.e
k=a8.r
k===$&&A.a()
q=a8.pG(a9,t,x,q,l,k)
k=a8.f
l=a8.w
l===$&&A.a()
p=a8.pG(a9,s,w,p,k,l)
o=a8.pG(a9,r,w,o,a8.f,a8.w)}}else{x=y.f
t=J.hH(4,x)
for(j=0;j<4;++j)t[j]=new Float32Array(64)
s=J.hH(4,x)
for(j=0;j<4;++j)s[j]=new Float32Array(64)
r=J.hH(4,x)
for(j=0;j<4;++j)r[j]=new Float32Array(64)
i=new Float32Array(64)
h=new Float32Array(64)
for(x=a8.c,w=a8.d,q=0,p=0,o=0,n=0;n<u;n+=16)for(l=n+8,m=0;m<v;m+=16){k=t[0]
g=s[0]
f=r[0]
a8.AN(b0,m,n,v,u,k,g,f)
e=m+8
d=t[1]
a0=s[1]
a1=r[1]
a8.AN(b0,e,n,v,u,d,a0,a1)
a2=t[2]
a3=s[2]
a4=r[2]
a8.AN(b0,m,l,v,u,a2,a3,a4)
a5=t[3]
a6=s[3]
a7=r[3]
a8.AN(b0,e,l,v,u,a5,a6,a7)
a8.a22(i,g,a0,a3,a6)
a8.a22(h,f,a1,a4,a7)
a7=a8.e
a4=a8.r
a4===$&&A.a()
q=a8.pG(a9,a5,x,a8.pG(a9,a2,x,a8.pG(a9,d,x,a8.pG(a9,k,x,q,a7,a4),a8.e,a8.r),a8.e,a8.r),a8.e,a8.r)
a4=a8.f
a7=a8.w
a7===$&&A.a()
p=a8.pG(a9,i,w,p,a4,a7)
o=a8.pG(a9,h,w,o,a8.f,a8.w)}}x=a8.ay
if(x>=0){++x
a8.pM(a9,A.b([C.k.bX(1,x)-1,x],y.r))}a8.rr(a9,217)
return J.cj(C.E.ga9(a9.c),0,a9.a)},
AN(d,e,f,g,h,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i
for(x=this.as,w=a0.$flags|0,v=a1.$flags|0,u=a2.$flags|0,t=f+1,s=0;s<64;++s){r=s>>>3
q=f+r
p=e+(s&7)
if(q>=h)q-=t+r-h
if(p>=g)p-=p-g+1
o=d.a
n=o==null?null:o.bH(p,q,null)
if(n==null)n=new E.dy()
if(n.gbz()!==F.ac)n=n.lh(F.ac)
if(n.gn(n)>3){m=n.gcR()
l=1-m
n.sS(0,C.n.aT(n.gS(n)*m+B.ql.h(0,0)*l))
n.sa_(C.n.aT(n.ga_()*m+B.ql.h(0,0)*l))
n.sa0(0,C.n.aT(n.ga0(n)*m+B.ql.h(0,0)*l))}k=C.n.B(n.gS(n))
j=C.n.B(n.ga_())
i=C.n.B(n.ga0(n))
o=C.k.J(x[k]+x[j+256]+x[i+512],16)
w&2&&A.k(a0)
a0[s]=o-128
o=C.k.J(x[k+768]+x[j+1024]+x[i+1280],16)
v&2&&A.k(a1)
a1[s]=o-128
o=C.k.J(x[k+1280]+x[j+1536]+x[i+1792],16)
u&2&&A.k(a2)
a2[s]=o-128}},
a22(d,e,f,g,h){var x,w,v,u,t,s,r,q
for(x=d.$flags|0,w=0;w<64;++w){if(w<32)v=C.k.aB(w,8)<4?e:f
else v=C.k.aB(w,8)<4?g:h
u=(C.k.aX(C.k.aB(w,32),8)<<4>>>0)+(C.k.aB(w,4)<<1>>>0)
t=v[u]
s=v[u+1]
r=v[u+8]
q=v[u+9]
x&2&&A.k(d)
d[w]=(t+s+r+q)/4}},
rr(d,e){d.aF(255)
d.aF(e&255)},
aD2(d){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g=this
for(x=g.a,w=x.$flags|0,v=0;v<64;++v){u=C.n.f3((B.aZ7[v]*d+50)/100)
if(u<1)u=1
else if(u>255)u=255
t=B.nv[v]
w&2&&A.k(x)
x[t]=u}for(w=g.b,t=w.$flags|0,s=0;s<64;++s){r=C.n.f3((B.aHD[s]*d+50)/100)
if(r<1)r=1
else if(r>255)r=255
q=B.nv[s]
t&2&&A.k(w)
w[q]=r}for(t=g.c,q=t.$flags|0,p=g.d,o=p.$flags|0,n=0,m=0;m<8;++m)for(l=0;l<8;++l){k=B.nv[n]
j=x[k]
i=B.Fo[m]
h=B.Fo[l]
q&2&&A.k(t)
t[n]=1/(j*i*h*8)
k=w[k]
o&2&&A.k(p)
p[n]=1/(k*i*h*8);++n}},
Gy(d,e){var x,w,v,u,t,s=y.r,r=A.b([A.b([],s)],y.F)
for(x=0,w=0,v=1;v<=16;++v){for(u=1;u<=d[v];++u){t=e[w]
if(r.length<=t)C.m.sn(r,t+1)
r[t]=A.b([x,v],s);++w;++x}x*=2}return r},
aCY(){var x,w,v,u,t,s,r,q,p,o,n
for(x=this.y,w=this.x,v=y.r,u=1,t=2,s=1;s<=15;++s){for(r=u;r<t;++r){q=32767+r
x[q]=s
w[q]=A.b([r,s],v)}for(q=t-1,p=-q,o=-u;p<=o;++p){n=32767+p
x[n]=s
w[n]=A.b([q+p,s],v)}u=u<<1>>>0
t=t<<1>>>0}},
aD3(){var x,w,v
for(x=this.as,w=x.$flags|0,v=0;v<256;++v){w&2&&A.k(x)
x[v]=19595*v
x[v+256]=38470*v
x[v+512]=7471*v+32768
x[v+768]=-11059*v
x[v+1024]=-21709*v
x[v+1280]=32768*v+8421375
x[v+1536]=-27439*v
x[v+1792]=-5329*v}},
awL(d4,d5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,d0,d1,d2,d3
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
x&2&&A.k(d4)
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
x&2&&A.k(d4)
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
aNp(d,e){var x,w
if(e.ga8(0))return
x=E.Mi(!1,8192)
e.eA(0,x)
w=J.cj(C.E.ga9(x.c),0,x.a)
this.rr(d,225)
d.hL(w.length+8)
d.jF(1165519206)
d.hL(0)
d.nS(w)},
aNs(d){var x,w,v
this.rr(d,219)
d.hL(132)
d.aF(0)
for(x=this.a,w=0;w<64;++w)d.aF(x[w])
d.aF(1)
for(x=this.b,v=0;v<64;++v)d.aF(x[v])},
aNr(d){var x,w,v,u,t,s,r,q
this.rr(d,196)
d.hL(418)
d.aF(0)
for(x=0;x<16;){++x
d.aF(B.Gb[x])}for(w=0;w<=11;++w)d.aF(B.nn[w])
d.aF(16)
for(v=0;v<16;){++v
d.aF(B.Ed[v])}for(u=0;u<=161;++u)d.aF(B.Fs[u])
d.aF(1)
for(t=0;t<16;){++t
d.aF(B.FH[t])}for(s=0;s<=11;++s)d.aF(B.nn[s])
d.aF(17)
for(r=0;r<16;){++r
d.aF(B.Fx[r])}for(q=0;q<=161;++q)d.aF(B.FM[q])},
pG(d,e,f,a0,a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j=this,i=a2[0],h=a2[240],g=j.awL(e,f)
for(x=j.Q,w=0;w<64;++w)x[B.nv[w]]=g[w]
v=x[0]
v.toString
u=v-a0
if(u===0){t=a1[0]
t.toString
j.pM(d,t)}else{s=32767+u
a1.toString
t=j.y[s]
t.toString
t=a1[t]
t.toString
j.pM(d,t)
t=j.x[s]
t.toString
j.pM(d,t)}r=63
for(;;){if(!(r>0&&x[r]===0))break;--r}if(r===0){i.toString
j.pM(d,i)
return v}for(t=j.y,q=j.x,p=1;p<=r;){o=p
for(;;){if(!(x[o]===0&&o<=r))break;++o}n=o-p
if(n>=16){m=C.k.J(n,4)
for(l=1;l<=m;++l){h.toString
j.pM(d,h)}n&=15}k=x[o]
k.toString
s=32767+k
k=t[s]
k.toString
k=a2[(n<<4>>>0)+k]
k.toString
j.pM(d,k)
k=q[s]
k.toString
j.pM(d,k)
p=o+1}if(r!==63){i.toString
j.pM(d,i)}return v},
pM(d,e){var x,w=this,v=e[0],u=e[1]-1
while(u>=0){if((v&C.k.bX(1,u))>>>0!==0)w.ax=(w.ax|C.k.bX(1,w.ay))>>>0;--u
if(--w.ay<0){x=w.ax
if(x===255){d.aF(255)
d.aF(0)}else d.aF(x)
w.ay=7
w.ax=0}}}}
var z=a.updateTypes(["c4?(c4)"]);(function installTearOffs(){var x=a._static_1
x(D,"bJI","bG9",0)})();(function inheritance(){var x=a.inherit
x(D.IY,A.o)
x(D.YS,D.IY)
x(D.aqO,A.I)
x(D.avq,A.rl)
x(D.avu,D.aqO)})()
A.Ax(b.typeUniverse,JSON.parse('{"IY":{"ce":[],"o":["an"],"o.E":"an"},"YS":{"ce":[],"o":["an"],"o.E":"an"}}'))
var y={o:A.a7("ce"),f:A.a7("a_s"),r:A.a7("y<n>"),F:A.a7("y<A<n>?>"),h:A.a7("+bytes,mimeType(c4,l)"),p:A.a7("c4"),j:A.a7("A<n>?"),n:A.a7("c4?"),d:A.a7("n?")};(function constants(){var x=a.makeConstList
B.ql=new D.YS(4294967295)
B.A_=new D.avq(0,"yuv444")
B.Ed=x([0,0,2,1,3,3,2,4,3,5,5,4,4,0,0,1,125],y.r)
B.aHD=x([17,18,24,47,99,99,99,99,18,21,26,66,99,99,99,99,24,26,56,99,99,99,99,99,47,66,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99,99],y.r)
B.nn=x([0,1,2,3,4,5,6,7,8,9,10,11],y.r)
B.Fo=x([1,1.387039845,1.306562965,1.175875602,1,0.785694958,0.5411961,0.275899379],A.a7("y<W>"))
B.Fs=x([1,2,3,0,4,17,5,18,33,49,65,6,19,81,97,7,34,113,20,50,129,145,161,8,35,66,177,193,21,82,209,240,36,51,98,114,130,9,10,22,23,24,25,26,37,38,39,40,41,42,52,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,225,226,227,228,229,230,231,232,233,234,241,242,243,244,245,246,247,248,249,250],y.r)
B.nv=x([0,1,5,6,14,15,27,28,2,4,7,13,16,26,29,42,3,8,12,17,25,30,41,43,9,11,18,24,31,40,44,53,10,19,23,32,39,45,52,54,20,22,33,38,46,51,55,60,21,34,37,47,50,56,59,61,35,36,48,49,57,58,62,63],y.r)
B.Fx=x([0,0,2,1,2,4,4,3,4,7,5,4,4,0,1,2,119],y.r)
B.FH=x([0,0,3,1,1,1,1,1,1,1,1,1,0,0,0,0,0],y.r)
B.FM=x([0,1,2,3,17,4,5,33,49,6,18,65,81,7,97,113,19,34,50,129,8,20,66,145,161,177,193,9,35,51,82,240,21,98,114,209,10,22,36,52,225,37,241,23,24,25,26,38,39,40,41,42,53,54,55,56,57,58,67,68,69,70,71,72,73,74,83,84,85,86,87,88,89,90,99,100,101,102,103,104,105,106,115,116,117,118,119,120,121,122,130,131,132,133,134,135,136,137,138,146,147,148,149,150,151,152,153,154,162,163,164,165,166,167,168,169,170,178,179,180,181,182,183,184,185,186,194,195,196,197,198,199,200,201,202,210,211,212,213,214,215,216,217,218,226,227,228,229,230,231,232,233,234,242,243,244,245,246,247,248,249,250],y.r)
B.aZ7=x([16,11,10,16,24,40,51,61,12,12,14,19,26,58,60,55,14,13,16,24,40,57,69,56,14,17,22,29,51,87,80,62,18,22,37,56,68,109,103,77,24,35,55,64,81,104,113,92,49,64,78,87,103,121,120,101,72,92,95,98,112,100,103,99],y.r)
B.Gb=x([0,0,1,5,1,1,1,1,1,1,0,0,0,0,0,0,0],y.r)})()};
(a=>{a["VagFAgRFSwiIj5IIrsBc6wlh2CU="]=a.current})($__dart_deferred_initializers__);