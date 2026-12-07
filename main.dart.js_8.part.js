((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={a3O:function a3O(d){this.a=d},
bur(d){var x
switch(d){case"BLOCK_REASON_UNSPECIFIED":x=C.TH
break
case"SAFETY":x=C.TI
break
case"OTHER":x=C.TJ
break
default:x=B.V(A.kx("BlockReason",d))}return x},
bxx(d){var x
switch(d){case"HARM_CATEGORY_UNSPECIFIED":x=C.a0B
break
case"HARM_CATEGORY_HARASSMENT":x=C.a0C
break
case"HARM_CATEGORY_HATE_SPEECH":x=C.a0D
break
case"HARM_CATEGORY_SEXUALLY_EXPLICIT":x=C.a0E
break
case"HARM_CATEGORY_DANGEROUS_CONTENT":x=C.a0F
break
default:x=B.V(A.kx("HarmCategory",d))}return x},
bxy(d){var x
switch(d){case"UNSPECIFIED":x=C.a0G
break
case"NEGLIGIBLE":x=C.a0H
break
case"LOW":x=C.a0I
break
case"MEDIUM":x=C.a0J
break
case"HIGH":x=C.a0K
break
default:x=B.V(A.kx("HarmProbability",d))}return x},
bwZ(d){var x
switch(d){case"UNSPECIFIED":x=C.a0h
break
case"STOP":x=C.a0i
break
case"MAX_TOKENS":x=C.a0j
break
case"SAFETY":x=C.z6
break
case"RECITATION":x=C.z7
break
case"OTHER":x=C.a0k
break
default:x=B.V(A.kx("FinishReason",d))}return x},
bKo(d){var x,w,v,u,t,s,r,q,p,o,n=null,m="error",l="candidates",k="promptFeedback",j="usageMetadata",i=y.f.b(d),h=!1
if(i){x=J.Q(d)
w=x.h(d,m)
if(w==null)x=x.a4(d,m)
else x=!0
if(x)h=w!=null}else w=n
if(h){v=i?w:J.h(d,m)
throw B.c(A.bKn(v==null?B.vR(v):v))}A:{h=!1
if(i){x=J.Q(d)
u=x.h(d,l)
if(u==null)x=x.a4(d,l)
else x=!0
if(x)h=y.j.b(u)}else u=n
if(h){h=i?u:J.h(d,l)
h=J.d0(y.W.a(h),A.bI7(),y.t)
h=B.L(h,h.$ti.i("aj.E"))
break A}h=B.b([],y.u)
break A}B:{x=!1
if(i){t=J.Q(d)
s=t.h(d,k)
if(s==null)t=t.a4(d,k)
else t=!0
if(t)x=s!=null}else s=n
if(x){r=i?s:J.h(d,k)
x=A.bHw(r==null?B.vR(r):r)
break B}x=n
break B}C:{t=!1
if(i){q=J.Q(d)
p=q.h(d,j)
if(p==null)q=q.a4(d,j)
else q=!0
if(q)t=p!=null}else p=n
if(t){o=i?p:J.h(d,j)
A.bHy(o==null?B.vR(o):o)
break C}break C}return new A.Cr(h,x)},
bHs(d){var x,w,v,u,t,s,r,q="safetyRatings",p="citationMetadata",o="finishReason",n="finishMessage"
if(!y.f.b(d))throw B.c(A.kx("Candidate",d))
x=J.dd(d)
if(x.a4(d,"content")){w=x.h(d,"content")
w=A.bKm(w==null?B.vR(w):w)}else w=new A.tq(null,B.b([],y.S))
A:{v=x.h(d,q)
if(v==null)u=x.a4(d,q)
else u=!0
if(u)u=y.W.b(v)
else u=!1
if(u){u=J.d0(v,A.boA(),y.n)
B.L(u,u.$ti.i("aj.E"))
break A}break A}B:{t=x.h(d,p)
if(t==null)u=x.a4(d,p)
else u=!0
if(u)u=t!=null
else u=!1
if(u){A.bHt(t)
break B}break B}C:{s=x.h(d,o)
if(s==null)u=x.a4(d,o)
else u=!0
if(u)u=s!=null
else u=!1
if(u){u=A.bwZ(s)
break C}u=null
break C}D:{r=x.h(d,n)
if(r==null)x=x.a4(d,n)
else x=!0
if(x)x=typeof r=="string"
else x=!1
if(x){x=r
break D}x=null
break D}return new A.wt(w,u,x)},
bHw(d){var x,w,v,u,t,s,r,q="safetyRatings",p="blockReason",o="blockReasonMessage"
A:{x=y.f.b(d)
w=!1
if(x){v=J.Q(d)
u=v.h(d,q)
if(u==null)v=v.a4(d,q)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,q)
y.W.a(w)
B:{v=J.Q(d)
t=v.h(d,p)
if(t==null)s=v.a4(d,p)
else s=!0
if(s)s=typeof t=="string"
else s=!1
if(s){s=A.bur(t)
break B}s=null
break B}C:{r=v.h(d,o)
if(r==null)v=v.a4(d,o)
else v=!0
if(v)v=typeof r=="string"
else v=!1
if(v){v=r
break C}v=null
break C}w=J.d0(w,A.boA(),y.n)
B.L(w,w.$ti.i("aj.E"))
w=new A.a3s(s,v)
break A}w=B.V(A.kx("PromptFeedback",d))}return w},
bHy(d){var x,w,v,u,t="promptTokenCount",s="candidatesTokenCount",r="totalTokenCount"
if(!y.G.b(d))throw B.c(A.kx("UsageMetadata",d))
A:{x=J.Q(d)
w=x.h(d,t)
if(w==null)x.a4(d,t)
break A}B:{v=x.h(d,s)
if(v==null)x.a4(d,s)
break B}C:{u=x.h(d,r)
if(u==null)x.a4(d,r)
break C}return new A.aMw()},
bHx(d){var x,w,v,u,t,s,r,q,p="category",o="probability"
A:{x=null
w=!1
v=null
u=!1
if(y.f.b(d)){t=J.Q(d)
s=t.h(d,p)
if(s==null)r=t.a4(d,p)
else r=!0
if(r){w=s!=null
if(w){x=t.h(d,o)
if(x==null)t=t.a4(d,o)
else t=!0
if(t)u=x!=null
v=s}}}if(u){q=w?x:J.h(d,o)
if(q==null)q=B.vR(q)
A.bxx(v)
A.bxy(q)
u=new A.E8()
break A}u=B.V(A.kx("SafetyRating",d))}return u},
bHt(d){var x,w,v,u,t,s="citationSources",r="citations"
A:{x=y.f.b(d)
w=!1
if(x){v=J.Q(d)
u=v.h(d,s)
if(u==null)v=v.a4(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
w=J.d0(y.W.a(w),A.boz(),y.M)
B.L(w,w.$ti.i("aj.E"))
w=new A.Yq()
break A}w=!1
if(x){v=J.Q(d)
t=v.h(d,r)
if(t==null)v=v.a4(d,r)
else v=!0
if(v)w=y.j.b(t)}else t=null
if(w){w=x?t:J.h(d,r)
w=J.d0(y.W.a(w),A.boz(),y.M)
B.L(w,w.$ti.i("aj.E"))
w=new A.Yq()
break A}w=B.V(A.kx("CitationMetadata",d))}return w},
bHu(d){var x,w
if(!y.f.b(d))throw B.c(A.kx("CitationSource",d))
x=J.Q(d)
w=B.cw(x.h(d,"uri"))
B.c9(x.h(d,"startIndex"))
B.c9(x.h(d,"endIndex"))
if(w!=null)B.fu(w,0,null)
B.cw(x.h(d,"license"))
return new A.Bp()},
Cr:function Cr(d,e){this.a=d
this.b=e},
a3s:function a3s(d,e){this.a=d
this.b=e},
aMw:function aMw(){},
wt:function wt(d,e,f){this.a=d
this.d=e
this.e=f},
alW:function alW(){},
alX:function alX(){},
E8:function E8(){},
Ih:function Ih(d,e){this.a=d
this.b=e},
xr:function xr(d,e){this.a=d
this.b=e},
xs:function xs(d,e){this.a=d
this.b=e},
Yq:function Yq(){},
Bp:function Bp(){},
tB:function tB(d,e){this.a=d
this.b=e},
auu:function auu(d,e){this.a=d
this.b=e},
bKm(d){var x,w,v,u,t,s="parts"
A:{x=y.f.b(d)
w=!1
if(x){v=J.Q(d)
u=v.h(d,s)
if(u==null)v=v.a4(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
y.W.a(w)
B:{v=J.Q(d)
t=v.h(d,"role")
if(t==null)v=v.a4(d,"role")
else v=!0
if(v)v=typeof t=="string"
else v=!1
if(v){v=t
break B}v=null
break B}w=J.d0(w,A.bII(),y.O)
w=B.L(w,w.$ti.i("aj.E"))
w=new A.tq(v,w)
break A}w=B.V(A.kx("Content",d))}return w},
bHv(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6="text",a7="functionCall",a8="name",a9="args",b0="functionResponse",b1="response",b2="inlineData",b3="mimeType",b4="executableCode",b5="language",b6="code",b7="codeExecutionResult",b8="output"
A:{x=y.f
w=x.b(b9)
v=!1
if(w){u=J.Q(b9)
t=u.h(b9,a6)
if(t==null)u=u.a4(b9,a6)
else u=!0
if(u)v=typeof t=="string"}else t=a5
if(v){x=new A.nx(B.bB(w?t:J.h(b9,a6)))
break A}s=a5
r=!1
q=a5
v=!1
if(w){u=J.Q(b9)
p=u.h(b9,a7)
if(p==null)u=u.a4(b9,a7)
else u=!0
if(u)if(x.b(p)){o=J.h(p,a8)
u=o
if(u==null)u=J.fT(p,a8)
else u=!0
if(u){r=typeof o=="string"
if(r){s=J.h(p,a9)
u=s
if(u==null)u=J.fT(p,a9)
else u=!0
if(u)v=y.G.b(s)
q=o}}}}else p=a5
if(v){if(r)x=s
else{x=w?p:J.h(b9,a7)
s=J.h(y.F.a(x),a9)
x=s}x=new A.a_N(q,y.G.a(x))
break A}v=!1
if(w){u=J.Q(b9)
n=u.h(b9,b0)
if(n==null)u=u.a4(b9,b0)
else u=!0
if(u)if(x.b(n)){m=J.h(n,a8)
u=m
if(u==null)u=J.fT(n,a8)
else u=!0
if(u)if(typeof m=="string"){l=J.h(n,b1)
u=l
if(u==null)u=J.fT(n,b1)
else u=!0
if(u)v=y.G.b(l)}}}if(v)B.V(B.e5("FunctionResponse part not yet supported"))
v=!1
if(w){u=J.Q(b9)
k=u.h(b9,b2)
if(k==null)u=u.a4(b9,b2)
else u=!0
if(u)if(x.b(k)){j=J.h(k,b3)
u=j
if(u==null)u=J.fT(k,b3)
else u=!0
if(u)if(typeof j=="string"){i=J.h(k,"data")
u=i
if(u==null)u=J.fT(k,"data")
else u=!0
if(u)v=typeof i=="string"}}}if(v)B.V(B.e5("inlineData content part not yet supported"))
h=a5
g=!1
f=a5
v=!1
if(w){u=J.Q(b9)
e=u.h(b9,b4)
if(e==null)u=u.a4(b9,b4)
else u=!0
if(u)if(x.b(e)){d=J.h(e,b5)
u=d
if(u==null)u=J.fT(e,b5)
else u=!0
if(u){g=typeof d=="string"
if(g){h=J.h(e,b6)
u=h
if(u==null)u=J.fT(e,b6)
else u=!0
if(u)v=typeof h=="string"
f=d}}}}else e=a5
if(v){if(g)x=h
else{x=w?e:J.h(b9,b4)
h=J.h(y.F.a(x),b6)
x=h}B.bB(x)
x=new A.a_9(A.bye(f),x)
break A}a0=a5
a1=!1
a2=a5
v=!1
if(w){u=J.Q(b9)
a3=u.h(b9,b7)
if(a3==null)u=u.a4(b9,b7)
else u=!0
if(u)if(x.b(a3)){a4=J.h(a3,"outcome")
x=a4
if(x==null)x=J.fT(a3,"outcome")
else x=!0
if(x){a1=typeof a4=="string"
if(a1){a0=J.h(a3,b8)
x=a0
if(x==null)x=J.fT(a3,b8)
else x=!0
if(x)x=typeof a0=="string"
else x=v
a2=a4}else x=v}else x=v}else x=v
else x=v}else{x=v
a3=a5}if(x){if(a1)x=a0
else{x=w?a3:J.h(b9,b7)
a0=J.h(y.F.a(x),b8)
x=a0}B.bB(x)
x=new A.YK(A.bzd(a2),x)
break A}x=B.V(A.kx("Part",b9))}return x},
bye(d){var x
switch(d){case"LANGUAGE_UNSPECIFIED":x=C.a2W
break
case"PYTHON":x=C.a2X
break
default:x=B.V(A.kx("Language",d))}return x},
bzd(d){var x
switch(d){case"OUTCOME_UNSPECIFIED":x=C.b8a
break
case"OUTCOME_OK":x=C.b8b
break
case"OUTCOME_FAILED":x=C.b8c
break
case"OUTCOME_DEADLINE_EXCEEDED":x=C.b8d
break
default:x=B.V(A.kx("Language",d))}return x},
tq:function tq(d,e){this.a=d
this.b=e},
amU:function amU(){},
nx:function nx(d){this.a=d},
Zd:function Zd(d,e){this.a=d
this.b=e},
a_N:function a_N(d,e){this.a=d
this.b=e},
a_9:function a_9(d,e){this.a=d
this.b=e},
YK:function YK(d,e){this.a=d
this.b=e},
a1d:function a1d(d,e){this.a=d
this.b=e},
Do:function Do(d,e){this.a=d
this.b=e},
bbv(d){return new A.a_P(d)},
bKn(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=null,k="message"
A:{x=y.f
w=x.b(d)
v=l
u=l
t=!1
if(w){s=J.Q(d)
r=s.h(d,k)
q=r==null
if(q){v=s.a4(d,k)
p=v}else p=!0
if(p)if(typeof r=="string"){o=s.h(d,"details")
if(o==null)s=s.a4(d,"details")
else s=!0
if(s)if(y.j.b(o)){s=J.Q(o)
if(s.gn(o)>=1){n=s.h(o,0)
s=n
if(x.b(s)){y.F.a(n)
m=J.h(n,"reason")
x=m
if(x==null)x=J.fT(y.F.a(n),"reason")
else x=!0
if(x)x="API_KEY_INVALID"===m
else x=t}else x=t}else x=t}else x=t
else x=t
u=r}else x=t
else x=t}else{x=t
r=l
q=!1}if(x){x=new A.a0Z(u)
break A}x=!1
if(w){if(r==null)if(q)t=v
else{v=J.fT(d,k)
t=v
q=!0}else t=!0
if(t)x="User location is not supported for the API use."===r}if(x){x=new A.a74()
break A}x=!1
if(w){if(r==null)t=q?v:J.fT(d,k)
else t=!0
if(t)x=typeof r=="string"}if(x){x=new A.a5f(B.bB(w?r:J.h(d,k)))
break A}x=B.V(A.kx("server error",d))}return x},
kx(d,e){return new A.a_Q("Unhandled format for "+d+": "+B.j(e))},
a_P:function a_P(d){this.a=d},
a0Z:function a0Z(d){this.a=d},
a74:function a74(){},
a5f:function a5f(d){this.a=d},
a_Q:function a_Q(d){this.a=d},
bxq(d){var x,w
if(!D.q.p(d,"/"))return new B.Tz(d,"models")
x=B.b(d.split("/"),y.s)
w=D.m.ga6(x)
return new B.Tz(B.h8(x,1,null,y.N).br(0,"/"),w)},
at0:function at0(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
at1:function at1(){},
asZ:function asZ(){},
at_:function at_(){},
bFg(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=null,n=e.length,m="",l=o
if(n!==0){w=0
for(;;){if(!(w<n)){x=0
break}if(e.charCodeAt(w)===64){m=D.q.ad(e,0,w)
x=w+1
break}++w}if(x<n&&e.charCodeAt(x)===91){for(v=x,u=-1;v<n;++v){t=e.charCodeAt(v)
if(t===37&&u<0){s=D.q.eF(e,"25",v+1)?v+2:v
u=v
v=s}else if(t===93)break}if(v===n)throw B.c(B.cO("Invalid IPv6 host entry.",e,x))
r=u<0?v:u
B.blU(e,x+1,r);++v
if(v!==n&&e.charCodeAt(v)!==58)throw B.c(B.cO("Invalid end of authority",e,v))}else v=x
for(;v<n;++v)if(e.charCodeAt(v)===58){q=D.q.cB(e,v+1)
l=q.length!==0?B.fD(q,o):o
break}p=D.q.ad(e,x,v)}else p=o
return B.Ay(o,p,o,B.b(f.split("/"),y.s),l,g,d,m)}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[7],A)
C=c[11]
A.a3O.prototype={
k(d){return"ReachabilityError: "+this.a}}
A.Cr.prototype={
gbc(d){var x,w,v,u,t,s,r=this.a
A:{x=r.length
if(x<=0){w=this.b
B:{if(w instanceof A.a3s){v=w.a
u=w.b
t=v!=null?" due to "+v.k(0):""
s=u!=null?": "+u:""
B.V(A.bbv("Response was blocked"+t+s))}break B}t=null
break A}if(x>=1){t=r[0].gbc(0)
break A}throw B.c(new A.a3O("None of the patterns in the switch expression the matched input value. See https://github.com/dart-lang/language/issues/3488 for details."))}return t}}
A.a3s.prototype={}
A.aMw.prototype={}
A.wt.prototype={
gbc(d){var x,w,v,u,t,s,r,q,p=this.d
if(C.z7===p||C.z6===p){x=this.e
if(x!=null){w=x.length!==0
v=x}else{v=null
w=!1}u=w?": "+B.j(v):""
throw B.c(A.bbv("Candidate was blocked due to "+B.j(p)+u))}t=this.a.b
A:{s=t.length===1
if(s){r=t[0]
w=r instanceof A.nx}else{r=null
w=!1}if(w){w=s?r:t[0]
q=y.l.a(w).a
w=q
break A}w=D.m.dr(t,new A.alW())
if(w){w=y.T
w=B.nd(new B.db(t,w),new A.alX(),w.i("o.E"),y.N).br(0,"")
break A}w=null
break A}return w}}
A.E8.prototype={}
A.Ih.prototype={
G(){return"BlockReason."+this.b},
k(d){return this.b}}
A.xr.prototype={
G(){return"HarmCategory."+this.b},
d3(){switch(this.a){case 0:var x="HARM_CATEGORY_UNSPECIFIED"
break
case 1:x="HARM_CATEGORY_HARASSMENT"
break
case 2:x="HARM_CATEGORY_HATE_SPEECH"
break
case 3:x="HARM_CATEGORY_SEXUALLY_EXPLICIT"
break
case 4:x="HARM_CATEGORY_DANGEROUS_CONTENT"
break
default:x=null}return x}}
A.xs.prototype={
G(){return"HarmProbability."+this.b}}
A.Yq.prototype={}
A.Bp.prototype={}
A.tB.prototype={
G(){return"FinishReason."+this.b},
k(d){return this.b}}
A.auu.prototype={
QH(){var x=0,w=B.u(y.H),v,u=this,t
var $async$QH=B.p(function(d,e){if(d===1)return B.q(e,w)
for(;;)switch(x){case 0:t=y.N
t=B.x(t,t)
t.j(0,"x-goog-api-key",u.a)
t.j(0,"x-goog-api-client","genai-dart/0.4.7")
t.j(0,"Content-Type","application/json")
v=t
x=1
break
case 1:return B.r(v,w)}})
return B.t($async$QH,w)},
E4(d,e){return this.aWi(d,e)},
aWi(d,e){var x=0,w=B.u(y.G),v,u=this,t,s,r
var $async$E4=B.p(function(f,g){if(f===1)return B.q(g,w)
for(;;)switch(x){case 0:x=3
return B.d(u.QH(),$async$E4)
case 3:t=g
s=$.btg()
x=4
return B.d(B.bp6().$3$body$headers(d,s.gme().bB(e),t),$async$E4)
case 4:r=g
t=r.b
if(t>=500)throw B.c(A.bbv("Server Error ["+t+"]: "+r.gJB(0)))
t=r.w
v=y.G.a(s.gnj().bB(t))
x=1
break
case 1:return B.r(v,w)}})
return B.t($async$E4,w)}}
A.tq.prototype={
d3(){var x,w,v=B.x(y.N,y.X),u=this.a
if(u!=null)v.j(0,"role",u)
x=this.b
w=B.a4(x).i("af<1,I>")
x=B.L(new B.af(x,new A.amU(),w),w.i("aj.E"))
v.j(0,"parts",x)
return v}}
A.nx.prototype={
d3(){var x=y.N
return B.a5(["text",this.a],x,x)},
$iiR:1,
gbc(d){return this.a}}
A.Zd.prototype={
d3(){var x=y.N
return B.a5(["inlineData",B.a5(["data",D.pC.gme().bB(this.b),"mimeType",this.a],x,x)],x,y.H)},
$iiR:1}
A.a_N.prototype={
d3(){var x=y.N
return B.a5(["functionCall",B.a5(["name",this.a,"args",this.b],x,y.K)],x,y.R)},
$iiR:1}
A.a_9.prototype={
d3(){var x=y.N
return B.a5(["executable_code",B.a5(["langage",this.a.d3(),"code",this.b],x,x)],x,y.H)},
$iiR:1}
A.YK.prototype={
d3(){var x=y.N
return B.a5(["code_execution_result",B.a5(["outcome",this.a.d3(),"output",this.b],x,x)],x,y.H)},
$iiR:1}
A.a1d.prototype={
G(){return"Language."+this.b},
d3(){switch(this.a){case 0:var x="LANGUAGE_UNSPECIFIED"
break
case 1:x="PYTHON"
break
default:x=null}return x}}
A.Do.prototype={
G(){return"Outcome."+this.b},
d3(){switch(this.a){case 0:var x="OUTCOME_UNSPECIFIED"
break
case 1:x="OUTCOME_OK"
break
case 2:x="OUTCOME_FAILED"
break
case 3:x="OUTCOME_DEADLINE_EXCEEDED"
break
default:x=null}return x}}
A.a_P.prototype={
k(d){return"GenerativeAIException: "+this.a},
$ibA:1}
A.a0Z.prototype={
k(d){return this.a},
$ibA:1}
A.a74.prototype={$ibA:1}
A.a5f.prototype={
k(d){return this.a},
$ibA:1}
A.a_Q.prototype={
k(d){return this.a+"\nThis indicates a problem with the Google Generative AI SDK. Try updating to the latest version (https://pub.dev/packages/google_generative_ai/versions), or file an issue at https://github.com/google-gemini/generative-ai-dart/issues."},
$ibA:1}
A.at0.prototype={
axo(d,e,f,g,h){var x=B.x(y.N,y.X),w=this.a
x.j(0,"model",w.b+"/"+w.a)
w=B.a4(d).i("af<1,a1<l,I?>>")
w=B.L(new B.af(d,new A.at1(),w),w.i("aj.E"))
x.j(0,"contents",w)
return x}}
A.asZ.prototype={
Kx(d,e){return this.aSz(d,e)},
aSz(d,e){var x=0,w=B.u(y.x),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$Kx=B.p(function(a0,a1){if(a0===1){t.push(a1)
x=u}for(;;)switch(x){case 0:h=A.bFg("https","generativelanguage.googleapis.com","v1beta",null)
g=new A.at0(A.bxq("gemini-3.5-flash"),C.b_6,null,null,new A.auu("AQ.Ab8RN6KW_HpAX49W_JG-pINm9Kbs1m_LHmKjbXoufpOPoABYrg",null),h,null,null)
h=B.L(B.b([new A.nx('You are a specialized OCR and product extraction agent for a POS system. Your task is to read an image of a product list or invoice and extract all products and their quantities.\n\nFollow these rules strictly:\n1. Extract every visible product and its associated quantity.\n2. Preserve the product name exactly as written in the image.\n3. Handle Arabic, French, English, and mixed-language text.\n4. Distinguish clearly between the product name and the quantity.\n5. Return the data ONLY as a valid JSON array of objects.\n6. Do not include any markdown formatting (like ```json), no preamble, and no post-amble.\n7. If a quantity is not visible, use \'1\'.\n8. If the image is low quality, extract the most likely text.\n9. Never invent products or quantities that are not in the image.\n\nExpected JSON format:\n[\n  {\n    "name": "Coca Cola 33cl",\n    "quantity": "10"\n  },\n  {\n    "name": "Eau Min\xe9rale 1.5L",\n    "quantity": "5"\n  }\n]\n'),new A.Zd(e,new Uint8Array(B.aX(d)))],y.S),y.O)
s=B.b([new A.tq("user",h)],y.U)
u=4
h=g
m=h.axo(s,null,null,null,null)
l=h.e
k=h.f
j=k.gzh()
h=h.a
x=7
return B.d(l.E4(k.b_3(0,B.bi9(j,B.b([h.b,h.a+":generateContent"],y.s),B.a4(j).c)),m).bR(A.bI8(),y.I),$async$Kx)
case 7:r=a1
q=J.bai(r)
if(q==null){h=B.b([],y.m)
v=h
x=1
break}p=q
if(J.mD(p,"```json"))p=J.X5(p,"```json")[1].split("```")[0]
else if(J.mD(p,"```"))p=J.X5(p,"```")[1].split("```")[0]
p=J.ajY(p)
o=D.bi.yi(0,p,null)
h=J.d0(o,new A.at_(),y.H)
h=B.L(h,h.$ti.i("aj.E"))
v=h
x=1
break
u=2
x=6
break
case 4:u=3
f=t.pop()
n=B.Y(f)
B.j(n)
throw f
x=6
break
case 3:x=2
break
case 6:case 1:return B.r(v,w)
case 2:return B.q(t.at(-1),w)}})
return B.t($async$Kx,w)}}
var z=a.updateTypes(["D(iR)","l(nx)","I(iR)","a1<l,I?>(tq)","Cr(I)","wt(I?)","E8(I?)","Bp(I?)","iR(I?)"])
A.alW.prototype={
$1(d){return d instanceof A.nx},
$S:z+0}
A.alX.prototype={
$1(d){return d.a},
$S:z+1}
A.amU.prototype={
$1(d){return d.d3()},
$S:z+2}
A.at1.prototype={
$1(d){return d.d3()},
$S:z+3}
A.at_.prototype={
$1(d){var x,w,v=y.P.a(d),u=J.h(v,"name")
u=u==null?null:J.C(u)
if(u==null)u=""
x=J.h(v,"quantity")
x=x==null?null:J.C(x)
if(x==null)x="1"
w=y.N
return B.a5(["name",u,"quantity",x],w,w)},
$S:849};(function installTearOffs(){var x=a._static_1
x(A,"bI8","bKo",4)
x(A,"bI7","bHs",5)
x(A,"boA","bHx",6)
x(A,"boz","bHu",7)
x(A,"bII","bHv",8)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.a3O,B.dg)
w(B.I,[A.Cr,A.a3s,A.aMw,A.wt,A.E8,A.Yq,A.Bp,A.auu,A.tq,A.nx,A.Zd,A.a_N,A.a_9,A.YK,A.a_P,A.a0Z,A.a74,A.a5f,A.a_Q,A.at0,A.asZ])
w(B.jP,[A.alW,A.alX,A.amU,A.at1,A.at_])
w(B.rl,[A.Ih,A.xr,A.xs,A.tB,A.a1d,A.Do])})()
B.Ax(b.typeUniverse,JSON.parse('{"a3O":{"dg":[]},"nx":{"iR":[]},"Zd":{"iR":[]},"a_N":{"iR":[]},"a_9":{"iR":[]},"YK":{"iR":[]},"a_P":{"bA":[]},"a0Z":{"bA":[]},"a74":{"bA":[]},"a5f":{"bA":[]},"a_Q":{"bA":[]}}'))
var y=(function rtii(){var x=B.a7
return{t:x("wt"),M:x("Bp"),I:x("Cr"),u:x("y<wt>"),U:x("y<tq>"),m:x("y<a1<l,l>>"),S:x("y<iR>"),s:x("y<l>"),x:x("A<a1<l,l>>"),j:x("A<@>"),W:x("A<I?>"),R:x("a1<l,I>"),H:x("a1<l,l>"),P:x("a1<l,@>"),f:x("a1<@,@>"),G:x("a1<l,I?>"),F:x("a1<I?,I?>"),K:x("I"),O:x("iR"),n:x("E8"),N:x("l"),l:x("nx"),T:x("db<nx>"),X:x("I?")}})();(function constants(){var x=a.makeConstList
C.TH=new A.Ih(0,"unspecified")
C.TI=new A.Ih(1,"safety")
C.TJ=new A.Ih(2,"other")
C.a0h=new A.tB(0,"unspecified")
C.a0i=new A.tB(1,"stop")
C.a0j=new A.tB(2,"maxTokens")
C.z6=new A.tB(3,"safety")
C.z7=new A.tB(4,"recitation")
C.a0k=new A.tB(5,"other")
C.a0B=new A.xr(0,"unspecified")
C.a0C=new A.xr(1,"harassment")
C.a0D=new A.xr(2,"hateSpeech")
C.a0E=new A.xr(3,"sexuallyExplicit")
C.a0F=new A.xr(4,"dangerousContent")
C.a0G=new A.xs(0,"unspecified")
C.a0H=new A.xs(1,"negligible")
C.a0I=new A.xs(2,"low")
C.a0J=new A.xs(3,"medium")
C.a0K=new A.xs(4,"high")
C.a2W=new A.a1d(0,"unspecified")
C.a2X=new A.a1d(1,"python")
C.b_6=x([],B.a7("y<bOV>"))
C.b8a=new A.Do(0,"unspecified")
C.b8b=new A.Do(1,"ok")
C.b8c=new A.Do(2,"failed")
C.b8d=new A.Do(3,"deadlineExceeded")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"bSK","btg",()=>new B.S1(D.bi,D.ay,B.a7("Ll").i("S1<fo.S,fo.T,A<n>>")))
x($,"bNk","bqd",()=>new A.asZ())})()};
(a=>{a["X0xhphL9Hq+y92S8+P1jLXnLT+Q="]=a.current})($__dart_deferred_initializers__);