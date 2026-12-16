((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,D,A={a3R:function a3R(d){this.a=d},
buO(d){var x
switch(d){case"BLOCK_REASON_UNSPECIFIED":x=C.TJ
break
case"SAFETY":x=C.TK
break
case"OTHER":x=C.TL
break
default:x=B.V(A.ky("BlockReason",d))}return x},
bxW(d){var x
switch(d){case"HARM_CATEGORY_UNSPECIFIED":x=C.a0D
break
case"HARM_CATEGORY_HARASSMENT":x=C.a0E
break
case"HARM_CATEGORY_HATE_SPEECH":x=C.a0F
break
case"HARM_CATEGORY_SEXUALLY_EXPLICIT":x=C.a0G
break
case"HARM_CATEGORY_DANGEROUS_CONTENT":x=C.a0H
break
default:x=B.V(A.ky("HarmCategory",d))}return x},
bxX(d){var x
switch(d){case"UNSPECIFIED":x=C.a0I
break
case"NEGLIGIBLE":x=C.a0J
break
case"LOW":x=C.a0K
break
case"MEDIUM":x=C.a0L
break
case"HIGH":x=C.a0M
break
default:x=B.V(A.ky("HarmProbability",d))}return x},
bxn(d){var x
switch(d){case"UNSPECIFIED":x=C.a0i
break
case"STOP":x=C.a0j
break
case"MAX_TOKENS":x=C.a0k
break
case"SAFETY":x=C.za
break
case"RECITATION":x=C.zb
break
case"OTHER":x=C.a0l
break
default:x=B.V(A.ky("FinishReason",d))}return x},
bKO(d){var x,w,v,u,t,s,r,q,p,o,n=null,m="error",l="candidates",k="promptFeedback",j="usageMetadata",i=y.f.b(d),h=!1
if(i){x=J.P(d)
w=x.h(d,m)
if(w==null)x=x.a6(d,m)
else x=!0
if(x)h=w!=null}else w=n
if(h){v=i?w:J.h(d,m)
throw B.c(A.bKN(v==null?B.vU(v):v))}A:{h=!1
if(i){x=J.P(d)
u=x.h(d,l)
if(u==null)x=x.a6(d,l)
else x=!0
if(x)h=y.j.b(u)}else u=n
if(h){h=i?u:J.h(d,l)
h=J.d0(y.W.a(h),A.bIx(),y.t)
h=B.M(h,h.$ti.i("aj.E"))
break A}h=B.b([],y.u)
break A}B:{x=!1
if(i){t=J.P(d)
s=t.h(d,k)
if(s==null)t=t.a6(d,k)
else t=!0
if(t)x=s!=null}else s=n
if(x){r=i?s:J.h(d,k)
x=A.bHV(r==null?B.vU(r):r)
break B}x=n
break B}C:{t=!1
if(i){q=J.P(d)
p=q.h(d,j)
if(p==null)q=q.a6(d,j)
else q=!0
if(q)t=p!=null}else p=n
if(t){o=i?p:J.h(d,j)
A.bHX(o==null?B.vU(o):o)
break C}break C}return new A.Ct(h,x)},
bHR(d){var x,w,v,u,t,s,r,q="safetyRatings",p="citationMetadata",o="finishReason",n="finishMessage"
if(!y.f.b(d))throw B.c(A.ky("Candidate",d))
x=J.dd(d)
if(x.a6(d,"content")){w=x.h(d,"content")
w=A.bKM(w==null?B.vU(w):w)}else w=new A.tt(null,B.b([],y.S))
A:{v=x.h(d,q)
if(v==null)u=x.a6(d,q)
else u=!0
if(u)u=y.W.b(v)
else u=!1
if(u){u=J.d0(v,A.boW(),y.n)
B.M(u,u.$ti.i("aj.E"))
break A}break A}B:{t=x.h(d,p)
if(t==null)u=x.a6(d,p)
else u=!0
if(u)u=t!=null
else u=!1
if(u){A.bHS(t)
break B}break B}C:{s=x.h(d,o)
if(s==null)u=x.a6(d,o)
else u=!0
if(u)u=s!=null
else u=!1
if(u){u=A.bxn(s)
break C}u=null
break C}D:{r=x.h(d,n)
if(r==null)x=x.a6(d,n)
else x=!0
if(x)x=typeof r=="string"
else x=!1
if(x){x=r
break D}x=null
break D}return new A.ww(w,u,x)},
bHV(d){var x,w,v,u,t,s,r,q="safetyRatings",p="blockReason",o="blockReasonMessage"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,q)
if(u==null)v=v.a6(d,q)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,q)
y.W.a(w)
B:{v=J.P(d)
t=v.h(d,p)
if(t==null)s=v.a6(d,p)
else s=!0
if(s)s=typeof t=="string"
else s=!1
if(s){s=A.buO(t)
break B}s=null
break B}C:{r=v.h(d,o)
if(r==null)v=v.a6(d,o)
else v=!0
if(v)v=typeof r=="string"
else v=!1
if(v){v=r
break C}v=null
break C}w=J.d0(w,A.boW(),y.n)
B.M(w,w.$ti.i("aj.E"))
w=new A.a3v(s,v)
break A}w=B.V(A.ky("PromptFeedback",d))}return w},
bHX(d){var x,w,v,u,t="promptTokenCount",s="candidatesTokenCount",r="totalTokenCount"
if(!y.G.b(d))throw B.c(A.ky("UsageMetadata",d))
A:{x=J.P(d)
w=x.h(d,t)
if(w==null)x.a6(d,t)
break A}B:{v=x.h(d,s)
if(v==null)x.a6(d,s)
break B}C:{u=x.h(d,r)
if(u==null)x.a6(d,r)
break C}return new A.aMH()},
bHW(d){var x,w,v,u,t,s,r,q,p="category",o="probability"
A:{x=null
w=!1
v=null
u=!1
if(y.f.b(d)){t=J.P(d)
s=t.h(d,p)
if(s==null)r=t.a6(d,p)
else r=!0
if(r){w=s!=null
if(w){x=t.h(d,o)
if(x==null)t=t.a6(d,o)
else t=!0
if(t)u=x!=null
v=s}}}if(u){q=w?x:J.h(d,o)
if(q==null)q=B.vU(q)
A.bxW(v)
A.bxX(q)
u=new A.E9()
break A}u=B.V(A.ky("SafetyRating",d))}return u},
bHS(d){var x,w,v,u,t,s="citationSources",r="citations"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,s)
if(u==null)v=v.a6(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
w=J.d0(y.W.a(w),A.boV(),y.M)
B.M(w,w.$ti.i("aj.E"))
w=new A.Yr()
break A}w=!1
if(x){v=J.P(d)
t=v.h(d,r)
if(t==null)v=v.a6(d,r)
else v=!0
if(v)w=y.j.b(t)}else t=null
if(w){w=x?t:J.h(d,r)
w=J.d0(y.W.a(w),A.boV(),y.M)
B.M(w,w.$ti.i("aj.E"))
w=new A.Yr()
break A}w=B.V(A.ky("CitationMetadata",d))}return w},
bHT(d){var x,w
if(!y.f.b(d))throw B.c(A.ky("CitationSource",d))
x=J.P(d)
w=B.cx(x.h(d,"uri"))
B.c9(x.h(d,"startIndex"))
B.c9(x.h(d,"endIndex"))
if(w!=null)B.fu(w,0,null)
B.cx(x.h(d,"license"))
return new A.Bs()},
Ct:function Ct(d,e){this.a=d
this.b=e},
a3v:function a3v(d,e){this.a=d
this.b=e},
aMH:function aMH(){},
ww:function ww(d,e,f){this.a=d
this.d=e
this.e=f},
am1:function am1(){},
am2:function am2(){},
E9:function E9(){},
Ii:function Ii(d,e){this.a=d
this.b=e},
xv:function xv(d,e){this.a=d
this.b=e},
xw:function xw(d,e){this.a=d
this.b=e},
Yr:function Yr(){},
Bs:function Bs(){},
tE:function tE(d,e){this.a=d
this.b=e},
auE:function auE(d,e){this.a=d
this.b=e},
bKM(d){var x,w,v,u,t,s="parts"
A:{x=y.f.b(d)
w=!1
if(x){v=J.P(d)
u=v.h(d,s)
if(u==null)v=v.a6(d,s)
else v=!0
if(v)w=y.j.b(u)}else u=null
if(w){w=x?u:J.h(d,s)
y.W.a(w)
B:{v=J.P(d)
t=v.h(d,"role")
if(t==null)v=v.a6(d,"role")
else v=!0
if(v)v=typeof t=="string"
else v=!1
if(v){v=t
break B}v=null
break B}w=J.d0(w,A.bJ6(),y.O)
w=B.M(w,w.$ti.i("aj.E"))
w=new A.tt(v,w)
break A}w=B.V(A.ky("Content",d))}return w},
bHU(b9){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=null,a6="text",a7="functionCall",a8="name",a9="args",b0="functionResponse",b1="response",b2="inlineData",b3="mimeType",b4="executableCode",b5="language",b6="code",b7="codeExecutionResult",b8="output"
A:{x=y.f
w=x.b(b9)
v=!1
if(w){u=J.P(b9)
t=u.h(b9,a6)
if(t==null)u=u.a6(b9,a6)
else u=!0
if(u)v=typeof t=="string"}else t=a5
if(v){x=new A.nx(B.bB(w?t:J.h(b9,a6)))
break A}s=a5
r=!1
q=a5
v=!1
if(w){u=J.P(b9)
p=u.h(b9,a7)
if(p==null)u=u.a6(b9,a7)
else u=!0
if(u)if(x.b(p)){o=J.h(p,a8)
u=o
if(u==null)u=J.fV(p,a8)
else u=!0
if(u){r=typeof o=="string"
if(r){s=J.h(p,a9)
u=s
if(u==null)u=J.fV(p,a9)
else u=!0
if(u)v=y.G.b(s)
q=o}}}}else p=a5
if(v){if(r)x=s
else{x=w?p:J.h(b9,a7)
s=J.h(y.F.a(x),a9)
x=s}x=new A.a_Q(q,y.G.a(x))
break A}v=!1
if(w){u=J.P(b9)
n=u.h(b9,b0)
if(n==null)u=u.a6(b9,b0)
else u=!0
if(u)if(x.b(n)){m=J.h(n,a8)
u=m
if(u==null)u=J.fV(n,a8)
else u=!0
if(u)if(typeof m=="string"){l=J.h(n,b1)
u=l
if(u==null)u=J.fV(n,b1)
else u=!0
if(u)v=y.G.b(l)}}}if(v)B.V(B.e5("FunctionResponse part not yet supported"))
v=!1
if(w){u=J.P(b9)
k=u.h(b9,b2)
if(k==null)u=u.a6(b9,b2)
else u=!0
if(u)if(x.b(k)){j=J.h(k,b3)
u=j
if(u==null)u=J.fV(k,b3)
else u=!0
if(u)if(typeof j=="string"){i=J.h(k,"data")
u=i
if(u==null)u=J.fV(k,"data")
else u=!0
if(u)v=typeof i=="string"}}}if(v)B.V(B.e5("inlineData content part not yet supported"))
h=a5
g=!1
f=a5
v=!1
if(w){u=J.P(b9)
e=u.h(b9,b4)
if(e==null)u=u.a6(b9,b4)
else u=!0
if(u)if(x.b(e)){d=J.h(e,b5)
u=d
if(u==null)u=J.fV(e,b5)
else u=!0
if(u){g=typeof d=="string"
if(g){h=J.h(e,b6)
u=h
if(u==null)u=J.fV(e,b6)
else u=!0
if(u)v=typeof h=="string"
f=d}}}}else e=a5
if(v){if(g)x=h
else{x=w?e:J.h(b9,b4)
h=J.h(y.F.a(x),b6)
x=h}B.bB(x)
x=new A.a_a(A.byD(f),x)
break A}a0=a5
a1=!1
a2=a5
v=!1
if(w){u=J.P(b9)
a3=u.h(b9,b7)
if(a3==null)u=u.a6(b9,b7)
else u=!0
if(u)if(x.b(a3)){a4=J.h(a3,"outcome")
x=a4
if(x==null)x=J.fV(a3,"outcome")
else x=!0
if(x){a1=typeof a4=="string"
if(a1){a0=J.h(a3,b8)
x=a0
if(x==null)x=J.fV(a3,b8)
else x=!0
if(x)x=typeof a0=="string"
else x=v
a2=a4}else x=v}else x=v}else x=v
else x=v}else{x=v
a3=a5}if(x){if(a1)x=a0
else{x=w?a3:J.h(b9,b7)
a0=J.h(y.F.a(x),b8)
x=a0}B.bB(x)
x=new A.YL(A.bzC(a2),x)
break A}x=B.V(A.ky("Part",b9))}return x},
byD(d){var x
switch(d){case"LANGUAGE_UNSPECIFIED":x=C.a2Y
break
case"PYTHON":x=C.a2Z
break
default:x=B.V(A.ky("Language",d))}return x},
bzC(d){var x
switch(d){case"OUTCOME_UNSPECIFIED":x=C.b8c
break
case"OUTCOME_OK":x=C.b8d
break
case"OUTCOME_FAILED":x=C.b8e
break
case"OUTCOME_DEADLINE_EXCEEDED":x=C.b8f
break
default:x=B.V(A.ky("Language",d))}return x},
tt:function tt(d,e){this.a=d
this.b=e},
an3:function an3(){},
nx:function nx(d){this.a=d},
Ze:function Ze(d,e){this.a=d
this.b=e},
a_Q:function a_Q(d,e){this.a=d
this.b=e},
a_a:function a_a(d,e){this.a=d
this.b=e},
YL:function YL(d,e){this.a=d
this.b=e},
a1g:function a1g(d,e){this.a=d
this.b=e},
Dp:function Dp(d,e){this.a=d
this.b=e},
bbO(d){return new A.a_S(d)},
bKN(d){var x,w,v,u,t,s,r,q,p,o,n,m,l=null,k="message"
A:{x=y.f
w=x.b(d)
v=l
u=l
t=!1
if(w){s=J.P(d)
r=s.h(d,k)
q=r==null
if(q){v=s.a6(d,k)
p=v}else p=!0
if(p)if(typeof r=="string"){o=s.h(d,"details")
if(o==null)s=s.a6(d,"details")
else s=!0
if(s)if(y.j.b(o)){s=J.P(o)
if(s.gp(o)>=1){n=s.h(o,0)
s=n
if(x.b(s)){y.F.a(n)
m=J.h(n,"reason")
x=m
if(x==null)x=J.fV(y.F.a(n),"reason")
else x=!0
if(x)x="API_KEY_INVALID"===m
else x=t}else x=t}else x=t}else x=t
else x=t
u=r}else x=t
else x=t}else{x=t
r=l
q=!1}if(x){x=new A.a11(u)
break A}x=!1
if(w){if(r==null)if(q)t=v
else{v=J.fV(d,k)
t=v
q=!0}else t=!0
if(t)x="User location is not supported for the API use."===r}if(x){x=new A.a77()
break A}x=!1
if(w){if(r==null)t=q?v:J.fV(d,k)
else t=!0
if(t)x=typeof r=="string"}if(x){x=new A.a5i(B.bB(w?r:J.h(d,k)))
break A}x=B.V(A.ky("server error",d))}return x},
ky(d,e){return new A.a_T("Unhandled format for "+d+": "+B.j(e))},
a_S:function a_S(d){this.a=d},
a11:function a11(d){this.a=d},
a77:function a77(){},
a5i:function a5i(d){this.a=d},
a_T:function a_T(d){this.a=d},
bxP(d){var x,w
if(!D.q.n(d,"/"))return new B.TA(d,"models")
x=B.b(d.split("/"),y.s)
w=D.m.ga7(x)
return new B.TA(B.h9(x,1,null,y.N).bs(0,"/"),w)},
ata:function ata(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
atb:function atb(){},
at8:function at8(){},
at9:function at9(){},
bFF(d,e,f,g){var x,w,v,u,t,s,r,q,p,o=null,n=e.length,m="",l=o
if(n!==0){w=0
for(;;){if(!(w<n)){x=0
break}if(e.charCodeAt(w)===64){m=D.q.ae(e,0,w)
x=w+1
break}++w}if(x<n&&e.charCodeAt(x)===91){for(v=x,u=-1;v<n;++v){t=e.charCodeAt(v)
if(t===37&&u<0){s=D.q.eF(e,"25",v+1)?v+2:v
u=v
v=s}else if(t===93)break}if(v===n)throw B.c(B.cP("Invalid IPv6 host entry.",e,x))
r=u<0?v:u
B.bmf(e,x+1,r);++v
if(v!==n&&e.charCodeAt(v)!==58)throw B.c(B.cP("Invalid end of authority",e,v))}else v=x
for(;v<n;++v)if(e.charCodeAt(v)===58){q=D.q.cB(e,v+1)
l=q.length!==0?B.fE(q,o):o
break}p=D.q.ae(e,x,v)}else p=o
return B.AB(o,p,o,B.b(f.split("/"),y.s),l,g,d,m)}},C
J=c[1]
B=c[0]
D=c[2]
A=a.updateHolder(c[7],A)
C=c[11]
A.a3R.prototype={
k(d){return"ReachabilityError: "+this.a}}
A.Ct.prototype={
gbc(d){var x,w,v,u,t,s,r=this.a
A:{x=r.length
if(x<=0){w=this.b
B:{if(w instanceof A.a3v){v=w.a
u=w.b
t=v!=null?" due to "+v.k(0):""
s=u!=null?": "+u:""
B.V(A.bbO("Response was blocked"+t+s))}break B}t=null
break A}if(x>=1){t=r[0].gbc(0)
break A}throw B.c(new A.a3R("None of the patterns in the switch expression the matched input value. See https://github.com/dart-lang/language/issues/3488 for details."))}return t}}
A.a3v.prototype={}
A.aMH.prototype={}
A.ww.prototype={
gbc(d){var x,w,v,u,t,s,r,q,p=this.d
if(C.zb===p||C.za===p){x=this.e
if(x!=null){w=x.length!==0
v=x}else{v=null
w=!1}u=w?": "+B.j(v):""
throw B.c(A.bbO("Candidate was blocked due to "+B.j(p)+u))}t=this.a.b
A:{s=t.length===1
if(s){r=t[0]
w=r instanceof A.nx}else{r=null
w=!1}if(w){w=s?r:t[0]
q=y.l.a(w).a
w=q
break A}w=D.m.ds(t,new A.am1())
if(w){w=y.T
w=B.nd(new B.dc(t,w),new A.am2(),w.i("o.E"),y.N).bs(0,"")
break A}w=null
break A}return w}}
A.E9.prototype={}
A.Ii.prototype={
G(){return"BlockReason."+this.b},
k(d){return this.b}}
A.xv.prototype={
G(){return"HarmCategory."+this.b},
d4(){switch(this.a){case 0:var x="HARM_CATEGORY_UNSPECIFIED"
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
A.xw.prototype={
G(){return"HarmProbability."+this.b}}
A.Yr.prototype={}
A.Bs.prototype={}
A.tE.prototype={
G(){return"FinishReason."+this.b},
k(d){return this.b}}
A.auE.prototype={
QT(){var x=0,w=B.u(y.H),v,u=this,t
var $async$QT=B.p(function(d,e){if(d===1)return B.q(e,w)
for(;;)switch(x){case 0:t=y.N
t=B.x(t,t)
t.j(0,"x-goog-api-key",u.a)
t.j(0,"x-goog-api-client","genai-dart/0.4.7")
t.j(0,"Content-Type","application/json")
v=t
x=1
break
case 1:return B.r(v,w)}})
return B.t($async$QT,w)},
Ed(d,e){return this.aWA(d,e)},
aWA(d,e){var x=0,w=B.u(y.G),v,u=this,t,s,r
var $async$Ed=B.p(function(f,g){if(f===1)return B.q(g,w)
for(;;)switch(x){case 0:x=3
return B.d(u.QT(),$async$Ed)
case 3:t=g
s=$.btD()
x=4
return B.d(B.bpt().$3$body$headers(d,s.gmf().bB(e),t),$async$Ed)
case 4:r=g
t=r.b
if(t>=500)throw B.c(A.bbO("Server Error ["+t+"]: "+r.gJM(0)))
t=r.w
v=y.G.a(s.gnk().bB(t))
x=1
break
case 1:return B.r(v,w)}})
return B.t($async$Ed,w)}}
A.tt.prototype={
d4(){var x,w,v=B.x(y.N,y.X),u=this.a
if(u!=null)v.j(0,"role",u)
x=this.b
w=B.a5(x).i("af<1,H>")
x=B.M(new B.af(x,new A.an3(),w),w.i("aj.E"))
v.j(0,"parts",x)
return v}}
A.nx.prototype={
d4(){var x=y.N
return B.a4(["text",this.a],x,x)},
$iiS:1,
gbc(d){return this.a}}
A.Ze.prototype={
d4(){var x=y.N
return B.a4(["inlineData",B.a4(["data",D.pF.gmf().bB(this.b),"mimeType",this.a],x,x)],x,y.H)},
$iiS:1}
A.a_Q.prototype={
d4(){var x=y.N
return B.a4(["functionCall",B.a4(["name",this.a,"args",this.b],x,y.K)],x,y.R)},
$iiS:1}
A.a_a.prototype={
d4(){var x=y.N
return B.a4(["executable_code",B.a4(["langage",this.a.d4(),"code",this.b],x,x)],x,y.H)},
$iiS:1}
A.YL.prototype={
d4(){var x=y.N
return B.a4(["code_execution_result",B.a4(["outcome",this.a.d4(),"output",this.b],x,x)],x,y.H)},
$iiS:1}
A.a1g.prototype={
G(){return"Language."+this.b},
d4(){switch(this.a){case 0:var x="LANGUAGE_UNSPECIFIED"
break
case 1:x="PYTHON"
break
default:x=null}return x}}
A.Dp.prototype={
G(){return"Outcome."+this.b},
d4(){switch(this.a){case 0:var x="OUTCOME_UNSPECIFIED"
break
case 1:x="OUTCOME_OK"
break
case 2:x="OUTCOME_FAILED"
break
case 3:x="OUTCOME_DEADLINE_EXCEEDED"
break
default:x=null}return x}}
A.a_S.prototype={
k(d){return"GenerativeAIException: "+this.a},
$ibA:1}
A.a11.prototype={
k(d){return this.a},
$ibA:1}
A.a77.prototype={$ibA:1}
A.a5i.prototype={
k(d){return this.a},
$ibA:1}
A.a_T.prototype={
k(d){return this.a+"\nThis indicates a problem with the Google Generative AI SDK. Try updating to the latest version (https://pub.dev/packages/google_generative_ai/versions), or file an issue at https://github.com/google-gemini/generative-ai-dart/issues."},
$ibA:1}
A.ata.prototype={
axC(d,e,f,g,h){var x=B.x(y.N,y.X),w=this.a
x.j(0,"model",w.b+"/"+w.a)
w=B.a5(d).i("af<1,a2<l,H?>>")
w=B.M(new B.af(d,new A.atb(),w),w.i("aj.E"))
x.j(0,"contents",w)
return x}}
A.at8.prototype={
KH(d,e){return this.aSR(d,e)},
aSR(d,e){var x=0,w=B.u(y.x),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f
var $async$KH=B.p(function(a0,a1){if(a0===1){t.push(a1)
x=u}for(;;)switch(x){case 0:h=A.bFF("https","generativelanguage.googleapis.com","v1beta",null)
g=new A.ata(A.bxP("gemini-3.5-flash"),C.b_8,null,null,new A.auE("AQ.Ab8RN6KW_HpAX49W_JG-pINm9Kbs1m_LHmKjbXoufpOPoABYrg",null),h,null,null)
h=B.M(B.b([new A.nx('You are a specialized OCR and product extraction agent for a POS system. Your task is to read an image of a product list or invoice and extract all products and their quantities.\n\nFollow these rules strictly:\n1. Extract every visible product and its associated quantity.\n2. Preserve the product name exactly as written in the image.\n3. Handle Arabic, French, English, and mixed-language text.\n4. Distinguish clearly between the product name and the quantity.\n5. Return the data ONLY as a valid JSON array of objects.\n6. Do not include any markdown formatting (like ```json), no preamble, and no post-amble.\n7. If a quantity is not visible, use \'1\'.\n8. If the image is low quality, extract the most likely text.\n9. Never invent products or quantities that are not in the image.\n\nExpected JSON format:\n[\n  {\n    "name": "Coca Cola 33cl",\n    "quantity": "10"\n  },\n  {\n    "name": "Eau Min\xe9rale 1.5L",\n    "quantity": "5"\n  }\n]\n'),new A.Ze(e,new Uint8Array(B.aX(d)))],y.S),y.O)
s=B.b([new A.tt("user",h)],y.U)
u=4
h=g
m=h.axC(s,null,null,null,null)
l=h.e
k=h.f
j=k.gzm()
h=h.a
x=7
return B.d(l.Ed(k.b_n(0,B.biv(j,B.b([h.b,h.a+":generateContent"],y.s),B.a5(j).c)),m).bR(A.bIy(),y.I),$async$KH)
case 7:r=a1
q=J.baB(r)
if(q==null){h=B.b([],y.m)
v=h
x=1
break}p=q
if(J.mD(p,"```json"))p=J.X6(p,"```json")[1].split("```")[0]
else if(J.mD(p,"```"))p=J.X6(p,"```")[1].split("```")[0]
p=J.ak3(p)
o=D.bi.yl(0,p,null)
h=J.d0(o,new A.at9(),y.H)
h=B.M(h,h.$ti.i("aj.E"))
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
return B.t($async$KH,w)}}
var z=a.updateTypes(["D(iS)","l(nx)","H(iS)","a2<l,H?>(tt)","Ct(H)","ww(H?)","E9(H?)","Bs(H?)","iS(H?)"])
A.am1.prototype={
$1(d){return d instanceof A.nx},
$S:z+0}
A.am2.prototype={
$1(d){return d.a},
$S:z+1}
A.an3.prototype={
$1(d){return d.d4()},
$S:z+2}
A.atb.prototype={
$1(d){return d.d4()},
$S:z+3}
A.at9.prototype={
$1(d){var x,w,v=y.P.a(d),u=J.h(v,"name")
u=u==null?null:J.C(u)
if(u==null)u=""
x=J.h(v,"quantity")
x=x==null?null:J.C(x)
if(x==null)x="1"
w=y.N
return B.a4(["name",u,"quantity",x],w,w)},
$S:849};(function installTearOffs(){var x=a._static_1
x(A,"bIy","bKO",4)
x(A,"bIx","bHR",5)
x(A,"boW","bHW",6)
x(A,"boV","bHT",7)
x(A,"bJ6","bHU",8)})();(function inheritance(){var x=a.inherit,w=a.inheritMany
x(A.a3R,B.dg)
w(B.H,[A.Ct,A.a3v,A.aMH,A.ww,A.E9,A.Yr,A.Bs,A.auE,A.tt,A.nx,A.Ze,A.a_Q,A.a_a,A.YL,A.a_S,A.a11,A.a77,A.a5i,A.a_T,A.ata,A.at8])
w(B.jQ,[A.am1,A.am2,A.an3,A.atb,A.at9])
w(B.rq,[A.Ii,A.xv,A.xw,A.tE,A.a1g,A.Dp])})()
B.AA(b.typeUniverse,JSON.parse('{"a3R":{"dg":[]},"nx":{"iS":[]},"Ze":{"iS":[]},"a_Q":{"iS":[]},"a_a":{"iS":[]},"YL":{"iS":[]},"a_S":{"bA":[]},"a11":{"bA":[]},"a77":{"bA":[]},"a5i":{"bA":[]},"a_T":{"bA":[]}}'))
var y=(function rtii(){var x=B.a7
return{t:x("ww"),M:x("Bs"),I:x("Ct"),u:x("y<ww>"),U:x("y<tt>"),m:x("y<a2<l,l>>"),S:x("y<iS>"),s:x("y<l>"),x:x("A<a2<l,l>>"),j:x("A<@>"),W:x("A<H?>"),R:x("a2<l,H>"),H:x("a2<l,l>"),P:x("a2<l,@>"),f:x("a2<@,@>"),G:x("a2<l,H?>"),F:x("a2<H?,H?>"),K:x("H"),O:x("iS"),n:x("E9"),N:x("l"),l:x("nx"),T:x("dc<nx>"),X:x("H?")}})();(function constants(){var x=a.makeConstList
C.TJ=new A.Ii(0,"unspecified")
C.TK=new A.Ii(1,"safety")
C.TL=new A.Ii(2,"other")
C.a0i=new A.tE(0,"unspecified")
C.a0j=new A.tE(1,"stop")
C.a0k=new A.tE(2,"maxTokens")
C.za=new A.tE(3,"safety")
C.zb=new A.tE(4,"recitation")
C.a0l=new A.tE(5,"other")
C.a0D=new A.xv(0,"unspecified")
C.a0E=new A.xv(1,"harassment")
C.a0F=new A.xv(2,"hateSpeech")
C.a0G=new A.xv(3,"sexuallyExplicit")
C.a0H=new A.xv(4,"dangerousContent")
C.a0I=new A.xw(0,"unspecified")
C.a0J=new A.xw(1,"negligible")
C.a0K=new A.xw(2,"low")
C.a0L=new A.xw(3,"medium")
C.a0M=new A.xw(4,"high")
C.a2Y=new A.a1g(0,"unspecified")
C.a2Z=new A.a1g(1,"python")
C.b_8=x([],B.a7("y<bPk>"))
C.b8c=new A.Dp(0,"unspecified")
C.b8d=new A.Dp(1,"ok")
C.b8e=new A.Dp(2,"failed")
C.b8f=new A.Dp(3,"deadlineExceeded")})();(function lazyInitializers(){var x=a.lazyFinal
x($,"bT9","btD",()=>new B.S2(D.bi,D.ay,B.a7("Ll").i("S2<fo.S,fo.T,A<n>>")))
x($,"bNK","bqA",()=>new A.at8())})()};
(a=>{a["cuBhaMyJ4eUHhIqbj3Wk+JGhaRU="]=a.current})($__dart_deferred_initializers__);