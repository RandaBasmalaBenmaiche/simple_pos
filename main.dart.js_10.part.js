((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={a5t:function a5t(d){this.a=d},
bzQ(d){var x
switch(d){case"BLOCK_REASON_UNSPECIFIED":x=C.V8
break
case"SAFETY":x=C.V9
break
case"OTHER":x=C.Va
break
default:x=B.W(A.kN("BlockReason",d))}return x},
bD5(d){var x
switch(d){case"HARM_CATEGORY_UNSPECIFIED":x=C.a2k
break
case"HARM_CATEGORY_HARASSMENT":x=C.a2l
break
case"HARM_CATEGORY_HATE_SPEECH":x=C.a2m
break
case"HARM_CATEGORY_SEXUALLY_EXPLICIT":x=C.a2n
break
case"HARM_CATEGORY_DANGEROUS_CONTENT":x=C.a2o
break
default:x=B.W(A.kN("HarmCategory",d))}return x},
bD6(d){var x
switch(d){case"UNSPECIFIED":x=C.a2p
break
case"NEGLIGIBLE":x=C.a2q
break
case"LOW":x=C.a2r
break
case"MEDIUM":x=C.a2s
break
case"HIGH":x=C.a2t
break
default:x=B.W(A.kN("HarmProbability",d))}return x},
bCx(d){var x
switch(d){case"UNSPECIFIED":x=C.a2_
break
case"STOP":x=C.a20
break
case"MAX_TOKENS":x=C.a21
break
case"SAFETY":x=C.A0
break
case"RECITATION":x=C.A1
break
case"OTHER":x=C.a22
break
default:x=B.W(A.kN("FinishReason",d))}return x},
bQw(d){var x,w,v,u,t,s,r,q,p,o,n=null,m="error",l="candidates",k="promptFeedback",j="usageMetadata",i=y.f.b(d),h=!1
if(i){x=J.N(d)
w=x.h(d,m)
if(w==null)x=x.a5(d,m)
else x=!0
if(x)h=w!=null}else w=n
if(h){v=i?w:J.i(d,m)
throw B.c(A.bQv(v==null?B.wr(v):v))}A:{h=!1
if(i){x=J.N(d)
u=x.h(d,l)
if(u==null)x=x.a5(d,l)
else x=!0
if(x)h=y.j.b(u)}else u=n
if(h){h=i?u:J.i(d,l)
h=J.cY(y.W.a(h),A.bO6(),y.t)
h=B.F(h,h.$ti.i("ac.E"))
break A}h=B.b([],y.u)
break A}B:{x=!1
if(i){t=J.N(d)
s=t.h(d,k)
if(s==null)t=t.a5(d,k)
else t=!0
if(t)x=s!=null}else s=n
if(x){r=i?s:J.i(d,k)
x=A.bNt(r==null?B.wr(r):r)
break B}x=n
break B}C:{t=!1
if(i){q=J.N(d)
p=q.h(d,j)
if(p==null)q=q.a5(d,j)
else q=!0
if(q)t=p!=null}else p=n
if(t){o=i?p:J.i(d,j)
A.bNv(o==null?B.wr(o):o)
break C}break C}return new A.Dj(h,x)},
bNp(d){var x,w,v,u,t,s,r,q="safetyRatings",p="citationMetadata",o="finishReason",n="finishMessage"
if(!y.f.b(d))throw B.c(A.kN("Candidate",d))
x=J.d8(d)
if(x.a5(d,"content")){w=x.h(d,"content")
w=A.bQu(w==null?B.wr(w):w)}else w=new A.u_(null,B.b([],y.S))
A:{v=x.h(d,q)
if(v==null)u=x.a5(d,q)
else u=!0
if(u)u=y.W.b(v)
else u=!1
if(u){u=J.cY(v,A.btB(),y.n)
B.F(u,u.$ti.i("ac.E"))
break A}break A}B:{t=x.h(d,p)
if(t==null)u=x.a5(d,p)
else u=!0
if(u)u=t!=null
else u=!1
if(u){A.bNq(t)
break B}break B}C:{s=x.h(d,o)
if(s==null)u=x.a5(d,o)
else u=!0
if(u)u=s!=null
else u=!1
if(u){u=A.bCx(s)
break C}u=null
break C}D:{r=x.h(d,n)
if(r==null)x=x.a5(d,n)
else x=!0
if(x)x=typeof r=="string"
else x=!1
if(x){x=r
break D}x=null
break D}return new A.x4(w,u,x)},
bNt(d){var x,w,v,u,t,s,r,q="safetyRatings",p="blockReason",o="blockReasonMessage"
A:{x=y.f.b(d)
w=!1
if(x){v=J.N(d)
u=v.h(d,q)
if(u==null)v=v.a5(d,q)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,q)
y.W.a(w)
B:{v=J.N(d)
t=v.h(d,p)
if(t==null)s=v.a5(d,p)
else s=!0
if(s)s=typeof t=="string"
else s=!1
if(s){s=A.bzQ(t)
break B}s=null
break B}C:{r=v.h(d,o)
if(r==null)v=v.a5(d,o)
else v=!0
if(v)v=typeof r=="string"
else v=!1
if(v){v=r
break C}v=null
break C}w=J.cY(w,A.btB(),y.n)
B.F(w,w.$ti.i("ac.E"))
w=new A.a55(s,v)
break A}w=B.W(A.kN("PromptFeedback",d))}return w},
bNv(d){var x,w,v,u,t="promptTokenCount",s="candidatesTokenCount",r="totalTokenCount"
if(!y.G.b(d))throw B.c(A.kN("UsageMetadata",d))
A:{x=J.N(d)
w=x.h(d,t)
if(w==null)x.a5(d,t)
break A}B:{v=x.h(d,s)
if(v==null)x.a5(d,s)
break B}C:{u=x.h(d,r)
if(u==null)x.a5(d,r)
break C}return new A.aQ4()},
bNu(d){var x,w,v,u,t,s,r,q,p="category",o="probability"
A:{x=null
w=!1
v=null
u=!1
if(y.f.b(d)){t=J.N(d)
s=t.h(d,p)
if(s==null)r=t.a5(d,p)
else r=!0
if(r){w=s!=null
if(w){x=t.h(d,o)
if(x==null)t=t.a5(d,o)
else t=!0
if(t)u=x!=null
v=s}}}if(u){q=w?x:J.i(d,o)
if(q==null)q=B.wr(q)
A.bD5(v)
A.bD6(q)
u=new A.F3()
break A}u=B.W(A.kN("SafetyRating",d))}return u},
bNq(d){var x,w,v,u,t,s="citationSources",r="citations"
A:{x=y.f.b(d)
w=!1
if(x){v=J.N(d)
u=v.h(d,s)
if(u==null)v=v.a5(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,s)
w=J.cY(y.W.a(w),A.btA(),y.M)
B.F(w,w.$ti.i("ac.E"))
w=new A.ZU()
break A}w=!1
if(x){v=J.N(d)
t=v.h(d,r)
if(t==null)v=v.a5(d,r)
else v=!0
if(v)w=y.j.b(t)}else t=null
if(w){w=x?t:J.i(d,r)
w=J.cY(y.W.a(w),A.btA(),y.M)
B.F(w,w.$ti.i("ac.E"))
w=new A.ZU()
break A}w=B.W(A.kN("CitationMetadata",d))}return w},
bNr(d){var x,w
if(!y.f.b(d))throw B.c(A.kN("CitationSource",d))
x=J.N(d)
w=B.cn(x.h(d,"uri"))
B.ca(x.h(d,"startIndex"))
B.ca(x.h(d,"endIndex"))
if(w!=null)B.fE(w,0,null)
B.cn(x.h(d,"license"))
return new A.Ci()},
Dj:function Dj(d,e){this.a=d
this.b=e},
a55:function a55(d,e){this.a=d
this.b=e},
aQ4:function aQ4(){},
x4:function x4(d,e,f){this.a=d
this.d=e
this.e=f},
aoa:function aoa(){},
aob:function aob(){},
F3:function F3(){},
Js:function Js(d,e){this.a=d
this.b=e},
yc:function yc(d,e){this.a=d
this.b=e},
yd:function yd(d,e){this.a=d
this.b=e},
ZU:function ZU(){},
Ci:function Ci(){},
ub:function ub(d,e){this.a=d
this.b=e},
awZ:function awZ(d,e){this.a=d
this.b=e},
bQu(d){var x,w,v,u,t,s="parts"
A:{x=y.f.b(d)
w=!1
if(x){v=J.N(d)
u=v.h(d,s)
if(u==null)v=v.a5(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,s)
y.W.a(w)
B:{v=J.N(d)
t=v.h(d,"role")
if(t==null)v=v.a5(d,"role")
else v=!0
if(v)v=typeof t=="string"
else v=!1
if(v){v=t
break B}v=null
break B}w=J.cY(w,A.bOK(),y.O)
w=B.F(w,w.$ti.i("ac.E"))
w=new A.u_(v,w)
break A}w=B.W(A.kN("Content",d))}return w},
bNs(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6="text",a7="functionCall",a8="name",a9="args",b0="functionResponse",b1="response",b2="inlineData",b3="mimeType",b4="executableCode",b5="language",b6="code",b7="codeExecutionResult",b8="output"
A:{x=y.f
w=x.b(b9)
v=!1
if(w){u=J.N(b9)
t=u.h(b9,a6)
if(t==null)u=u.a5(b9,a6)
else u=!0
if(u)v=typeof t=="string"}else t=a5
if(v){x=new A.nO(B.bD(w?t:J.i(b9,a6)))
break A}s=a5
r=!1
q=a5
v=!1
if(w){u=J.N(b9)
p=u.h(b9,a7)
if(p==null)u=u.a5(b9,a7)
else u=!0
if(u)if(x.b(p)){o=J.i(p,a8)
u=o
if(u==null)u=J.h6(p,a8)
else u=!0
if(u){r=typeof o=="string"
if(r){s=J.i(p,a9)
u=s
if(u==null)u=J.h6(p,a9)
else u=!0
if(u)v=y.G.b(s)
q=o}}}}else p=a5
if(v){if(r)x=s
else{x=w?p:J.i(b9,a7)
s=J.i(y.F.a(x),a9)
x=s}x=new A.a1n(q,y.G.a(x))
break A}v=!1
if(w){u=J.N(b9)
n=u.h(b9,b0)
if(n==null)u=u.a5(b9,b0)
else u=!0
if(u)if(x.b(n)){m=J.i(n,a8)
u=m
if(u==null)u=J.h6(n,a8)
else u=!0
if(u)if(typeof m=="string"){l=J.i(n,b1)
u=l
if(u==null)u=J.h6(n,b1)
else u=!0
if(u)v=y.G.b(l)}}}if(v)B.W(B.eb("FunctionResponse part not yet supported"))
v=!1
if(w){u=J.N(b9)
k=u.h(b9,b2)
if(k==null)u=u.a5(b9,b2)
else u=!0
if(u)if(x.b(k)){j=J.i(k,b3)
u=j
if(u==null)u=J.h6(k,b3)
else u=!0
if(u)if(typeof j=="string"){i=J.i(k,"data")
u=i
if(u==null)u=J.h6(k,"data")
else u=!0
if(u)v=typeof i=="string"}}}if(v)B.W(B.eb("inlineData content part not yet supported"))
h=a5
g=!1
f=a5
v=!1
if(w){u=J.N(b9)
e=u.h(b9,b4)
if(e==null)u=u.a5(b9,b4)
else u=!0
if(u)if(x.b(e)){d=J.i(e,b5)
u=d
if(u==null)u=J.h6(e,b5)
else u=!0
if(u){g=typeof d=="string"
if(g){h=J.i(e,b6)
u=h
if(u==null)u=J.h6(e,b6)
else u=!0
if(u)v=typeof h=="string"
f=d}}}}else e=a5
if(v){if(g)x=h
else{x=w?e:J.i(b9,b4)
h=J.i(y.F.a(x),b6)
x=h}B.bD(x)
x=new A.a0H(A.bDN(f),x)
break A}a0=a5
a1=!1
a2=a5
v=!1
if(w){u=J.N(b9)
a3=u.h(b9,b7)
if(a3==null)u=u.a5(b9,b7)
else u=!0
if(u)if(x.b(a3)){a4=J.i(a3,"outcome")
x=a4
if(x==null)x=J.h6(a3,"outcome")
else x=!0
if(x){a1=typeof a4=="string"
if(a1){a0=J.i(a3,b8)
x=a0
if(x==null)x=J.h6(a3,b8)
else x=!0
if(x)x=typeof a0=="string"
else x=v
a2=a4}else x=v}else x=v}else x=v
else x=v}else{x=v
a3=a5}if(x){if(a1)x=a0
else{x=w?a3:J.i(b9,b7)
a0=J.i(y.F.a(x),b8)
x=a0}B.bD(x)
x=new A.a_e(A.bEO(a2),x)
break A}x=B.W(A.kN("Part",b9))}return x},
bDN(d){var x
switch(d){case"LANGUAGE_UNSPECIFIED":x=C.a4V
break
case"PYTHON":x=C.a4W
break
default:x=B.W(A.kN("Language",d))}return x},
bEO(d){var x
switch(d){case"OUTCOME_UNSPECIFIED":x=C.bae
break
case"OUTCOME_OK":x=C.baf
break
case"OUTCOME_FAILED":x=C.bag
break
case"OUTCOME_DEADLINE_EXCEEDED":x=C.bah
break
default:x=B.W(A.kN("Language",d))}return x},
u_:function u_(d,e){this.a=d
this.b=e},
apb:function apb(){},
nO:function nO(d){this.a=d},
a_J:function a_J(d,e){this.a=d
this.b=e},
a1n:function a1n(d,e){this.a=d
this.b=e},
a0H:function a0H(d,e){this.a=d
this.b=e},
a_e:function a_e(d,e){this.a=d
this.b=e},
a2M:function a2M(d,e){this.a=d
this.b=e},
Eg:function Eg(d,e){this.a=d
this.b=e},
bg3(d){return new A.a1o(d)},
bQv(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=null,k="message"
A:{x=y.f
w=x.b(d)
v=l
u=l
t=!1
if(w){s=J.N(d)
r=s.h(d,k)
q=r==null
if(q){v=s.a5(d,k)
p=v}else p=!0
if(p)if(typeof r=="string"){o=s.h(d,"details")
if(o==null)s=s.a5(d,"details")
else s=!0
if(s)if(y.j.b(o)){s=J.N(o)
if(s.gp(o)>=1){n=s.h(o,0)
s=n
if(x.b(s)){y.F.a(n)
m=J.i(n,"reason")
x=m
if(x==null)x=J.h6(y.F.a(n),"reason")
else x=!0
if(x)x="API_KEY_INVALID"===m
else x=t}else x=t}else x=t}else x=t
else x=t
u=r}else x=t
else x=t}else{x=t
r=l
q=!1}if(x){x=new A.a2x(u)
break A}x=!1
if(w){if(r==null)if(q)t=v
else{v=J.h6(d,k)
t=v
q=!0}else t=!0
if(t)x="User location is not supported for the API use."===r}if(x){x=new A.a8K()
break A}x=!1
if(w){if(r==null)t=q?v:J.h6(d,k)
else t=!0
if(t)x=typeof r=="string"}if(x){x=new A.a6X(B.bD(w?r:J.i(d,k)))
break A}x=B.W(A.kN("server error",d))}return x},
kN(d,e){return new A.a1p("Unhandled format for "+d+": "+B.j(e))},
a1o:function a1o(d){this.a=d},
a2x:function a2x(d){this.a=d},
a8K:function a8K(){},
a6X:function a6X(d){this.a=d},
a1p:function a1p(d){this.a=d},
bCZ(d){var x,w
if(!D.q.n(d,"/"))return new B.UW(d,"models")
x=B.b(d.split("/"),y.s)
w=D.m.ga8(x)
return new B.UW(B.h1(x,1,null,y.N).bs(0,"/"),w)},
avv:function avv(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
avw:function avw(){},
avt:function avt(){},
avu:function avu(){},
bL9(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=null,n=e.length,m="",l=o
if(n!==0){w=0
for(;;){if(!(w<n)){x=0
break}if(e.charCodeAt(w)===64){m=D.q.ad(e,0,w)
x=w+1
break}++w}if(x<n&&e.charCodeAt(x)===91){for(v=x,u=-1;v<n;++v){t=e.charCodeAt(v)
if(t===37&&u<0){s=D.q.eH(e,"25",v+1)?v+2:v
u=v
v=s}else if(t===93)break}if(v===n)throw B.c(B.cU("Invalid IPv6 host entry.",e,x))
r=u<0?v:u
B.bqS(e,x+1,r);++v
if(v!==n&&e.charCodeAt(v)!==58)throw B.c(B.cU("Invalid end of authority",e,v))}else v=x
for(;v<n;++v)if(e.charCodeAt(v)===58){q=D.q.cn(e,v+1)
l=q.length!==0?B.ew(q,o):o
break}p=D.q.ad(e,x,v)}else p=o
return B.Bm(o,p,o,B.b(f.split("/"),y.s),l,g,d,m)}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[9],A)
C=c[15]
A.a5t.prototype={
k(d){return"ReachabilityError: "+this.a}}
A.Dj.prototype={
gba(d){var x,w,v,u,t,s,r=this.a
A:{x=r.length
if(x<=0){w=this.b
B:{if(w instanceof A.a55){v=w.a
u=w.b
t=v!=null?" due to "+v.k(0):""
s=u!=null?": "+u:""
B.W(A.bg3("Response was blocked"+t+s))}break B}t=null
break A}if(x>=1){t=r[0].gba(0)
break A}throw B.c(new A.a5t("None of the patterns in the switch expression the matched input value. See https://github.com/dart-lang/language/issues/3488 for details."))}return t}}
A.a55.prototype={}
A.aQ4.prototype={}
A.x4.prototype={
gba(d){var x,w,v,u,t,s,r,q,p=this.d
if(C.A1===p||C.A0===p){x=this.e
if(x!=null){w=x.length!==0
v=x}else{v=null
w=!1}u=w?": "+B.j(v):""
throw B.c(A.bg3("Candidate was blocked due to "+B.j(p)+u))}t=this.a.b
A:{s=t.length===1
if(s){r=t[0]
w=r instanceof A.nO}else{r=null
w=!1}if(w){w=s?r:t[0]
q=y.l.a(w).a
w=q
break A}w=D.m.dj(t,new A.aoa())
if(w){w=y.T
w=B.nv(new B.df(t,w),new A.aob(),w.i("u.E"),y.N).bs(0,"")
break A}w=null
break A}return w}}
A.F3.prototype={}
A.Js.prototype={
G(){return"BlockReason."+this.b},
k(d){return this.b}}
A.yc.prototype={
G(){return"HarmCategory."+this.b},
d_(){switch(this.a){case 0:var x="HARM_CATEGORY_UNSPECIFIED"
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
A.yd.prototype={
G(){return"HarmProbability."+this.b}}
A.ZU.prototype={}
A.Ci.prototype={}
A.ub.prototype={
G(){return"FinishReason."+this.b},
k(d){return this.b}}
A.awZ.prototype={
RW(){var x=0,w=B.r(y.H),v,u=this,t
var $async$RW=B.n(function(d,e){if(d===1)return B.o(e,w)
for(;;)switch(x){case 0:t=y.N
t=B.x(t,t)
t.j(0,"x-goog-api-key",u.a)
t.j(0,"x-goog-api-client","genai-dart/0.4.7")
t.j(0,"Content-Type","application/json")
v=t
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$RW,w)},
ET(d,e){return this.aYX(d,e)},
aYX(d,e){var x=0,w=B.r(y.G),v,u=this,t,s,r
var $async$ET=B.n(function(f,g){if(f===1)return B.o(g,w)
for(;;)switch(x){case 0:x=3
return B.d(u.RW(),$async$ET)
case 3:t=g
s=$.byz()
x=4
return B.d(B.bu8().$3$body$headers(d,s.glt().bB(e),t),$async$ET)
case 4:r=g
t=r.b
if(t>=500)throw B.c(A.bg3("Server Error ["+t+"]: "+r.gKG(0)))
t=r.w
v=y.G.a(s.gnt().bB(t))
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$ET,w)}}
A.u_.prototype={
d_(){var x,w,v=B.x(y.N,y.X),u=this.a
if(u!=null)v.j(0,"role",u)
x=this.b
w=B.a1(x).i("a9<1,K>")
x=B.F(new B.a9(x,new A.apb(),w),w.i("ac.E"))
v.j(0,"parts",x)
return v}}
A.nO.prototype={
d_(){var x=y.N
return B.a2(["text",this.a],x,x)},
$ij2:1,
gba(d){return this.a}}
A.a_J.prototype={
d_(){var x=y.N
return B.a2(["inlineData",B.a2(["data",D.lr.glt().bB(this.b),"mimeType",this.a],x,x)],x,y.H)},
$ij2:1}
A.a1n.prototype={
d_(){var x=y.N
return B.a2(["functionCall",B.a2(["name",this.a,"args",this.b],x,y.K)],x,y.R)},
$ij2:1}
A.a0H.prototype={
d_(){var x=y.N
return B.a2(["executable_code",B.a2(["langage",this.a.d_(),"code",this.b],x,x)],x,y.H)},
$ij2:1}
A.a_e.prototype={
d_(){var x=y.N
return B.a2(["code_execution_result",B.a2(["outcome",this.a.d_(),"output",this.b],x,x)],x,y.H)},
$ij2:1}
A.a2M.prototype={
G(){return"Language."+this.b},
d_(){switch(this.a){case 0:var x="LANGUAGE_UNSPECIFIED"
break
case 1:x="PYTHON"
break
default:x=null}return x}}
A.Eg.prototype={
G(){return"Outcome."+this.b},
d_(){switch(this.a){case 0:var x="OUTCOME_UNSPECIFIED"
break
case 1:x="OUTCOME_OK"
break
case 2:x="OUTCOME_FAILED"
break
case 3:x="OUTCOME_DEADLINE_EXCEEDED"
break
default:x=null}return x}}
A.a1o.prototype={
k(d){return"GenerativeAIException: "+this.a},
$ibn:1}
A.a2x.prototype={
k(d){return this.a},
$ibn:1}
A.a8K.prototype={$ibn:1}
A.a6X.prototype={
k(d){return this.a},
$ibn:1}
A.a1p.prototype={
k(d){return this.a+"\nThis indicates a problem with the Google Generative AI SDK. Try updating to the latest version (https://pub.dev/packages/google_generative_ai/versions), or file an issue at https://github.com/google-gemini/generative-ai-dart/issues."},
$ibn:1}
A.avv.prototype={
azr(d,e,f,g,h){var x=B.x(y.N,y.X),w=this.a
x.j(0,"model",w.b+"/"+w.a)
w=B.a1(d).i("a9<1,a3<h,K?>>")
w=B.F(new B.a9(d,new A.avw(),w),w.i("ac.E"))
x.j(0,"contents",w)
return x}}
A.avt.prototype={
LD(d,e){return this.aVc(d,e)},
aVc(d,e){var x=0,w=B.r(y.x),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$LD=B.n(function(a0,a1){if(a0===1){t.push(a1)
x=u}for(;;)switch(x){case 0:h=A.bL9("https","generativelanguage.googleapis.com","v1beta",null)
g=new A.avv(A.bCZ("gemini-3.5-flash"),C.b17,null,null,new A.awZ("AQ.Ab8RN6KW_HpAX49W_JG-pINm9Kbs1m_LHmKjbXoufpOPoABYrg",null),h,null,null)
h=B.F(B.b([new A.nO('You are a specialized OCR and product extraction agent for a POS system. Your task is to read an image of a product list or invoice and extract all products and their quantities.\n\nFollow these rules strictly:\n1. Extract every visible product and its associated quantity.\n2. Preserve the product name exactly as written in the image.\n3. Handle Arabic, French, English, and mixed-language text.\n4. Distinguish clearly between the product name and the quantity.\n5. Return the data ONLY as a valid JSON array of objects.\n6. Do not include any markdown formatting (like ```json), no preamble, and no post-amble.\n7. If a quantity is not visible, use \'1\'.\n8. If the image is low quality, extract the most likely text.\n9. Never invent products or quantities that are not in the image.\n\nExpected JSON format:\n[\n  {\n    "name": "Coca Cola 33cl",\n    "quantity": "10"\n  },\n  {\n    "name": "Eau Min\xe9rale 1.5L",\n    "quantity": "5"\n  }\n]\n'),new A.a_J(e,new Uint8Array(B.aV(d)))],y.S),y.O)
s=B.b([new A.u_("user",h)],y.U)
u=4
h=g
m=h.azr(s,null,null,null,null)
l=h.e
k=h.f
j=k.gzR()
h=h.a
x=7
return B.d(l.ET(k.b1Q(0,B.bn2(j,B.b([h.b,h.a+":generateContent"],y.s),B.a1(j).c)),m).bD(A.bO7(),y.I),$async$LD)
case 7:r=a1
q=J.beQ(r)
if(q==null){h=B.b([],y.m)
v=h
x=1
break}p=q
if(J.kP(p,"```json"))p=J.Yy(p,"```json")[1].split("```")[0]
else if(J.kP(p,"```"))p=J.Yy(p,"```")[1].split("```")[0]
p=J.alS(p)
o=D.ba.vH(0,p,null)
h=J.cY(o,new A.avu(),y.H)
h=B.F(h,h.$ti.i("ac.E"))
v=h
x=1
break
u=2
x=6
break
case 4:u=3
f=t.pop()
n=B.X(f)
B.j(n)
throw f
x=6
break
case 3:x=2
break
case 6:case 1:return B.p(v,w)
case 2:return B.o(t.at(-1),w)}})
return B.q($async$LD,w)}}
var z=a.updateTypes(["D(j2)","h(nO)","K(j2)","a3<h,K?>(u_)","Dj(K)","x4(K?)","F3(K?)","Ci(K?)","j2(K?)"])
A.aoa.prototype={
$1(d){return d instanceof A.nO},
$S:z+0}
A.aob.prototype={
$1(d){return d.a},
$S:z+1}
A.apb.prototype={
$1(d){return d.d_()},
$S:z+2}
A.avw.prototype={
$1(d){return d.d_()},
$S:z+3}
A.avu.prototype={
$1(d){var x,w,v=y.P.a(d),u=J.i(v,"name")
u=u==null?null:J.B(u)
if(u==null)u=""
x=J.i(v,"quantity")
x=x==null?null:J.B(x)
if(x==null)x="1"
w=y.N
return B.a2(["name",u,"quantity",x],w,w)},
$S:876};(function installTearOffs(){var x=a._static_1
x(A,"bO7","bQw",4)
x(A,"bO6","bNp",5)
x(A,"btB","bNu",6)
x(A,"btA","bNr",7)
x(A,"bOK","bNs",8)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.a5t,B.cG)
w(B.K,[A.Dj,A.a55,A.aQ4,A.x4,A.F3,A.ZU,A.Ci,A.awZ,A.u_,A.nO,A.a_J,A.a1n,A.a0H,A.a_e,A.a1o,A.a2x,A.a8K,A.a6X,A.a1p,A.avv,A.avt])
w(B.iU,[A.aoa,A.aob,A.apb,A.avw,A.avu])
w(B.pJ,[A.Js,A.yc,A.yd,A.ub,A.a2M,A.Eg])})()
B.pU(b.typeUniverse,JSON.parse('{"a5t":{"cG":[]},"nO":{"j2":[]},"a_J":{"j2":[]},"a1n":{"j2":[]},"a0H":{"j2":[]},"a_e":{"j2":[]},"a1o":{"bn":[]},"a2x":{"bn":[]},"a8K":{"bn":[]},"a6X":{"bn":[]},"a1p":{"bn":[]}}'))
var y=(function rtii(){var x=B.a5
return{t:x("x4"),M:x("Ci"),I:x("Dj"),u:x("y<x4>"),U:x("y<u_>"),m:x("y<a3<h,h>>"),S:x("y<j2>"),s:x("y<h>"),x:x("A<a3<h,h>>"),j:x("A<@>"),W:x("A<K?>"),R:x("a3<h,K>"),H:x("a3<h,h>"),P:x("a3<h,@>"),f:x("a3<@,@>"),G:x("a3<h,K?>"),F:x("a3<K?,K?>"),K:x("K"),O:x("j2"),n:x("F3"),N:x("h"),l:x("nO"),T:x("df<nO>"),X:x("K?")}})();(function constants(){var x=a.makeConstList
C.V8=new A.Js(0,"unspecified")
C.V9=new A.Js(1,"safety")
C.Va=new A.Js(2,"other")
C.a2_=new A.ub(0,"unspecified")
C.a20=new A.ub(1,"stop")
C.a21=new A.ub(2,"maxTokens")
C.A0=new A.ub(3,"safety")
C.A1=new A.ub(4,"recitation")
C.a22=new A.ub(5,"other")
C.a2k=new A.yc(0,"unspecified")
C.a2l=new A.yc(1,"harassment")
C.a2m=new A.yc(2,"hateSpeech")
C.a2n=new A.yc(3,"sexuallyExplicit")
C.a2o=new A.yc(4,"dangerousContent")
C.a2p=new A.yd(0,"unspecified")
C.a2q=new A.yd(1,"negligible")
C.a2r=new A.yd(2,"low")
C.a2s=new A.yd(3,"medium")
C.a2t=new A.yd(4,"high")
C.a4V=new A.a2M(0,"unspecified")
C.a4W=new A.a2M(1,"python")
C.b17=x([],B.a5("y<bVc>"))
C.bae=new A.Eg(0,"unspecified")
C.baf=new A.Eg(1,"ok")
C.bag=new A.Eg(2,"failed")
C.bah=new A.Eg(3,"deadlineExceeded")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"bZ9","byz",()=>new B.Tn(D.ba,D.aw,B.a5("MC").i("Tn<fx.S,fx.T,A<t>>")))
x($,"bTy","bvq",()=>new A.avt())})()};
(a=>{a["HtusUjxvTAHMvi0+9Vy4ToiNM9g="]=a.current})($__dart_deferred_initializers__);