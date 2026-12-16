((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={a4P:function a4P(d){this.a=d},
bxW(d){var x
switch(d){case"BLOCK_REASON_UNSPECIFIED":x=C.UQ
break
case"SAFETY":x=C.UR
break
case"OTHER":x=C.US
break
default:x=B.V(A.kE("BlockReason",d))}return x},
bB8(d){var x
switch(d){case"HARM_CATEGORY_UNSPECIFIED":x=C.a1U
break
case"HARM_CATEGORY_HARASSMENT":x=C.a1V
break
case"HARM_CATEGORY_HATE_SPEECH":x=C.a1W
break
case"HARM_CATEGORY_SEXUALLY_EXPLICIT":x=C.a1X
break
case"HARM_CATEGORY_DANGEROUS_CONTENT":x=C.a1Y
break
default:x=B.V(A.kE("HarmCategory",d))}return x},
bB9(d){var x
switch(d){case"UNSPECIFIED":x=C.a1Z
break
case"NEGLIGIBLE":x=C.a2_
break
case"LOW":x=C.a20
break
case"MEDIUM":x=C.a21
break
case"HIGH":x=C.a22
break
default:x=B.V(A.kE("HarmProbability",d))}return x},
bAA(d){var x
switch(d){case"UNSPECIFIED":x=C.a1z
break
case"STOP":x=C.a1A
break
case"MAX_TOKENS":x=C.a1B
break
case"SAFETY":x=C.zO
break
case"RECITATION":x=C.zP
break
case"OTHER":x=C.a1C
break
default:x=B.V(A.kE("FinishReason",d))}return x},
bOo(d){var x,w,v,u,t,s,r,q,p,o,n=null,m="error",l="candidates",k="promptFeedback",j="usageMetadata",i=y.f.b(d),h=!1
if(i){x=J.P(d)
w=x.h(d,m)
if(w==null)x=x.a3(d,m)
else x=!0
if(x)h=w!=null}else w=n
if(h){v=i?w:J.i(d,m)
throw B.c(A.bOn(v==null?B.wf(v):v))}A:{h=!1
if(i){x=J.P(d)
u=x.h(d,l)
if(u==null)x=x.a3(d,l)
else x=!0
if(x)h=y.j.b(u)}else u=n
if(h){h=i?u:J.i(d,l)
h=J.cV(y.W.a(h),A.bM4(),y.t)
h=B.F(h,h.$ti.i("ab.E"))
break A}h=B.b([],y.u)
break A}B:{x=!1
if(i){t=J.P(d)
s=t.h(d,k)
if(s==null)t=t.a3(d,k)
else t=!0
if(t)x=s!=null}else s=n
if(x){r=i?s:J.i(d,k)
x=A.bLs(r==null?B.wf(r):r)
break B}x=n
break B}C:{t=!1
if(i){q=J.P(d)
p=q.h(d,j)
if(p==null)q=q.a3(d,j)
else q=!0
if(q)t=p!=null}else p=n
if(t){o=i?p:J.i(d,j)
A.bLu(o==null?B.wf(o):o)
break C}break C}return new A.CY(h,x)},
bLo(d){var x,w,v,u,t,s,r,q="safetyRatings",p="citationMetadata",o="finishReason",n="finishMessage"
if(!y.f.b(d))throw B.c(A.kE("Candidate",d))
x=J.df(d)
if(x.a3(d,"content")){w=x.h(d,"content")
w=A.bOm(w==null?B.wf(w):w)}else w=new A.tO(null,B.b([],y.S))
A:{v=x.h(d,q)
if(v==null)u=x.a3(d,q)
else u=!0
if(u)u=y.W.b(v)
else u=!1
if(u){u=J.cV(v,A.brW(),y.n)
B.F(u,u.$ti.i("ab.E"))
break A}break A}B:{t=x.h(d,p)
if(t==null)u=x.a3(d,p)
else u=!0
if(u)u=t!=null
else u=!1
if(u){A.bLp(t)
break B}break B}C:{s=x.h(d,o)
if(s==null)u=x.a3(d,o)
else u=!0
if(u)u=s!=null
else u=!1
if(u){u=A.bAA(s)
break C}u=null
break C}D:{r=x.h(d,n)
if(r==null)x=x.a3(d,n)
else x=!0
if(x)x=typeof r=="string"
else x=!1
if(x){x=r
break D}x=null
break D}return new A.wT(w,u,x)},
bLs(d){var x,w,v,u,t,s,r,q="safetyRatings",p="blockReason",o="blockReasonMessage"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,q)
if(u==null)v=v.a3(d,q)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,q)
y.W.a(w)
B:{v=J.P(d)
t=v.h(d,p)
if(t==null)s=v.a3(d,p)
else s=!0
if(s)s=typeof t=="string"
else s=!1
if(s){s=A.bxW(t)
break B}s=null
break B}C:{r=v.h(d,o)
if(r==null)v=v.a3(d,o)
else v=!0
if(v)v=typeof r=="string"
else v=!1
if(v){v=r
break C}v=null
break C}w=J.cV(w,A.brW(),y.n)
B.F(w,w.$ti.i("ab.E"))
w=new A.a4s(s,v)
break A}w=B.V(A.kE("PromptFeedback",d))}return w},
bLu(d){var x,w,v,u,t="promptTokenCount",s="candidatesTokenCount",r="totalTokenCount"
if(!y.G.b(d))throw B.c(A.kE("UsageMetadata",d))
A:{x=J.P(d)
w=x.h(d,t)
if(w==null)x.a3(d,t)
break A}B:{v=x.h(d,s)
if(v==null)x.a3(d,s)
break B}C:{u=x.h(d,r)
if(u==null)x.a3(d,r)
break C}return new A.aP4()},
bLt(d){var x,w,v,u,t,s,r,q,p="category",o="probability"
A:{x=null
w=!1
v=null
u=!1
if(y.f.b(d)){t=J.P(d)
s=t.h(d,p)
if(s==null)r=t.a3(d,p)
else r=!0
if(r){w=s!=null
if(w){x=t.h(d,o)
if(x==null)t=t.a3(d,o)
else t=!0
if(t)u=x!=null
v=s}}}if(u){q=w?x:J.i(d,o)
if(q==null)q=B.wf(q)
A.bB8(v)
A.bB9(q)
u=new A.EF()
break A}u=B.V(A.kE("SafetyRating",d))}return u},
bLp(d){var x,w,v,u,t,s="citationSources",r="citations"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,s)
if(u==null)v=v.a3(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,s)
w=J.cV(y.W.a(w),A.brV(),y.M)
B.F(w,w.$ti.i("ab.E"))
w=new A.Zh()
break A}w=!1
if(x){v=J.P(d)
t=v.h(d,r)
if(t==null)v=v.a3(d,r)
else v=!0
if(v)w=y.j.b(t)}else t=null
if(w){w=x?t:J.i(d,r)
w=J.cV(y.W.a(w),A.brV(),y.M)
B.F(w,w.$ti.i("ab.E"))
w=new A.Zh()
break A}w=B.V(A.kE("CitationMetadata",d))}return w},
bLq(d){var x,w
if(!y.f.b(d))throw B.c(A.kE("CitationSource",d))
x=J.P(d)
w=B.cy(x.h(d,"uri"))
B.cc(x.h(d,"startIndex"))
B.cc(x.h(d,"endIndex"))
if(w!=null)B.fy(w,0,null)
B.cy(x.h(d,"license"))
return new A.BY()},
CY:function CY(d,e){this.a=d
this.b=e},
a4s:function a4s(d,e){this.a=d
this.b=e},
aP4:function aP4(){},
wT:function wT(d,e,f){this.a=d
this.d=e
this.e=f},
ann:function ann(){},
ano:function ano(){},
EF:function EF(){},
IW:function IW(d,e){this.a=d
this.b=e},
xV:function xV(d,e){this.a=d
this.b=e},
xW:function xW(d,e){this.a=d
this.b=e},
Zh:function Zh(){},
BY:function BY(){},
tZ:function tZ(d,e){this.a=d
this.b=e},
aw2:function aw2(d,e){this.a=d
this.b=e},
bOm(d){var x,w,v,u,t,s="parts"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,s)
if(u==null)v=v.a3(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.i(d,s)
y.W.a(w)
B:{v=J.P(d)
t=v.h(d,"role")
if(t==null)v=v.a3(d,"role")
else v=!0
if(v)v=typeof t=="string"
else v=!1
if(v){v=t
break B}v=null
break B}w=J.cV(w,A.bMF(),y.O)
w=B.F(w,w.$ti.i("ab.E"))
w=new A.tO(v,w)
break A}w=B.V(A.kE("Content",d))}return w},
bLr(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6="text",a7="functionCall",a8="name",a9="args",b0="functionResponse",b1="response",b2="inlineData",b3="mimeType",b4="executableCode",b5="language",b6="code",b7="codeExecutionResult",b8="output"
A:{x=y.f
w=x.b(b9)
v=!1
if(w){u=J.P(b9)
t=u.h(b9,a6)
if(t==null)u=u.a3(b9,a6)
else u=!0
if(u)v=typeof t=="string"}else t=a5
if(v){x=new A.nL(B.bB(w?t:J.i(b9,a6)))
break A}s=a5
r=!1
q=a5
v=!1
if(w){u=J.P(b9)
p=u.h(b9,a7)
if(p==null)u=u.a3(b9,a7)
else u=!0
if(u)if(x.b(p)){o=J.i(p,a8)
u=o
if(u==null)u=J.h0(p,a8)
else u=!0
if(u){r=typeof o=="string"
if(r){s=J.i(p,a9)
u=s
if(u==null)u=J.h0(p,a9)
else u=!0
if(u)v=y.G.b(s)
q=o}}}}else p=a5
if(v){if(r)x=s
else{x=w?p:J.i(b9,a7)
s=J.i(y.F.a(x),a9)
x=s}x=new A.a0H(q,y.G.a(x))
break A}v=!1
if(w){u=J.P(b9)
n=u.h(b9,b0)
if(n==null)u=u.a3(b9,b0)
else u=!0
if(u)if(x.b(n)){m=J.i(n,a8)
u=m
if(u==null)u=J.h0(n,a8)
else u=!0
if(u)if(typeof m=="string"){l=J.i(n,b1)
u=l
if(u==null)u=J.h0(n,b1)
else u=!0
if(u)v=y.G.b(l)}}}if(v)B.V(B.e8("FunctionResponse part not yet supported"))
v=!1
if(w){u=J.P(b9)
k=u.h(b9,b2)
if(k==null)u=u.a3(b9,b2)
else u=!0
if(u)if(x.b(k)){j=J.i(k,b3)
u=j
if(u==null)u=J.h0(k,b3)
else u=!0
if(u)if(typeof j=="string"){i=J.i(k,"data")
u=i
if(u==null)u=J.h0(k,"data")
else u=!0
if(u)v=typeof i=="string"}}}if(v)B.V(B.e8("inlineData content part not yet supported"))
h=a5
g=!1
f=a5
v=!1
if(w){u=J.P(b9)
e=u.h(b9,b4)
if(e==null)u=u.a3(b9,b4)
else u=!0
if(u)if(x.b(e)){d=J.i(e,b5)
u=d
if(u==null)u=J.h0(e,b5)
else u=!0
if(u){g=typeof d=="string"
if(g){h=J.i(e,b6)
u=h
if(u==null)u=J.h0(e,b6)
else u=!0
if(u)v=typeof h=="string"
f=d}}}}else e=a5
if(v){if(g)x=h
else{x=w?e:J.i(b9,b4)
h=J.i(y.F.a(x),b6)
x=h}B.bB(x)
x=new A.a01(A.bBQ(f),x)
break A}a0=a5
a1=!1
a2=a5
v=!1
if(w){u=J.P(b9)
a3=u.h(b9,b7)
if(a3==null)u=u.a3(b9,b7)
else u=!0
if(u)if(x.b(a3)){a4=J.i(a3,"outcome")
x=a4
if(x==null)x=J.h0(a3,"outcome")
else x=!0
if(x){a1=typeof a4=="string"
if(a1){a0=J.i(a3,b8)
x=a0
if(x==null)x=J.h0(a3,b8)
else x=!0
if(x)x=typeof a0=="string"
else x=v
a2=a4}else x=v}else x=v}else x=v
else x=v}else{x=v
a3=a5}if(x){if(a1)x=a0
else{x=w?a3:J.i(b9,b7)
a0=J.i(y.F.a(x),b8)
x=a0}B.bB(x)
x=new A.ZB(A.bCQ(a2),x)
break A}x=B.V(A.kE("Part",b9))}return x},
bBQ(d){var x
switch(d){case"LANGUAGE_UNSPECIFIED":x=C.a4k
break
case"PYTHON":x=C.a4l
break
default:x=B.V(A.kE("Language",d))}return x},
bCQ(d){var x
switch(d){case"OUTCOME_UNSPECIFIED":x=C.b9D
break
case"OUTCOME_OK":x=C.b9E
break
case"OUTCOME_FAILED":x=C.b9F
break
case"OUTCOME_DEADLINE_EXCEEDED":x=C.b9G
break
default:x=B.V(A.kE("Language",d))}return x},
tO:function tO(d,e){this.a=d
this.b=e},
aoq:function aoq(){},
nL:function nL(d){this.a=d},
a_5:function a_5(d,e){this.a=d
this.b=e},
a0H:function a0H(d,e){this.a=d
this.b=e},
a01:function a01(d,e){this.a=d
this.b=e},
ZB:function ZB(d,e){this.a=d
this.b=e},
a26:function a26(d,e){this.a=d
this.b=e},
DV:function DV(d,e){this.a=d
this.b=e},
bev(d){return new A.a0I(d)},
bOn(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=null,k="message"
A:{x=y.f
w=x.b(d)
v=l
u=l
t=!1
if(w){s=J.P(d)
r=s.h(d,k)
q=r==null
if(q){v=s.a3(d,k)
p=v}else p=!0
if(p)if(typeof r=="string"){o=s.h(d,"details")
if(o==null)s=s.a3(d,"details")
else s=!0
if(s)if(y.j.b(o)){s=J.P(o)
if(s.gp(o)>=1){n=s.h(o,0)
s=n
if(x.b(s)){y.F.a(n)
m=J.i(n,"reason")
x=m
if(x==null)x=J.h0(y.F.a(n),"reason")
else x=!0
if(x)x="API_KEY_INVALID"===m
else x=t}else x=t}else x=t}else x=t
else x=t
u=r}else x=t
else x=t}else{x=t
r=l
q=!1}if(x){x=new A.a1S(u)
break A}x=!1
if(w){if(r==null)if(q)t=v
else{v=J.h0(d,k)
t=v
q=!0}else t=!0
if(t)x="User location is not supported for the API use."===r}if(x){x=new A.a86()
break A}x=!1
if(w){if(r==null)t=q?v:J.h0(d,k)
else t=!0
if(t)x=typeof r=="string"}if(x){x=new A.a6i(B.bB(w?r:J.i(d,k)))
break A}x=B.V(A.kE("server error",d))}return x},
kE(d,e){return new A.a0J("Unhandled format for "+d+": "+B.h(e))},
a0I:function a0I(d){this.a=d},
a1S:function a1S(d){this.a=d},
a86:function a86(){},
a6i:function a6i(d){this.a=d},
a0J:function a0J(d){this.a=d},
bB1(d){var x,w
if(!D.q.n(d,"/"))return new B.Un(d,"models")
x=B.b(d.split("/"),y.s)
w=D.m.ga8(x)
return new B.Un(B.fW(x,1,null,y.N).bu(0,"/"),w)},
auz:function auz(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
auA:function auA(){},
aux:function aux(){},
auy:function auy(){},
bJb(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=null,n=e.length,m="",l=o
if(n!==0){w=0
for(;;){if(!(w<n)){x=0
break}if(e.charCodeAt(w)===64){m=D.q.ad(e,0,w)
x=w+1
break}++w}if(x<n&&e.charCodeAt(x)===91){for(v=x,u=-1;v<n;++v){t=e.charCodeAt(v)
if(t===37&&u<0){s=D.q.eH(e,"25",v+1)?v+2:v
u=v
v=s}else if(t===93)break}if(v===n)throw B.c(B.cR("Invalid IPv6 host entry.",e,x))
r=u<0?v:u
B.bpf(e,x+1,r);++v
if(v!==n&&e.charCodeAt(v)!==58)throw B.c(B.cR("Invalid end of authority",e,v))}else v=x
for(;v<n;++v)if(e.charCodeAt(v)===58){q=D.q.cs(e,v+1)
l=q.length!==0?B.eD(q,o):o
break}p=D.q.ad(e,x,v)}else p=o
return B.B2(o,p,o,B.b(f.split("/"),y.s),l,g,d,m)}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[7],A)
C=c[11]
A.a4P.prototype={
k(d){return"ReachabilityError: "+this.a}}
A.CY.prototype={
gb9(d){var x,w,v,u,t,s,r=this.a
A:{x=r.length
if(x<=0){w=this.b
B:{if(w instanceof A.a4s){v=w.a
u=w.b
t=v!=null?" due to "+v.k(0):""
s=u!=null?": "+u:""
B.V(A.bev("Response was blocked"+t+s))}break B}t=null
break A}if(x>=1){t=r[0].gb9(0)
break A}throw B.c(new A.a4P("None of the patterns in the switch expression the matched input value. See https://github.com/dart-lang/language/issues/3488 for details."))}return t}}
A.a4s.prototype={}
A.aP4.prototype={}
A.wT.prototype={
gb9(d){var x,w,v,u,t,s,r,q,p=this.d
if(C.zP===p||C.zO===p){x=this.e
if(x!=null){w=x.length!==0
v=x}else{v=null
w=!1}u=w?": "+B.h(v):""
throw B.c(A.bev("Candidate was blocked due to "+B.h(p)+u))}t=this.a.b
A:{s=t.length===1
if(s){r=t[0]
w=r instanceof A.nL}else{r=null
w=!1}if(w){w=s?r:t[0]
q=y.l.a(w).a
w=q
break A}w=D.m.ds(t,new A.ann())
if(w){w=y.T
w=B.nr(new B.de(t,w),new A.ano(),w.i("u.E"),y.N).bu(0,"")
break A}w=null
break A}return w}}
A.EF.prototype={}
A.IW.prototype={
G(){return"BlockReason."+this.b},
k(d){return this.b}}
A.xV.prototype={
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
A.xW.prototype={
G(){return"HarmProbability."+this.b}}
A.Zh.prototype={}
A.BY.prototype={}
A.tZ.prototype={
G(){return"FinishReason."+this.b},
k(d){return this.b}}
A.aw2.prototype={
RB(){var x=0,w=B.r(y.H),v,u=this,t
var $async$RB=B.n(function(d,e){if(d===1)return B.o(e,w)
for(;;)switch(x){case 0:t=y.N
t=B.x(t,t)
t.j(0,"x-goog-api-key",u.a)
t.j(0,"x-goog-api-client","genai-dart/0.4.7")
t.j(0,"Content-Type","application/json")
v=t
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$RB,w)},
Ez(d,e){return this.aYf(d,e)},
aYf(d,e){var x=0,w=B.r(y.G),v,u=this,t,s,r
var $async$Ez=B.n(function(f,g){if(f===1)return B.o(g,w)
for(;;)switch(x){case 0:x=3
return B.d(u.RB(),$async$Ez)
case 3:t=g
s=$.bwH()
x=4
return B.d(B.bst().$3$body$headers(d,s.gmi().bB(e),t),$async$Ez)
case 4:r=g
t=r.b
if(t>=500)throw B.c(A.bev("Server Error ["+t+"]: "+r.gKk(0)))
t=r.w
v=y.G.a(s.gno().bB(t))
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$Ez,w)}}
A.tO.prototype={
d_(){var x,w,v=B.x(y.N,y.X),u=this.a
if(u!=null)v.j(0,"role",u)
x=this.b
w=B.a3(x).i("a9<1,K>")
x=B.F(new B.a9(x,new A.aoq(),w),w.i("ab.E"))
v.j(0,"parts",x)
return v}}
A.nL.prototype={
d_(){var x=y.N
return B.a5(["text",this.a],x,x)},
$iiU:1,
gb9(d){return this.a}}
A.a_5.prototype={
d_(){var x=y.N
return B.a5(["inlineData",B.a5(["data",D.q_.gmi().bB(this.b),"mimeType",this.a],x,x)],x,y.H)},
$iiU:1}
A.a0H.prototype={
d_(){var x=y.N
return B.a5(["functionCall",B.a5(["name",this.a,"args",this.b],x,y.K)],x,y.R)},
$iiU:1}
A.a01.prototype={
d_(){var x=y.N
return B.a5(["executable_code",B.a5(["langage",this.a.d_(),"code",this.b],x,x)],x,y.H)},
$iiU:1}
A.ZB.prototype={
d_(){var x=y.N
return B.a5(["code_execution_result",B.a5(["outcome",this.a.d_(),"output",this.b],x,x)],x,y.H)},
$iiU:1}
A.a26.prototype={
G(){return"Language."+this.b},
d_(){switch(this.a){case 0:var x="LANGUAGE_UNSPECIFIED"
break
case 1:x="PYTHON"
break
default:x=null}return x}}
A.DV.prototype={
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
A.a0I.prototype={
k(d){return"GenerativeAIException: "+this.a},
$ibo:1}
A.a1S.prototype={
k(d){return this.a},
$ibo:1}
A.a86.prototype={$ibo:1}
A.a6i.prototype={
k(d){return this.a},
$ibo:1}
A.a0J.prototype={
k(d){return this.a+"\nThis indicates a problem with the Google Generative AI SDK. Try updating to the latest version (https://pub.dev/packages/google_generative_ai/versions), or file an issue at https://github.com/google-gemini/generative-ai-dart/issues."},
$ibo:1}
A.auz.prototype={
ayO(d,e,f,g,h){var x=B.x(y.N,y.X),w=this.a
x.j(0,"model",w.b+"/"+w.a)
w=B.a3(d).i("a9<1,a0<k,K?>>")
w=B.F(new B.a9(d,new A.auA(),w),w.i("ab.E"))
x.j(0,"contents",w)
return x}}
A.aux.prototype={
Lj(d,e){return this.aUu(d,e)},
aUu(d,e){var x=0,w=B.r(y.x),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$Lj=B.n(function(a0,a1){if(a0===1){t.push(a1)
x=u}for(;;)switch(x){case 0:h=A.bJb("https","generativelanguage.googleapis.com","v1beta",null)
g=new A.auz(A.bB1("gemini-3.5-flash"),C.b0w,null,null,new A.aw2("AQ.Ab8RN6KW_HpAX49W_JG-pINm9Kbs1m_LHmKjbXoufpOPoABYrg",null),h,null,null)
h=B.F(B.b([new A.nL('You are a specialized OCR and product extraction agent for a POS system. Your task is to read an image of a product list or invoice and extract all products and their quantities.\n\nFollow these rules strictly:\n1. Extract every visible product and its associated quantity.\n2. Preserve the product name exactly as written in the image.\n3. Handle Arabic, French, English, and mixed-language text.\n4. Distinguish clearly between the product name and the quantity.\n5. Return the data ONLY as a valid JSON array of objects.\n6. Do not include any markdown formatting (like ```json), no preamble, and no post-amble.\n7. If a quantity is not visible, use \'1\'.\n8. If the image is low quality, extract the most likely text.\n9. Never invent products or quantities that are not in the image.\n\nExpected JSON format:\n[\n  {\n    "name": "Coca Cola 33cl",\n    "quantity": "10"\n  },\n  {\n    "name": "Eau Min\xe9rale 1.5L",\n    "quantity": "5"\n  }\n]\n'),new A.a_5(e,new Uint8Array(B.aV(d)))],y.S),y.O)
s=B.b([new A.tO("user",h)],y.U)
u=4
h=g
m=h.ayO(s,null,null,null,null)
l=h.e
k=h.f
j=k.gzA()
h=h.a
x=7
return B.d(l.Ez(k.b17(0,B.blo(j,B.b([h.b,h.a+":generateContent"],y.s),B.a3(j).c)),m).bD(A.bM5(),y.I),$async$Lj)
case 7:r=a1
q=J.bdh(r)
if(q==null){h=B.b([],y.m)
v=h
x=1
break}p=q
if(J.kG(p,"```json"))p=J.XU(p,"```json")[1].split("```")[0]
else if(J.kG(p,"```"))p=J.XU(p,"```")[1].split("```")[0]
p=J.al7(p)
o=D.ba.vt(0,p,null)
h=J.cV(o,new A.auy(),y.H)
h=B.F(h,h.$ti.i("ab.E"))
v=h
x=1
break
u=2
x=6
break
case 4:u=3
f=t.pop()
n=B.W(f)
B.h(n)
throw f
x=6
break
case 3:x=2
break
case 6:case 1:return B.p(v,w)
case 2:return B.o(t.at(-1),w)}})
return B.q($async$Lj,w)}}
var z=a.updateTypes(["D(iU)","k(nL)","K(iU)","a0<k,K?>(tO)","CY(K)","wT(K?)","EF(K?)","BY(K?)","iU(K?)"])
A.ann.prototype={
$1(d){return d instanceof A.nL},
$S:z+0}
A.ano.prototype={
$1(d){return d.a},
$S:z+1}
A.aoq.prototype={
$1(d){return d.d_()},
$S:z+2}
A.auA.prototype={
$1(d){return d.d_()},
$S:z+3}
A.auy.prototype={
$1(d){var x,w,v=y.P.a(d),u=J.i(v,"name")
u=u==null?null:J.C(u)
if(u==null)u=""
x=J.i(v,"quantity")
x=x==null?null:J.C(x)
if(x==null)x="1"
w=y.N
return B.a5(["name",u,"quantity",x],w,w)},
$S:870};(function installTearOffs(){var x=a._static_1
x(A,"bM5","bOo",4)
x(A,"bM4","bLo",5)
x(A,"brW","bLt",6)
x(A,"brV","bLq",7)
x(A,"bMF","bLr",8)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.a4P,B.cF)
w(B.K,[A.CY,A.a4s,A.aP4,A.wT,A.EF,A.Zh,A.BY,A.aw2,A.tO,A.nL,A.a_5,A.a0H,A.a01,A.ZB,A.a0I,A.a1S,A.a86,A.a6i,A.a0J,A.auz,A.aux])
w(B.jW,[A.ann,A.ano,A.aoq,A.auA,A.auy])
w(B.rI,[A.IW,A.xV,A.xW,A.tZ,A.a26,A.DV])})()
B.B1(b.typeUniverse,JSON.parse('{"a4P":{"cF":[]},"nL":{"iU":[]},"a_5":{"iU":[]},"a0H":{"iU":[]},"a01":{"iU":[]},"ZB":{"iU":[]},"a0I":{"bo":[]},"a1S":{"bo":[]},"a86":{"bo":[]},"a6i":{"bo":[]},"a0J":{"bo":[]}}'))
var y=(function rtii(){var x=B.a6
return{t:x("wT"),M:x("BY"),I:x("CY"),u:x("y<wT>"),U:x("y<tO>"),m:x("y<a0<k,k>>"),S:x("y<iU>"),s:x("y<k>"),x:x("A<a0<k,k>>"),j:x("A<@>"),W:x("A<K?>"),R:x("a0<k,K>"),H:x("a0<k,k>"),P:x("a0<k,@>"),f:x("a0<@,@>"),G:x("a0<k,K?>"),F:x("a0<K?,K?>"),K:x("K"),O:x("iU"),n:x("EF"),N:x("k"),l:x("nL"),T:x("de<nL>"),X:x("K?")}})();(function constants(){var x=a.makeConstList
C.UQ=new A.IW(0,"unspecified")
C.UR=new A.IW(1,"safety")
C.US=new A.IW(2,"other")
C.a1z=new A.tZ(0,"unspecified")
C.a1A=new A.tZ(1,"stop")
C.a1B=new A.tZ(2,"maxTokens")
C.zO=new A.tZ(3,"safety")
C.zP=new A.tZ(4,"recitation")
C.a1C=new A.tZ(5,"other")
C.a1U=new A.xV(0,"unspecified")
C.a1V=new A.xV(1,"harassment")
C.a1W=new A.xV(2,"hateSpeech")
C.a1X=new A.xV(3,"sexuallyExplicit")
C.a1Y=new A.xV(4,"dangerousContent")
C.a1Z=new A.xW(0,"unspecified")
C.a2_=new A.xW(1,"negligible")
C.a20=new A.xW(2,"low")
C.a21=new A.xW(3,"medium")
C.a22=new A.xW(4,"high")
C.a4k=new A.a26(0,"unspecified")
C.a4l=new A.a26(1,"python")
C.b0w=x([],B.a6("y<bT1>"))
C.b9D=new A.DV(0,"unspecified")
C.b9E=new A.DV(1,"ok")
C.b9F=new A.DV(2,"failed")
C.b9G=new A.DV(3,"deadlineExceeded")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"bWU","bwH",()=>new B.SP(D.ba,D.av,B.a6("M3").i("SP<fs.S,fs.T,A<t>>")))
x($,"bRo","btD",()=>new A.aux())})()};
(a=>{a["F8zq8crEFKvHnLWv8xu+zTeBbVA="]=a.current})($__dart_deferred_initializers__);