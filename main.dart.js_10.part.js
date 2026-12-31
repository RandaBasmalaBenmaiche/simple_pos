((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={a5U:function a5U(d){this.a=d},
bBe(d){var x
switch(d){case"BLOCK_REASON_UNSPECIFIED":x=C.Vp
break
case"SAFETY":x=C.Vq
break
case"OTHER":x=C.Vr
break
default:x=B.V(A.kR("BlockReason",d))}return x},
bEu(d){var x
switch(d){case"HARM_CATEGORY_UNSPECIFIED":x=C.a2C
break
case"HARM_CATEGORY_HARASSMENT":x=C.a2D
break
case"HARM_CATEGORY_HATE_SPEECH":x=C.a2E
break
case"HARM_CATEGORY_SEXUALLY_EXPLICIT":x=C.a2F
break
case"HARM_CATEGORY_DANGEROUS_CONTENT":x=C.a2G
break
default:x=B.V(A.kR("HarmCategory",d))}return x},
bEv(d){var x
switch(d){case"UNSPECIFIED":x=C.a2H
break
case"NEGLIGIBLE":x=C.a2I
break
case"LOW":x=C.a2J
break
case"MEDIUM":x=C.a2K
break
case"HIGH":x=C.a2L
break
default:x=B.V(A.kR("HarmProbability",d))}return x},
bDW(d){var x
switch(d){case"UNSPECIFIED":x=C.a2i
break
case"STOP":x=C.a2j
break
case"MAX_TOKENS":x=C.a2k
break
case"SAFETY":x=C.Aa
break
case"RECITATION":x=C.Ab
break
case"OTHER":x=C.a2l
break
default:x=B.V(A.kR("FinishReason",d))}return x},
bRW(d){var x,w,v,u,t,s,r,q,p,o,n=null,m="error",l="candidates",k="promptFeedback",j="usageMetadata",i=y.f.b(d),h=!1
if(i){x=J.O(d)
w=x.h(d,m)
if(w==null)x=x.a6(d,m)
else x=!0
if(x)h=w!=null}else w=n
if(h){v=i?w:J.h(d,m)
throw B.c(A.bRV(v==null?B.wJ(v):v))}A:{h=!1
if(i){x=J.O(d)
u=x.h(d,l)
if(u==null)x=x.a6(d,l)
else x=!0
if(x)h=y.j.b(u)}else u=n
if(h){h=i?u:J.h(d,l)
h=J.cZ(y.W.a(h),A.bPx(),y.t)
h=B.F(h,h.$ti.i("ab.E"))
break A}h=B.b([],y.u)
break A}B:{x=!1
if(i){t=J.O(d)
s=t.h(d,k)
if(s==null)t=t.a6(d,k)
else t=!0
if(t)x=s!=null}else s=n
if(x){r=i?s:J.h(d,k)
x=A.bOU(r==null?B.wJ(r):r)
break B}x=n
break B}C:{t=!1
if(i){q=J.O(d)
p=q.h(d,j)
if(p==null)q=q.a6(d,j)
else q=!0
if(q)t=p!=null}else p=n
if(t){o=i?p:J.h(d,j)
A.bOW(o==null?B.wJ(o):o)
break C}break C}return new A.DA(h,x)},
bOQ(d){var x,w,v,u,t,s,r,q="safetyRatings",p="citationMetadata",o="finishReason",n="finishMessage"
if(!y.f.b(d))throw B.c(A.kR("Candidate",d))
x=J.d9(d)
if(x.a6(d,"content")){w=x.h(d,"content")
w=A.bRU(w==null?B.wJ(w):w)}else w=new A.ud(null,B.b([],y.S))
A:{v=x.h(d,q)
if(v==null)u=x.a6(d,q)
else u=!0
if(u)u=y.W.b(v)
else u=!1
if(u){u=J.cZ(v,A.buZ(),y.n)
B.F(u,u.$ti.i("ab.E"))
break A}break A}B:{t=x.h(d,p)
if(t==null)u=x.a6(d,p)
else u=!0
if(u)u=t!=null
else u=!1
if(u){A.bOR(t)
break B}break B}C:{s=x.h(d,o)
if(s==null)u=x.a6(d,o)
else u=!0
if(u)u=s!=null
else u=!1
if(u){u=A.bDW(s)
break C}u=null
break C}D:{r=x.h(d,n)
if(r==null)x=x.a6(d,n)
else x=!0
if(x)x=typeof r=="string"
else x=!1
if(x){x=r
break D}x=null
break D}return new A.xl(w,u,x)},
bOU(d){var x,w,v,u,t,s,r,q="safetyRatings",p="blockReason",o="blockReasonMessage"
A:{x=y.f.b(d)
w=!1
if(x){v=J.O(d)
u=v.h(d,q)
if(u==null)v=v.a6(d,q)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,q)
y.W.a(w)
B:{v=J.O(d)
t=v.h(d,p)
if(t==null)s=v.a6(d,p)
else s=!0
if(s)s=typeof t=="string"
else s=!1
if(s){s=A.bBe(t)
break B}s=null
break B}C:{r=v.h(d,o)
if(r==null)v=v.a6(d,o)
else v=!0
if(v)v=typeof r=="string"
else v=!1
if(v){v=r
break C}v=null
break C}w=J.cZ(w,A.buZ(),y.n)
B.F(w,w.$ti.i("ab.E"))
w=new A.a5v(s,v)
break A}w=B.V(A.kR("PromptFeedback",d))}return w},
bOW(d){var x,w,v,u,t="promptTokenCount",s="candidatesTokenCount",r="totalTokenCount"
if(!y.G.b(d))throw B.c(A.kR("UsageMetadata",d))
A:{x=J.O(d)
w=x.h(d,t)
if(w==null)x.a6(d,t)
break A}B:{v=x.h(d,s)
if(v==null)x.a6(d,s)
break B}C:{u=x.h(d,r)
if(u==null)x.a6(d,r)
break C}return new A.aR7()},
bOV(d){var x,w,v,u,t,s,r,q,p="category",o="probability"
A:{x=null
w=!1
v=null
u=!1
if(y.f.b(d)){t=J.O(d)
s=t.h(d,p)
if(s==null)r=t.a6(d,p)
else r=!0
if(r){w=s!=null
if(w){x=t.h(d,o)
if(x==null)t=t.a6(d,o)
else t=!0
if(t)u=x!=null
v=s}}}if(u){q=w?x:J.h(d,o)
if(q==null)q=B.wJ(q)
A.bEu(v)
A.bEv(q)
u=new A.Fi()
break A}u=B.V(A.kR("SafetyRating",d))}return u},
bOR(d){var x,w,v,u,t,s="citationSources",r="citations"
A:{x=y.f.b(d)
w=!1
if(x){v=J.O(d)
u=v.h(d,s)
if(u==null)v=v.a6(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
w=J.cZ(y.W.a(w),A.buY(),y.M)
B.F(w,w.$ti.i("ab.E"))
w=new A.a_k()
break A}w=!1
if(x){v=J.O(d)
t=v.h(d,r)
if(t==null)v=v.a6(d,r)
else v=!0
if(v)w=y.j.b(t)}else t=null
if(w){w=x?t:J.h(d,r)
w=J.cZ(y.W.a(w),A.buY(),y.M)
B.F(w,w.$ti.i("ab.E"))
w=new A.a_k()
break A}w=B.V(A.kR("CitationMetadata",d))}return w},
bOS(d){var x,w
if(!y.f.b(d))throw B.c(A.kR("CitationSource",d))
x=J.O(d)
w=B.cn(x.h(d,"uri"))
B.ca(x.h(d,"startIndex"))
B.ca(x.h(d,"endIndex"))
if(w!=null)B.fG(w,0,null)
B.cn(x.h(d,"license"))
return new A.CA()},
DA:function DA(d,e){this.a=d
this.b=e},
a5v:function a5v(d,e){this.a=d
this.b=e},
aR7:function aR7(){},
xl:function xl(d,e,f){this.a=d
this.d=e
this.e=f},
aoH:function aoH(){},
aoI:function aoI(){},
Fi:function Fi(){},
JM:function JM(d,e){this.a=d
this.b=e},
yt:function yt(d,e){this.a=d
this.b=e},
yu:function yu(d,e){this.a=d
this.b=e},
a_k:function a_k(){},
CA:function CA(){},
up:function up(d,e){this.a=d
this.b=e},
axw:function axw(d,e){this.a=d
this.b=e},
bRU(d){var x,w,v,u,t,s="parts"
A:{x=y.f.b(d)
w=!1
if(x){v=J.O(d)
u=v.h(d,s)
if(u==null)v=v.a6(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
y.W.a(w)
B:{v=J.O(d)
t=v.h(d,"role")
if(t==null)v=v.a6(d,"role")
else v=!0
if(v)v=typeof t=="string"
else v=!1
if(v){v=t
break B}v=null
break B}w=J.cZ(w,A.bQ9(),y.O)
w=B.F(w,w.$ti.i("ab.E"))
w=new A.ud(v,w)
break A}w=B.V(A.kR("Content",d))}return w},
bOT(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6="text",a7="functionCall",a8="name",a9="args",b0="functionResponse",b1="response",b2="inlineData",b3="mimeType",b4="executableCode",b5="language",b6="code",b7="codeExecutionResult",b8="output"
A:{x=y.f
w=x.b(b9)
v=!1
if(w){u=J.O(b9)
t=u.h(b9,a6)
if(t==null)u=u.a6(b9,a6)
else u=!0
if(u)v=typeof t=="string"}else t=a5
if(v){x=new A.nW(B.bE(w?t:J.h(b9,a6)))
break A}s=a5
r=!1
q=a5
v=!1
if(w){u=J.O(b9)
p=u.h(b9,a7)
if(p==null)u=u.a6(b9,a7)
else u=!0
if(u)if(x.b(p)){o=J.h(p,a8)
u=o
if(u==null)u=J.h8(p,a8)
else u=!0
if(u){r=typeof o=="string"
if(r){s=J.h(p,a9)
u=s
if(u==null)u=J.h8(p,a9)
else u=!0
if(u)v=y.G.b(s)
q=o}}}}else p=a5
if(v){if(r)x=s
else{x=w?p:J.h(b9,a7)
s=J.h(y.F.a(x),a9)
x=s}x=new A.a1O(q,y.G.a(x))
break A}v=!1
if(w){u=J.O(b9)
n=u.h(b9,b0)
if(n==null)u=u.a6(b9,b0)
else u=!0
if(u)if(x.b(n)){m=J.h(n,a8)
u=m
if(u==null)u=J.h8(n,a8)
else u=!0
if(u)if(typeof m=="string"){l=J.h(n,b1)
u=l
if(u==null)u=J.h8(n,b1)
else u=!0
if(u)v=y.G.b(l)}}}if(v)B.V(B.eh("FunctionResponse part not yet supported"))
v=!1
if(w){u=J.O(b9)
k=u.h(b9,b2)
if(k==null)u=u.a6(b9,b2)
else u=!0
if(u)if(x.b(k)){j=J.h(k,b3)
u=j
if(u==null)u=J.h8(k,b3)
else u=!0
if(u)if(typeof j=="string"){i=J.h(k,"data")
u=i
if(u==null)u=J.h8(k,"data")
else u=!0
if(u)v=typeof i=="string"}}}if(v)B.V(B.eh("inlineData content part not yet supported"))
h=a5
g=!1
f=a5
v=!1
if(w){u=J.O(b9)
e=u.h(b9,b4)
if(e==null)u=u.a6(b9,b4)
else u=!0
if(u)if(x.b(e)){d=J.h(e,b5)
u=d
if(u==null)u=J.h8(e,b5)
else u=!0
if(u){g=typeof d=="string"
if(g){h=J.h(e,b6)
u=h
if(u==null)u=J.h8(e,b6)
else u=!0
if(u)v=typeof h=="string"
f=d}}}}else e=a5
if(v){if(g)x=h
else{x=w?e:J.h(b9,b4)
h=J.h(y.F.a(x),b6)
x=h}B.bE(x)
x=new A.a16(A.bFa(f),x)
break A}a0=a5
a1=!1
a2=a5
v=!1
if(w){u=J.O(b9)
a3=u.h(b9,b7)
if(a3==null)u=u.a6(b9,b7)
else u=!0
if(u)if(x.b(a3)){a4=J.h(a3,"outcome")
x=a4
if(x==null)x=J.h8(a3,"outcome")
else x=!0
if(x){a1=typeof a4=="string"
if(a1){a0=J.h(a3,b8)
x=a0
if(x==null)x=J.h8(a3,b8)
else x=!0
if(x)x=typeof a0=="string"
else x=v
a2=a4}else x=v}else x=v}else x=v
else x=v}else{x=v
a3=a5}if(x){if(a1)x=a0
else{x=w?a3:J.h(b9,b7)
a0=J.h(y.F.a(x),b8)
x=a0}B.bE(x)
x=new A.a_F(A.bGb(a2),x)
break A}x=B.V(A.kR("Part",b9))}return x},
bFa(d){var x
switch(d){case"LANGUAGE_UNSPECIFIED":x=C.a5n
break
case"PYTHON":x=C.a5o
break
default:x=B.V(A.kR("Language",d))}return x},
bGb(d){var x
switch(d){case"OUTCOME_UNSPECIFIED":x=C.baJ
break
case"OUTCOME_OK":x=C.baK
break
case"OUTCOME_FAILED":x=C.baL
break
case"OUTCOME_DEADLINE_EXCEEDED":x=C.baM
break
default:x=B.V(A.kR("Language",d))}return x},
ud:function ud(d,e){this.a=d
this.b=e},
apI:function apI(){},
nW:function nW(d){this.a=d},
a08:function a08(d,e){this.a=d
this.b=e},
a1O:function a1O(d,e){this.a=d
this.b=e},
a16:function a16(d,e){this.a=d
this.b=e},
a_F:function a_F(d,e){this.a=d
this.b=e},
a3b:function a3b(d,e){this.a=d
this.b=e},
Ew:function Ew(d,e){this.a=d
this.b=e},
bhq(d){return new A.a1P(d)},
bRV(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=null,k="message"
A:{x=y.f
w=x.b(d)
v=l
u=l
t=!1
if(w){s=J.O(d)
r=s.h(d,k)
q=r==null
if(q){v=s.a6(d,k)
p=v}else p=!0
if(p)if(typeof r=="string"){o=s.h(d,"details")
if(o==null)s=s.a6(d,"details")
else s=!0
if(s)if(y.j.b(o)){s=J.O(o)
if(s.gp(o)>=1){n=s.h(o,0)
s=n
if(x.b(s)){y.F.a(n)
m=J.h(n,"reason")
x=m
if(x==null)x=J.h8(y.F.a(n),"reason")
else x=!0
if(x)x="API_KEY_INVALID"===m
else x=t}else x=t}else x=t}else x=t
else x=t
u=r}else x=t
else x=t}else{x=t
r=l
q=!1}if(x){x=new A.a2X(u)
break A}x=!1
if(w){if(r==null)if(q)t=v
else{v=J.h8(d,k)
t=v
q=!0}else t=!0
if(t)x="User location is not supported for the API use."===r}if(x){x=new A.a9c()
break A}x=!1
if(w){if(r==null)t=q?v:J.h8(d,k)
else t=!0
if(t)x=typeof r=="string"}if(x){x=new A.a7o(B.bE(w?r:J.h(d,k)))
break A}x=B.V(A.kR("server error",d))}return x},
kR(d,e){return new A.a1Q("Unhandled format for "+d+": "+B.j(e))},
a1P:function a1P(d){this.a=d},
a2X:function a2X(d){this.a=d},
a9c:function a9c(){},
a7o:function a7o(d){this.a=d},
a1Q:function a1Q(d){this.a=d},
bEn(d){var x,w
if(!D.q.n(d,"/"))return new B.Vl(d,"models")
x=B.b(d.split("/"),y.s)
w=D.m.ga8(x)
return new B.Vl(B.eY(x,1,null,y.N).bt(0,"/"),w)},
aw2:function aw2(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
aw3:function aw3(){},
aw0:function aw0(){},
aw1:function aw1(){},
bMA(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=null,n=e.length,m="",l=o
if(n!==0){w=0
for(;;){if(!(w<n)){x=0
break}if(e.charCodeAt(w)===64){m=D.q.af(e,0,w)
x=w+1
break}++w}if(x<n&&e.charCodeAt(x)===91){for(v=x,u=-1;v<n;++v){t=e.charCodeAt(v)
if(t===37&&u<0){s=D.q.eI(e,"25",v+1)?v+2:v
u=v
v=s}else if(t===93)break}if(v===n)throw B.c(B.cV("Invalid IPv6 host entry.",e,x))
r=u<0?v:u
B.bsf(e,x+1,r);++v
if(v!==n&&e.charCodeAt(v)!==58)throw B.c(B.cV("Invalid end of authority",e,v))}else v=x
for(;v<n;++v)if(e.charCodeAt(v)===58){q=D.q.cr(e,v+1)
l=q.length!==0?B.ey(q,o):o
break}p=D.q.af(e,x,v)}else p=o
return B.BE(o,p,o,B.b(f.split("/"),y.s),l,g,d,m)}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[9],A)
C=c[15]
A.a5U.prototype={
k(d){return"ReachabilityError: "+this.a}}
A.DA.prototype={
gbd(d){var x,w,v,u,t,s,r=this.a
A:{x=r.length
if(x<=0){w=this.b
B:{if(w instanceof A.a5v){v=w.a
u=w.b
t=v!=null?" due to "+v.k(0):""
s=u!=null?": "+u:""
B.V(A.bhq("Response was blocked"+t+s))}break B}t=null
break A}if(x>=1){t=r[0].gbd(0)
break A}throw B.c(new A.a5U("None of the patterns in the switch expression the matched input value. See https://github.com/dart-lang/language/issues/3488 for details."))}return t}}
A.a5v.prototype={}
A.aR7.prototype={}
A.xl.prototype={
gbd(d){var x,w,v,u,t,s,r,q,p=this.d
if(C.Ab===p||C.Aa===p){x=this.e
if(x!=null){w=x.length!==0
v=x}else{v=null
w=!1}u=w?": "+B.j(v):""
throw B.c(A.bhq("Candidate was blocked due to "+B.j(p)+u))}t=this.a.b
A:{s=t.length===1
if(s){r=t[0]
w=r instanceof A.nW}else{r=null
w=!1}if(w){w=s?r:t[0]
q=y.l.a(w).a
w=q
break A}w=D.m.dk(t,new A.aoH())
if(w){w=y.T
w=B.nB(new B.dh(t,w),new A.aoI(),w.i("u.E"),y.N).bt(0,"")
break A}w=null
break A}return w}}
A.Fi.prototype={}
A.JM.prototype={
G(){return"BlockReason."+this.b},
k(d){return this.b}}
A.yt.prototype={
G(){return"HarmCategory."+this.b},
cb(){switch(this.a){case 0:var x="HARM_CATEGORY_UNSPECIFIED"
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
A.yu.prototype={
G(){return"HarmProbability."+this.b}}
A.a_k.prototype={}
A.CA.prototype={}
A.up.prototype={
G(){return"FinishReason."+this.b},
k(d){return this.b}}
A.axw.prototype={
Sa(){var x=0,w=B.r(y.H),v,u=this,t
var $async$Sa=B.n(function(d,e){if(d===1)return B.o(e,w)
for(;;)switch(x){case 0:t=y.N
t=B.w(t,t)
t.j(0,"x-goog-api-key",u.a)
t.j(0,"x-goog-api-client","genai-dart/0.4.7")
t.j(0,"Content-Type","application/json")
v=t
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$Sa,w)},
F3(d,e){return this.aZM(d,e)},
aZM(d,e){var x=0,w=B.r(y.G),v,u=this,t,s,r
var $async$F3=B.n(function(f,g){if(f===1)return B.o(g,w)
for(;;)switch(x){case 0:x=3
return B.d(u.Sa(),$async$F3)
case 3:t=g
s=$.bzY()
x=4
return B.d(B.bvx().$3$body$headers(d,s.glC().bE(e),t),$async$F3)
case 4:r=g
t=r.b
if(t>=500)throw B.c(A.bhq("Server Error ["+t+"]: "+r.gKZ(0)))
t=r.w
v=y.G.a(s.gnx().bE(t))
x=1
break
case 1:return B.p(v,w)}})
return B.q($async$F3,w)}}
A.ud.prototype={
cb(){var x,w,v=B.w(y.N,y.X),u=this.a
if(u!=null)v.j(0,"role",u)
x=this.b
w=B.a0(x).i("aa<1,M>")
x=B.F(new B.aa(x,new A.apI(),w),w.i("ab.E"))
v.j(0,"parts",x)
return v}}
A.nW.prototype={
cb(){var x=y.N
return B.a_(["text",this.a],x,x)},
$ij3:1,
gbd(d){return this.a}}
A.a08.prototype={
cb(){var x=y.N
return B.a_(["inlineData",B.a_(["data",D.lw.glC().bE(this.b),"mimeType",this.a],x,x)],x,y.H)},
$ij3:1}
A.a1O.prototype={
cb(){var x=y.N
return B.a_(["functionCall",B.a_(["name",this.a,"args",this.b],x,y.K)],x,y.R)},
$ij3:1}
A.a16.prototype={
cb(){var x=y.N
return B.a_(["executable_code",B.a_(["langage",this.a.cb(),"code",this.b],x,x)],x,y.H)},
$ij3:1}
A.a_F.prototype={
cb(){var x=y.N
return B.a_(["code_execution_result",B.a_(["outcome",this.a.cb(),"output",this.b],x,x)],x,y.H)},
$ij3:1}
A.a3b.prototype={
G(){return"Language."+this.b},
cb(){switch(this.a){case 0:var x="LANGUAGE_UNSPECIFIED"
break
case 1:x="PYTHON"
break
default:x=null}return x}}
A.Ew.prototype={
G(){return"Outcome."+this.b},
cb(){switch(this.a){case 0:var x="OUTCOME_UNSPECIFIED"
break
case 1:x="OUTCOME_OK"
break
case 2:x="OUTCOME_FAILED"
break
case 3:x="OUTCOME_DEADLINE_EXCEEDED"
break
default:x=null}return x}}
A.a1P.prototype={
k(d){return"GenerativeAIException: "+this.a},
$ibq:1}
A.a2X.prototype={
k(d){return this.a},
$ibq:1}
A.a9c.prototype={$ibq:1}
A.a7o.prototype={
k(d){return this.a},
$ibq:1}
A.a1Q.prototype={
k(d){return this.a+"\nThis indicates a problem with the Google Generative AI SDK. Try updating to the latest version (https://pub.dev/packages/google_generative_ai/versions), or file an issue at https://github.com/google-gemini/generative-ai-dart/issues."},
$ibq:1}
A.aw2.prototype={
aA7(d,e,f,g,h){var x=B.w(y.N,y.X),w=this.a
x.j(0,"model",w.b+"/"+w.a)
w=B.a0(d).i("aa<1,a4<i,M?>>")
w=B.F(new B.aa(d,new A.aw3(),w),w.i("ab.E"))
x.j(0,"contents",w)
return x}}
A.aw0.prototype={
LV(d,e){return this.aW4(d,e)},
aW4(d,e){var x=0,w=B.r(y.x),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$LV=B.n(function(a0,a1){if(a0===1){t.push(a1)
x=u}for(;;)switch(x){case 0:h=A.bMA("https","generativelanguage.googleapis.com","v1beta",null)
g=new A.aw2(A.bEn("gemini-3.5-flash"),C.b1z,null,null,new A.axw("AQ.Ab8RN6KW_HpAX49W_JG-pINm9Kbs1m_LHmKjbXoufpOPoABYrg",null),h,null,null)
h=B.F(B.b([new A.nW('You are a specialized OCR and product extraction agent for a POS system. Your task is to read an image of a product list or invoice and extract all products and their quantities.\n\nFollow these rules strictly:\n1. Extract every visible product and its associated quantity.\n2. Preserve the product name exactly as written in the image.\n3. Handle Arabic, French, English, and mixed-language text.\n4. Distinguish clearly between the product name and the quantity.\n5. Return the data ONLY as a valid JSON array of objects.\n6. Do not include any markdown formatting (like ```json), no preamble, and no post-amble.\n7. If a quantity is not visible, use \'1\'.\n8. If the image is low quality, extract the most likely text.\n9. Never invent products or quantities that are not in the image.\n\nExpected JSON format:\n[\n  {\n    "name": "Coca Cola 33cl",\n    "quantity": "10"\n  },\n  {\n    "name": "Eau Min\xe9rale 1.5L",\n    "quantity": "5"\n  }\n]\n'),new A.a08(e,new Uint8Array(B.aV(d)))],y.S),y.O)
s=B.b([new A.ud("user",h)],y.U)
u=4
h=g
m=h.aA7(s,null,null,null,null)
l=h.e
k=h.f
j=k.gzX()
h=h.a
x=7
return B.d(l.F3(k.b2F(0,B.bon(j,B.b([h.b,h.a+":generateContent"],y.s),B.a0(j).c)),m).bG(A.bPy(),y.I),$async$LV)
case 7:r=a1
q=J.bgd(r)
if(q==null){h=B.b([],y.m)
v=h
x=1
break}p=q
if(J.kT(p,"```json"))p=J.YZ(p,"```json")[1].split("```")[0]
else if(J.kT(p,"```"))p=J.YZ(p,"```")[1].split("```")[0]
p=J.amo(p)
o=D.bb.vL(0,p,null)
h=J.cZ(o,new A.aw1(),y.H)
h=B.F(h,h.$ti.i("ab.E"))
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
case 6:case 1:return B.p(v,w)
case 2:return B.o(t.at(-1),w)}})
return B.q($async$LV,w)}}
var z=a.updateTypes(["D(j3)","i(nW)","M(j3)","a4<i,M?>(ud)","DA(M)","xl(M?)","Fi(M?)","CA(M?)","j3(M?)"])
A.aoH.prototype={
$1(d){return d instanceof A.nW},
$S:z+0}
A.aoI.prototype={
$1(d){return d.a},
$S:z+1}
A.apI.prototype={
$1(d){return d.cb()},
$S:z+2}
A.aw3.prototype={
$1(d){return d.cb()},
$S:z+3}
A.aw1.prototype={
$1(d){var x,w,v=y.P.a(d),u=J.h(v,"name")
u=u==null?null:J.B(u)
if(u==null)u=""
x=J.h(v,"quantity")
x=x==null?null:J.B(x)
if(x==null)x="1"
w=y.N
return B.a_(["name",u,"quantity",x],w,w)},
$S:891};(function installTearOffs(){var x=a._static_1
x(A,"bPy","bRW",4)
x(A,"bPx","bOQ",5)
x(A,"buZ","bOV",6)
x(A,"buY","bOS",7)
x(A,"bQ9","bOT",8)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.a5U,B.cI)
w(B.M,[A.DA,A.a5v,A.aR7,A.xl,A.Fi,A.a_k,A.CA,A.axw,A.ud,A.nW,A.a08,A.a1O,A.a16,A.a_F,A.a1P,A.a2X,A.a9c,A.a7o,A.a1Q,A.aw2,A.aw0])
w(B.iW,[A.aoH,A.aoI,A.apI,A.aw3,A.aw1])
w(B.pT,[A.JM,A.yt,A.yu,A.up,A.a3b,A.Ew])})()
B.q3(b.typeUniverse,JSON.parse('{"a5U":{"cI":[]},"nW":{"j3":[]},"a08":{"j3":[]},"a1O":{"j3":[]},"a16":{"j3":[]},"a_F":{"j3":[]},"a1P":{"bq":[]},"a2X":{"bq":[]},"a9c":{"bq":[]},"a7o":{"bq":[]},"a1Q":{"bq":[]}}'))
var y=(function rtii(){var x=B.a3
return{t:x("xl"),M:x("CA"),I:x("DA"),u:x("y<xl>"),U:x("y<ud>"),m:x("y<a4<i,i>>"),S:x("y<j3>"),s:x("y<i>"),x:x("A<a4<i,i>>"),j:x("A<@>"),W:x("A<M?>"),R:x("a4<i,M>"),H:x("a4<i,i>"),P:x("a4<i,@>"),f:x("a4<@,@>"),G:x("a4<i,M?>"),F:x("a4<M?,M?>"),K:x("M"),O:x("j3"),n:x("Fi"),N:x("i"),l:x("nW"),T:x("dh<nW>"),X:x("M?")}})();(function constants(){var x=a.makeConstList
C.Vp=new A.JM(0,"unspecified")
C.Vq=new A.JM(1,"safety")
C.Vr=new A.JM(2,"other")
C.a2i=new A.up(0,"unspecified")
C.a2j=new A.up(1,"stop")
C.a2k=new A.up(2,"maxTokens")
C.Aa=new A.up(3,"safety")
C.Ab=new A.up(4,"recitation")
C.a2l=new A.up(5,"other")
C.a2C=new A.yt(0,"unspecified")
C.a2D=new A.yt(1,"harassment")
C.a2E=new A.yt(2,"hateSpeech")
C.a2F=new A.yt(3,"sexuallyExplicit")
C.a2G=new A.yt(4,"dangerousContent")
C.a2H=new A.yu(0,"unspecified")
C.a2I=new A.yu(1,"negligible")
C.a2J=new A.yu(2,"low")
C.a2K=new A.yu(3,"medium")
C.a2L=new A.yu(4,"high")
C.a5n=new A.a3b(0,"unspecified")
C.a5o=new A.a3b(1,"python")
C.b1z=x([],B.a3("y<bWC>"))
C.baJ=new A.Ew(0,"unspecified")
C.baK=new A.Ew(1,"ok")
C.baL=new A.Ew(2,"failed")
C.baM=new A.Ew(3,"deadlineExceeded")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"c_z","bzY",()=>new B.TN(D.bb,D.ax,B.a3("MX").i("TN<fB.S,fB.T,A<t>>")))
x($,"bUY","bwQ",()=>new A.aw0())})()};
(a=>{a["19KOVKr1Um5Jh3Y/hYYPAfxLX/4="]=a.current})($__dart_deferred_initializers__);