Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQkEV-0001UU-V4
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 10:43:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQkET-0001TF-Ni
	for grub-devel@gnu.org; Wed, 06 Aug 2008 10:43:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQkEP-0001Qs-TS
	for grub-devel@gnu.org; Wed, 06 Aug 2008 10:43:20 -0400
Received: from [199.232.76.173] (port=58236 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQkEP-0001Qf-J7
	for grub-devel@gnu.org; Wed, 06 Aug 2008 10:43:17 -0400
Received: from web31608.mail.mud.yahoo.com ([68.142.198.154]:20584)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KQkEN-0006Sk-Js
	for grub-devel@gnu.org; Wed, 06 Aug 2008 10:43:17 -0400
Received: (qmail 55969 invoked by uid 60001); 6 Aug 2008 14:43:14 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=h/5oURsrfKRJxsaErg5sjrGWKztDPEl8rKLQuecXQzsTaJHXtdLEDNO2eWlsZJ2BVjWWUua+MLzxhnyu3EC9IkqgwGXs5Grm/stCoau2rU/NE2w1kTV+aCLvhsxgCqiTYYmTTRVFP8NX6QLQivbHS7X05pNhh+IqyryeSL4lUo4=;
Received: from [202.62.94.130] by web31608.mail.mud.yahoo.com via HTTP;
	Wed, 06 Aug 2008 07:43:14 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Wed, 6 Aug 2008 07:43:14 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1133575639-1218033794=:55348"
Message-ID: <721379.55348.qm@web31608.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: [PATCH] Drivemap module
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Aug 2008 14:43:22 -0000

--0-1133575639-1218033794=:55348
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0ACould you let all know how to use your drivemap command.Is it similar=
 to the map command in legacy grub.=0Adrivemap (hd0) (hd1)=0Adrivemap (hd1)=
 (hd0)=0Awith the grub.cfg to be =0Amenuentry "Linux" {=0Alinux ....=0Ainit=
rd ...=0A}=0Amenuentry "Windows" {=0A=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =
set root=3D(hd1,1)=0A=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 chainloader +1=
=0A}=0AViswesh=0A=0A=0A=0A----- Original Message ----=0AFrom: Javier Mart=
=C3=ADn <lordhabbit@gmail.com>=0ATo: The development of GRUB 2 <grub-devel@=
gnu.org>=0ASent: Tuesday, 5 August, 2008 10:09:41 PM=0ASubject: Re: [PATCH]=
 Drivemap module=0A=0AOk, I will reply to your last three messages on a sin=
gle post:=0AHi there!=0A=0A=EF=BB=BFEl mar, 05-08-2008 a las 13:31 +0200, M=
arco Gerards escribi=C3=B3: =0A> Hi,=0A> =0A> Javier Mart=C3=ADn <lordhabbi=
t@gmail.com> writes:=0A> =0A> >> Anyway, since "they" are more likely to ma=
intain the code in =0A> >> the long run than you, in general, the question =
is whether =0A> >> the code is more likely to become buggy by their hacking=
 on =0A> >> it, if it follows project coding style or someone else's =0A> >=
> (your) "safer" coding style.=C2=A0 Likely it's safer if using a =0A> >> c=
onsistent programming style.=C2=A0 Although I personally don't =0A> >> see =
that it's very helpful to have a style that makes things =0A> >> down to th=
e order of "=3D=3D" arguments be consistent within the =0A> >> project; hap=
hazard only slows reading the tiniest bit, and I =0A> >> don't think it mak=
es a different what order the arguments are...=0A> > =EF=BB=BF=0A> > Hmm...=
 I was partially expecting a flamefest to start. Pity ^^=0A> > Well, let's =
spill a little napalm: the GNU style bracing is extremely=0A> > silly!! Why=
 the hell are the "if" and "else" blocks indented differently=0A> > in this=
 example?=0A> >=C2=A0 if (condition)=0A> >=C2=A0 =C2=A0 return 0;=0A> >=C2=
=A0 else=0A> >=C2=A0 =C2=A0 {=0A> >=C2=A0 =C2=A0 =C2=A0 return -1;=0A> >=C2=
=A0 =C2=A0 }=0A> > Nah, I'm not really bringing that issue, I was just joki=
ng, and in fact=0A> > I'm reconsidering my objections to the operator=3D=3D=
 arguments order rule,=0A> > even though I still consider my style safer an=
d more sensible. If=0A> > someone else wants to express their opinion on th=
at issue, do it fast=0A> > before I completely submit to Master Marco's wil=
l :D=0A> =0A> Please don't be sarcastic, start flame wars or call names.=C2=
=A0 It will not=0A> help anyone.=0A=0AOk, sorry, picturing you as a whip-cr=
acking dominatrix was really not proper ^^. I was just joking about how fas=
t can flamewars be started.=0A=0A> =0A> --=0A> Marco=0A> =0A> =0A> =0A> ___=
____________________________________________=0A> Grub-devel mailing list=0A=
> Grub-devel@gnu.org=0A> http://lists.gnu.org/mailman/listinfo/grub-devel=
=0A=EF=BB=BF=0AEl mar, 05-08-2008 a las 13:23 +0200, Marco Gerards escribi=
=C3=B3:=0A> Hi Javier,=0A> =0A> Javier Mart=C3=ADn <lordhabbit@gmail.com> w=
rites:=0A> =0A> > El lun, 04-08-2008 a las 22:51 +0200, Marco Gerards escri=
bi=C3=B3:=0A> >> Javier Mart=C3=ADn <lordhabbit@gmail.com> writes:=0A> >> =
=0A> >> > After your latest replay, I "reevaluated" my stubbornness WRT som=
e of=0A> >> > your advices, and I've changed a few things:=0A> >> >=0A> >> =
> - Variables are now declared (and, if possible, initialized) before=0A> >=
> > precondition checks, even simple ones. The install_int13_handler=0A> >>=
 > function has not been modified, however, since I find it a bit=0A> >> > =
nonsensical to put bunch of declarations without an obvious meaning just=0A=
> >> > after the "else" line:=0A> >> >=C2=A0 =C2=A0 =C2=A0 grub_uint32_t *i=
vtslot;=0A> >> >=C2=A0 =C2=A0 =C2=A0 grub_uint16_t *bpa_freekb;=0A> >> >=C2=
=A0 =C2=A0 =C2=A0 grub_size_t total_size;=0A> >> >=C2=A0 =C2=A0 =C2=A0 grub=
_uint16_t payload_sizekb;=0A> >> >=C2=A0 =C2=A0 =C2=A0 grub_uint8_t *handle=
r_base;=0A> >> >=C2=A0 =C2=A0 =C2=A0 int13map_node_t *handler_map;=0A> >> >=
=C2=A0 =C2=A0 =C2=A0 grub_uint32_t ivtentry;=0A> >> =0A> >> Please understa=
nd me correctly.=C2=A0 Code just has to be written according=0A> >> to our =
coding standards before it can and will be included.=C2=A0 We can=0A> >> di=
scuss things endlessly but we will simply stick to the GNU Coding=0A> >> St=
andards as you might expect.=0A> >> =0A> >> I hope you can appreciate that =
all code of GRUB has the same coding=0A> >> style, if you like this style o=
r not.=0A> > Big sigh. Function modified to conform to your preciousss codi=
ng style.=0A> > I might look a bit childish or arrogant saying this, but wh=
at is the=0A> > point upholding a coding style that, no matter how consiste=
nt it is,=0A> > hinders readability. With so much local variables, they are=
 hard to keep=0A> > track of no matter the coding style, but with the old (=
"mixed, heretic")=0A> > style there was not need for a comment before each =
declaration: they=0A> > were declared and used when needed instead of at th=
e start of a block,=0A> > because that function is inherently linear, not b=
lock-structured.=0A> =0A> In your opinion it is not a good coding style.=C2=
=A0 I just avoid=0A> discussions about it because such discussions just was=
te my time.=0A> Even if you are able to convince me, GRUB is a GNU project =
and will=0A> remain to use the GCS.=0A=0AWhich is fine, but the order of th=
e arguments to =3D=3D is specified nowhere in the GCS: the order you defend=
 only appears in examples less than five times. Thus, your insistence is a =
matter of internal consistence within GRUB and is only based on examples in=
 the GCS. Additionally, your previous suggestion to change checks line "ent=
ries =3D=3D 0 " to "!entries" are _against_ the examples of the GCS, even f=
or pointers.=0A=0AThen, given that the _examples_ in the GCS are non-author=
itative, I was advocating a simple change for better resilience against fut=
ure changes. You want to keep consistency with the current sources, and tha=
t I understand, so I will perform the required trivial changes in my code t=
o use the style used in other GRUB code, but I still think it is worse and =
more error-prone.=0A=0A> =0A> =0A> >> > - Only one declaration per line: ev=
en though C is a bit absurd in not=0A> >> > recognizing T* as a first class=
 type and instead thinking of * as a=0A> >> > qualifier to the variable nam=
e; and even though my code does not incur=0A> >> > into such ambiguities.=
=0A> >> > - Comments moved as you required, reworded as needed=0A> >> > - E=
xtensive printf showing quasi-help in the "show" mode trimmed down to=0A> >=
> > just the first sentence.=0A> >> > - Internal helper functions now use t=
he standard error handling, i.e.=0A> >> > return grub_error (err, fmt, ...)=
=0A> >> > - Comment about the strange "void" type instead of "void*" rephra=
sed to=0A> >> > be clearer=0A> >> =0A> >> Thanks a lot!=0A> >> =0A> >> > Th=
ere is, however, one point in which I keep my objection: comparisons=0A> >>=
 > between a variable and a constant should be of the form CONSTANT =3D=3D=
=0A> >> > variable and not in the reverse order, since an erroneous but qui=
te=0A> >> > possible change of =3D=3D for =3D results in a compile-time err=
or instead of a=0A> >> > _extremely_ difficult to trace runtime bug. Such k=
ind of bugs are quite=0A> >> > excruciating to find in userspace applicatio=
ns within an IDE, so I can't=0A> >> > even consider the pain to debug them =
in a bootloader.=0A> >> =0A> >> I understand your concern, nevertheless, ca=
n you please change it?=0A> > You understand my concern, but seemingly do n=
ot understand that in order=0A> > to conform to the Holy Coding Style you a=
re asking me to write code that=0A> > can become buggy (and with a very har=
d to trace bug) with a simple=0A> > deltion! (point: did you notice that la=
st word _without_ a spelling=0A> > checker? Now try to do so in a multithou=
sand-line program).=0A> =0A> Yes, I did notice it immediately.=0A> =0A> The=
 coding style is not holy in any way.=C2=A0 Everyone has its own coding=0A>=
 style.=C2=A0 You must understand I do not want to fully discuss it every=
=0A> time someone sends in a patch, especially since it will not change=0A>=
 anyways.=0A=0ABy the way, I just noticed that you write _normal_ text with=
 two spaces after a dot, just like comments in the code! o_O=0A> =0A> > Whi=
le tools like `svn diff' can help in these kind of problems, their=0A> > ut=
ility is greatly diminished if the offending change is part of a=0A> > mult=
i-line change. Besides, sometimes checks like "if (a=3Db)", or more=0A> > f=
requently "if (a=3Df())" are intentionally used in C, so the error might=0A=
> > become even more difficult to spot and correct. I ask for a deep=0A> > =
reflection on this issue: =EF=BB=BFmaybe I'm dead wrong and an arrogant bra=
t in=0A> > my attempt to tackle the Holy GNU Coding Standards, but I'd like=
 to ask=0A> > input from more people on this.=0A> =0A> I will refuse patche=
s with "if (a =3D f())", if that makes you sleep=0A> better ;-)=0AIn fact t=
he GCS discourages that use, but allows the same in loop checks, particular=
ly "while" loops.=0A>=C2=A0 =0A> >> > WRT accepting raw BIOS disk numbers, =
I agree with you in principle, but=0A> >> > I'm keeping the functionality f=
or now, since I don't quite like the=0A> >> > "drivemap (hd0) (hd1)" syntax=
 - which device is which?. I'd rather have=0A> >> > something akin to "driv=
emap (hd0) (bios:hd1)", but I want to hear the=0A> >> > opinions of people =
in this list.=0A> >> =0A> >> I personally do not care a lot if BIOS disk nu=
mbers are used.=0A> >> Although I do not see why it is useful.=0A> >> =0A> =
>> As for the syntax, I would prefer something more GRUB2ish, like:=0A> >> =
=0A> >> map --bios=3D(hd0) --os=3D(hd1)=0A> > I agree. What about "grub" fo=
r the source drive instead of "os", with=0A> > "bios" being the target driv=
e? I mean:=0A> > =C2=A0=C2=A0=C2=A0 drivemap --grub=3D(hd1) --bios=3D(hd0)=
=0A> > Would map 0x80 in the BIOS to grub's (hd1) drive which will most lik=
ely=0A> > be BIOS drive 0x81.=0A> =0A> It will not change the functionality=
 which GRUB is active.=C2=A0 But it=0A> will change it for the OS that is l=
oaded.=C2=A0 So I do not think --grub=3D=0A> is a good idea because of this=
.=C2=A0 As for GRUB Legacy, it confused a lot=0A> of people, so making peop=
le explicitly say that it is changed for the=0A> OS, this confusion might g=
o away :-)=0A> =0A> > However, I prefer not to change it right now. Maybe w=
hen there are no=0A> > other issues WRT to this patch we can set on to tack=
le this one.=0A> =0A> So first I'll review this patch, then you will send i=
n a new one?=0A=0AOf course. I meant that I prefer to smash all "syntactic"=
 changes in the patch before introducing a functionality change that could =
lead to new syntactic issues.=0A>=C2=A0 =0A> >> Or so, perhaps the long arg=
ument names can be chosen in a more clever=0A> >> way :-)=0A> >> > The new =
version of the patch is attached, and here is my suggested CLog:=0A> >> >=
=0A> >> > 2008-08-XX=C2=A0 Javier Martin=C2=A0 <lordhabbit@gmail.com>=0A> >=
> =0A> >> (newline)=0A> >> =0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* =
commands/i386/pc/drivemap.c : New file.=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 * commands/i386/pc/drivemap_int13h.S : New file.=0A> >> >=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =EF=BB=BF* conf/i386-pc.rmk (pkglib_MODULES) : Added drivemap.mo=
d=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (drivemap_mod_SOURCES) : New variable=
=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (drivemap_mod_ASFLAGS) : Likewise=0A> =
>> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF(drivemap_mod_CFLAGS) : Likewise=
=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF(drivemap_mod_LDFLAGS) : Like=
wise=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* include/grub/loader.h (=
grub_loader_register_preboot) : New=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 fun=
ction prototype. Register a new pre-boot handler=0A> >> =0A> >> No need how=
 the change is used or why it was added.=0A> >> =0A> >> >=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (grub_loader_unregister_preboot) : Likewise. Unregister handler=
=0A> >> =0A> >> Same here.=0A> >> =0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (gru=
b_preboot_hookid) : New typedef. Registered hook "handle"=0A> >> =0A> >> Sa=
me here.=0A> >> =0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* kern/loader=
.c =EF=BB=BF(grub_loader_register_preboot) : New function.=0A> >> >=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 (grub_loader_unregister_preboot) : Likewise.=0A> >> >=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 (preboot_hooks) : New variable. Linked list of =
preboot hooks=0A> >> =0A> >> Same here.=0A> >> =0A> >> >=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (grub_loader_boot) : Call the list of preboot-hooks before the=
=0A> >> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 actual loader=0A> >> =0A> >> What's th=
e `=EF=BB=BF'?=0A> > The what? o_O=0A> =0A> I see some weird character in y=
our text.=C2=A0 My font shows it as a block=0A> before every `*'.=0AI see n=
othing: "What's the `'?". Maybe it's some kind of tab?=0A> =0A> >> Please d=
o not add a space before the ":" =0A> > Ok, everything corrected. New CL en=
try:=0A> >=0A> > =EF=BB=BF2008-08-XX=C2=A0 Javier Martin=C2=A0 <lordhabbit@=
gmail.com>=0A> >=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* commands/i386/=
pc/drivemap.c: New file.=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 * commands/i386/p=
c/drivemap_int13h.S: New file.=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* =
conf/i386-pc.rmk (pkglib_MODULES): Added drivemap.mod=0A> >=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 (drivemap_mod_SOURCES): New variable=0A> >=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (drivemap_mod_ASFLAGS): Likewise=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =EF=BB=BF(drivemap_mod_CFLAGS): Likewise=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =EF=BB=BF(drivemap_mod_LDFLAGS): Likewise=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =EF=BB=BF* include/grub/loader.h (grub_loader_register_preboot): New=0A=
> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 function prototype.=0A> >=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (grub_loader_unregister_preboot): Likewise.=0A> >=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 (grub_preboot_hookid): New typedef.=0A> >=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =EF=BB=BF* kern/loader.c =EF=BB=BF(grub_loader_register_preboot): N=
ew function.=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_loader_unregister_prebo=
ot): Likewise.=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (preboot_hooks): New variab=
le.=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_loader_boot): Call the list of p=
reboot-hooks before the=0A> >=C2=A0 =C2=A0 =C2=A0 =C2=A0 actual loader=0A> =
=0A> Please add a `.' after "New variable" and "Likewise", same for the=0A>=
 third and the last sentence.=C2=A0 Sometimes you did it right :-).=0A> =0A=
Done. New CL entry will go at the end of this neverending post.=0A=0A> =0A>=
 >> Some comments can be found below.=C2=A0 Can you please fix the code men=
tion=0A> >> in the review and similar code?=C2=A0 I really want the code to=
 be just=0A> >> like any other GRUB code.=C2=A0 Please understand that we h=
ave to maintain=0A> >> this in the future.=C2=A0 If everyone would use his =
own codingstyle, GRUB=0A> >> would become unmaintainable.=0A> >> =0A> >> > =
Index: commands/i386/pc/drivemap.c=0A> >> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=0A> >> > --- commands/i386/pc/drivemap.c=C2=A0=C2=A0=
=C2=A0 (revisi=C3=B3n: 0)=0A> >> > +++ commands/i386/pc/drivemap.c=C2=A0=C2=
=A0=C2=A0 (revisi=C3=B3n: 0)=0A> >> > @@ -0,0 +1,417 @@=0A> >> > +/* drivem=
ap.c - command to manage the BIOS drive mappings.=C2=A0 */=0A> >> > +/*=0A>=
 >> > + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader=0A> >> > + *=
=C2=A0 Copyright (C) 2008=C2=A0 Free Software Foundation, Inc.=0A> >> > + *=
=0A> >> > + *=C2=A0 GRUB is free software: you can redistribute it and/or m=
odify=0A> >> > + *=C2=A0 it under the terms of the GNU General Public Licen=
se as published by=0A> >> > + *=C2=A0 the Free Software Foundation, either =
version 3 of the License, or=0A> >> > + *=C2=A0 (at your option) any later =
version.=0A> >> > + *=0A> >> > + *=C2=A0 GRUB is distributed in the hope th=
at it will be useful,=0A> >> > + *=C2=A0 but WITHOUT ANY WARRANTY; without =
even the implied warranty of=0A> >> > + *=C2=A0 MERCHANTABILITY or FITNESS =
FOR A PARTICULAR PURPOSE.=C2=A0 See the=0A> >> > + *=C2=A0 GNU General Publ=
ic License for more details.=0A> >> > + *=0A> >> > + *=C2=A0 You should hav=
e received a copy of the GNU General Public License=0A> >> > + *=C2=A0 alon=
g with GRUB.=C2=A0 If not, see <http://www.gnu.org/licenses/>.=0A> >> > + *=
/=0A> >> > +=0A> >> > +#include <grub/normal.h>=0A> >> > +#include <grub/dl=
.h>=0A> >> > +#include <grub/mm.h>=0A> >> > +#include <grub/misc.h>=0A> >> =
> +#include <grub/disk.h>=0A> >> > +#include <grub/loader.h>=0A> >> > +#inc=
lude <grub/machine/loader.h>=0A> >> > +#include <grub/machine/biosdisk.h>=
=0A> >> > +=0A> >> > +#define MODNAME "drivemap"=0A> >> > +=0A> >> > +stati=
c const struct grub_arg_option options[] =3D {=0A> >> > +=C2=A0 {"list", 'l=
', 0, "show the current mappings", 0, 0},=0A> >> > +=C2=A0 {"reset", 'r', 0=
, "reset all mappings to the default values", 0, 0},=0A> >> > +=C2=A0 {0, 0=
, 0, 0, 0, 0}=0A> >> > +};=0A> >> > +=0A> >> > +/* Syms/vars/funcs exported=
 from drivemap_int13h.S - start.=C2=A0 */=0A> >> > +=0A> >> > +/* Realmode =
far ptr =3D 2 * 16b */=0A> >> > +extern grub_uint32_t grub_drivemap_int13_o=
ldhandler;=0A> >> > +/* Size of the section to be copied */=0A> >> > +exter=
n grub_uint16_t grub_drivemap_int13_size;=0A> >> > +=0A> >> > +/* This type=
 is used for imported assembly labels, takes no storage and is only=0A> >> =
> +=C2=A0 used to take the symbol address with &label.=C2=A0 Do NOT put voi=
d* here.=C2=A0 */=0A> >> > +typedef void grub_symbol_t;=0A> >> > +extern gr=
ub_symbol_t grub_drivemap_int13_handler_base;=0A> >> > +extern grub_symbol_=
t grub_drivemap_int13_mapstart;=0A> >> > +=0A> >> > +void grub_drivemap_int=
13_handler (void);=0A> >> =0A> >> The lines above belong in a header file.=
=0A> > True, but they are used in a single file in the whole project and th=
us I=0A> > see it pointless to extract an unneeded header, which would beco=
me one=0A> > more SVN object to track. However, if you insist I will split =
the header=0A> > file at once. In particular, I think the grub_symbol_t typ=
edef should go=0A> > into the "standard" GRUB headers somehow (but not in s=
ymbol.h, which is=0A> > included from assembly files).=0A> =0A> Please do s=
o.=0A> =0A> Other people might want to comment on the symbol change.=C2=A0 =
They will=0A> most likely miss it if we keep discussing it here ;-).=C2=A0 =
Can you please=0A> send that in as a separate change to give other the oppo=
rtunity to=0A> react on it?=0AOk, so in a first stage I will put the discus=
sed block in a drivemap.h file in include/, then when that's committed star=
t a discussion about moving grub_symbol_t from drivemap.h to another header=
 file.=0A> =0A> >> > +/* Syms/vars/funcs exported from drivemap_int13h.S - =
end.=C2=A0 */=0A> >> > +=0A> >> > +=0A> >> > +static grub_preboot_hookid in=
sthandler_hook;=0A> >> > +=0A> >> > +typedef struct drivemap_node=0A> >> > =
+{=0A> >> > +=C2=A0 grub_uint8_t newdrive;=0A> >> > +=C2=A0 grub_uint8_t re=
dirto;=0A> >> > +=C2=A0 struct drivemap_node *next;=0A> >> > +} drivemap_no=
de_t;=0A> >> > +=0A> >> > +static drivemap_node_t *drivemap =3D 0;=0A> >> =
=0A> >> No need to set this to zero.=0A> > Yes, you said so already, but I =
wanted to make the initial state very=0A> > explicit to a future developer,=
 since that variable is checked against=0A> > zero in several points. Given=
 that the added source size is four bytes=0A> > and the added binary size i=
s _zero_, is all the fuss really necessary?=0A> > Notice that I changed the=
 other variable in which you pointed out this=0A> > issue, because it is no=
t checked against zero anywhere.=0A> =0A> Please do so anyways.=0A> =0A> >>=
 > +static grub_err_t install_int13_handler (void);=0A> >> > +=0A> >> > +/*=
 Puts the specified mapping into the table, replacing an existing mapping=
=0A> >> > +=C2=A0 for newdrive or adding a new one if required.=C2=A0 */=0A=
> >> > +static grub_err_t=0A> >> > +drivemap_set (grub_uint8_t newdrive, gr=
ub_uint8_t redirto)=0A> >> > +=0A> >> =0A> >> Please do not add a newline h=
ere.=0A> > Oops, sorry. I forgot to remove it when moving the comment=0A> =
=0A> :-)=0A> =0A> >> > +=C2=A0 drivemap_node_t *mapping =3D 0;=0A> >> > +=
=C2=A0 drivemap_node_t *search =3D drivemap;=0A> >> > +=C2=A0 while (search=
)=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (search->newd=
rive =3D=3D newdrive)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mapping =3D search;=0A> >> > +=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 break;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >>=
 > +=C2=A0 =C2=A0 =C2=A0 search =3D search->next;=0A> >> > +=C2=A0 =C2=A0 }=
=0A> >> > +=0A> >> > +=C2=A0 =0A> >> > +=C2=A0 /* Check for pre-existing ma=
ppings to modify before creating a new one.=C2=A0 */=0A> >> > +=C2=A0 if (m=
apping)=0A> >> > +=C2=A0 =C2=A0 mapping->redirto =3D redirto;=0A> >> > +=C2=
=A0 else =0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 mapping =
=3D grub_malloc (sizeof (drivemap_node_t));=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
if (!mapping)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB=
_ERR_OUT_OF_MEMORY,=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "cannot allocate map entry, n=
ot enough memory");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 mapping->newdrive =3D ne=
wdrive;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 mapping->redirto =3D redirto;=0A> >>=
 > +=C2=A0 =C2=A0 =C2=A0 mapping->next =3D drivemap;=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 drivemap =3D mapping;=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=C2=A0=
 return GRUB_ERR_NONE;=0A> >> > +}=0A> >> > +=0A> >> > +/* Removes the mapp=
ing for newdrive from the table.=C2=A0 If there is no mapping,=0A> >> > +=
=C2=A0 then this function behaves like a no-op on the map.=C2=A0 */=0A> >> =
> +static void=0A> >> > +drivemap_remove (grub_uint8_t newdrive)=0A> >> > +=
{=0A> >> > +=C2=A0 drivemap_node_t *mapping =3D 0;=0A> >> > +=C2=A0 drivema=
p_node_t *search =3D drivemap;=0A> >> > +=C2=A0 drivemap_node_t *previous =
=3D 0;=0A> >> > +=C2=A0 while (search)=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 if (search->newdrive =3D=3D newdrive)=0A> >> > +=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mappin=
g =3D search;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;=0A> >> > =
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=A0 =C2=A0 previous =3D =
search;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 search =3D search->next;=0A> >> > +=
=C2=A0 =C2=A0 }=0A> >> > +=C2=A0 if (mapping) /* Found.=C2=A0 */=0A> >> =0A=
> >> You forgot one.=0A> > Corrected. Sorry.=0A> >> =0A> >> > +=C2=A0 =C2=
=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (previous)=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 previous->next =3D mapping->next;=0A> >> > +=C2=A0 =C2=A0 =C2=
=A0 else /* Entry was head of list.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 drivemap =3D mapping->next;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_fre=
e (mapping);=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +}=0A> >> > +=0A> >> > +/* =
Given a device name, resolves its BIOS disk number and stores it in the=0A>=
 >> > +=C2=A0 passed location, which should only be trusted if ERR_NONE is =
returned.=C2=A0 */=0A> >> > +static grub_err_t=0A> >> > +parse_biosdisk (co=
nst char *name, grub_uint8_t *disknum)=0A> >> > +{=0A> >> > +=C2=A0 grub_di=
sk_t disk;=0A> >> > +=C2=A0 if (!name || 0 =3D=3D *name)=0A> >> > +=C2=A0 =
=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name empty");=0A> =
>> > +=C2=A0 /* Skip the first ( in (hd0) - disk_open wants just the name.=
=C2=A0 */=0A> >> > +=C2=A0 if (*name =3D=3D '(')=0A> >> > +=C2=A0 =C2=A0 na=
me++;=0A> >> > +=C2=A0 =0A> >> > +=C2=A0 disk =3D grub_disk_open (name);=0A=
> >> > +=C2=A0 if (!disk)=0A> >> > +=C2=A0 =C2=A0 return grub_error (GRUB_E=
RR_UNKNOWN_DEVICE, "unknown device \"%s\"", name);=0A> >> > +=C2=A0 else=0A=
> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 const enum grub_disk=
_dev_id id =3D disk->dev->id;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 /* The followi=
ng assignment is only sound if the device is indeed a=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 biosdisk.=C2=A0 The caller must check the return value.=
=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (disknum)=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 *disknum =3D disk->id;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 gru=
b_disk_close (disk);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (GRUB_DISK_DEVICE_BI=
OSDISK_ID =3D=3D id)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_=
NONE;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 else return grub_error (GRUB_ERR_BAD_D=
EVICE, "%s is not a BIOS disk", name);=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=
}=0A> >> > +=0A> >> > +/* Given a BIOS disk number, returns its GRUB device=
 name if it exists.=0A> >> > +=C2=A0 For nonexisting BIOS dnums, this funct=
ion returns ERR_UNKNOWN_DEVICE.=C2=A0 */=0A> >> =0A> >> This is GRUB_ERR_UN=
KNOWN_DEVICE=0A> > I know, I consciously left the GRUB_ part out because 1)=
 it would=0A> > require the line to be split and 2) that prefix is all over=
 the place.=0A> > Corrected, however.=0A> >> =0A> >> > +static grub_err_t=
=0A> >> > +revparse_biosdisk(const grub_uint8_t dnum, const char **output)=
=0A> >> > +{=0A> >> > +=C2=A0 int found =3D 0;=0A> >> > +=C2=A0 auto int fi=
nd (const char *name);=0A> >> > +=C2=A0 int find (const char *name)=0A> >> =
> +=C2=A0 {=0A> >> > +=C2=A0 =C2=A0 const grub_disk_t disk =3D grub_disk_op=
en (name);=0A> >> > +=C2=A0 =C2=A0 if (!disk)=0A> >> > +=C2=A0 =C2=A0 =C2=
=A0 return 0;=0A> >> > +=C2=A0 =C2=A0 else=0A> >> > +=C2=A0 =C2=A0 =C2=A0 {=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (disk->id =3D=3D dnum && GRUB_DIS=
K_DEVICE_BIOSDISK_ID =3D=3D disk->dev->id)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found =
=3D 1;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (output)=0A> =
>> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *output =3D name;=0A=
> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 grub_disk_close (disk);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 retur=
n found;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 }=0A> >> > +=0A>=
 >> > +=C2=A0 grub_disk_dev_iterate (find);=0A> >> > +=C2=A0 if (found)=0A>=
 >> > +=C2=A0 =C2=A0 return GRUB_ERR_NONE;=0A> >> > +=C2=A0 else return gru=
b_error (GRUB_ERR_UNKNOWN_DEVICE, "BIOS disk %d not found", dnum);=0A> >> =
=0A> >> Please change this.=0A> > Em... to what? What is the problem? Do yo=
u want me to reverse the=0A> > comparison? i.e. if (!found) { return error;=
 } else { return ok; }=0A> =0A> The return is on the same line as the else.=
=0A> =0A=0ACorrected.=0A=0A> =0A> >> > +/* Given a GRUB-like device name an=
d a convenient location, stores the related=0A> >> > +=C2=A0 BIOS disk numb=
er.=C2=A0 Accepts devices like \((f|h)dN\), with 0 <=3D N < 128.=C2=A0 */=
=0A> >> > +static grub_err_t=0A> >> > +tryparse_diskstring (const char *str=
, grub_uint8_t *output)=0A> >> > +{=0A> >> > +=C2=A0 if (!str || 0 =3D=3D *=
str)=0A> >> > +=C2=A0 =C2=A0 goto fail;=0A> >> > +=C2=A0 /* Skip opening pa=
ren in order to allow both (hd0) and hd0.=C2=A0 */=0A> >> > +=C2=A0 if (*st=
r =3D=3D '(')=0A> >> > +=C2=A0 =C2=A0 str++;=0A> >> > +=C2=A0 if ((str[0] =
=3D=3D 'f' || str[0] =3D=3D 'h') && str[1] =3D=3D 'd')=0A> >> > +=C2=A0 =C2=
=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t bios_num =3D (str[0] =3D=
=3D 'h')? 0x80 : 0x00;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_E=
RR_NONE;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 unsigned long drivenum =3D grub_str=
toul (str + 2, 0, 0);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (grub_errno !=3D GR=
UB_ERR_NONE || drivenum > 127)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* N n=
ot a number or out of range */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto f=
ail;=0A> >> =0A> >> Can you put this between braces, now comment was added.=
=0A> > Done.=0A> >> =0A> >> > +=C2=A0 =C2=A0 =C2=A0 else=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bios_nu=
m |=3D drivenum;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (output)=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *output =3D bios_num;=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;=0A> >> =
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=C2=A0=
 else goto fail;=0A> >> =0A> >> ...=0A> > What's the problem here? The lack=
 of braces? The goto (as used in the=0A> > ext2 code)?=0A> =0A> goto is on =
the same line as the else.=0A=0ACorrected, though I find this change less l=
ogic than the last one (splitting the else retun grub_error(...)) line beca=
use this generates two _extremely_ short lines;=0A> =0A> >> > +fail:=0A> >>=
 > +=C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "device format \"%s\" =
invalid: must"=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 "be (f|h)dN, with 0 <=3D N < 128", str);=0A> >> > +}=
=0A> >> > +=0A> >> > +static grub_err_t=0A> >> > +grub_cmd_drivemap (struct=
 grub_arg_list *state, int argc, char **args)=0A> >> > +{=0A> >> > +=C2=A0 =
if (state[0].set)=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
/* Show: list mappings.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (!drivem=
ap)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf ("No drives have been=
 remapped");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 else=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf ("=
Showing only remapped drives.\n");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 grub_printf ("Mapped\tGRUB\n");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 drivemap_node_t *curnode =3D drivemap;=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 while (curnode)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
const char *dname =3D 0;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_err_t err =3D revparse_biosdisk (curnode->redirto, &dname);=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err !=3D GR=
UB_ERR_NONE)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return grub_error (err, "invalid mapping: non-existent disk"=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "or not =
managed by the BIOS");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 grub_printf("0x%02x\t%4s\n", curnode->newdrive, dname);=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 curnode =3D curnode->next;=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=C2=A0 else if (sta=
te[1].set)=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 /* Rese=
t: just delete all mappings, freeing their memory.=C2=A0 */=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 drivemap_node_t *curnode =3D drivemap;=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 drivemap_node_t *prevnode =3D 0;=0A> >> > +=C2=A0 =C2=A0 =C2=
=A0 while (curnode)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prevnode =3D curnode;=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 curnode =3D curnode->next;=0A> >> > +=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 grub_free (prevnode);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 }=0A> >> > +=C2=A0 =C2=A0 =C2=A0 drivemap =3D 0;=0A> >> > +=C2=A0 =
=C2=A0 }=0A> >> > +=C2=A0 else=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 /* Neither flag: put mapping */=0A> >> =0A> >> ".=C2=A0 */=0A=
> > Done=0A> >> =0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t mapfrom =3D 0;=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t mapto =3D 0xFF;=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 grub_err_t err;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =0A> >> > =
+=C2=A0 =C2=A0 =C2=A0 if (argc !=3D 2)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, "two arguments required");=0A=
> >> > +=0A> >> > +=C2=A0 =C2=A0 =C2=A0 err =3D parse_biosdisk (args[0], &m=
apfrom);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE)=0A> >> =
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;=0A> >> > +=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 err =3D tryparse_diskstring (args[1], &mapto);=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 if (err !=3D GRUB_ERR_NONE) /* Not a disk string. Maybe a raw=
 num then?=C2=A0 */=0A> >> =0A> >> Please move this up.=0A> > Done.=0A> >> =
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=C2=A0 =C2=A0 =0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 unsigned long num =3D grub_strtoul (args[1], 0, 0)=
;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno !=3D GRUB_ERR=
_NONE || num > 0xFF)=C2=A0 /* Not a raw num or too high.=C2=A0 */=0A> >> > =
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (grub_errno,=
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "Target specifier must be of the =
form (fdN) or "=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "(hdN), with 0 <=3D=
 N < 128; or a plain dec/hex "=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "num=
ber between 0 and 255");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else =
mapto =3D (grub_uint8_t)num;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >>=
 > +=C2=A0 =C2=A0 =C2=A0 =0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (mapto =3D=3D m=
apfrom)=C2=A0 /* Reset to default.=C2=A0 */=0A> >> =0A> >> Same here.=0A> >=
 Done.=0A> >> =0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, "Removing the mapping for %=
s (%02x)", args[0], mapfrom);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
drivemap_remove (mapfrom);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> >=
 +=C2=A0 =C2=A0 =C2=A0 else=C2=A0 /* Map.=C2=A0 */=0A> >> =0A> >> Please mo=
ve the comment inside the braces below.=0A> > Done, and reworded.=0A> >> =
=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_dprintf (MODNAME, "Mapping %s (%02x) to %02x\n", args[0], m=
apfrom, mapto);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return drivema=
p_set ((grub_uint8_t)mapto, mapfrom);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 }=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=0A> >> > +=C2=A0 return GRUB_ERR_NO=
NE;=0A> >> > +}=0A> >> > +=0A> >> > +typedef struct __attribute__ ((packed)=
) int13map_node=0A> >> > +{=0A> >> > +=C2=A0 grub_uint8_t disknum;=0A> >> >=
 +=C2=A0 grub_uint8_t mapto;=0A> >> > +} int13map_node_t;=0A> >> > +=0A> >>=
 > +/* The min amount of mem that must remain free after installing the han=
dler.=0A> >> > +=C2=A0 32 KiB is just above 0x7C00-0x7E00, where the bootse=
ctor is loaded.=C2=A0 */=0A> >> > +#define MIN_FREE_MEM_KB 32=0A> >> > +#de=
fine INT13H_OFFSET(x) ( ((grub_uint8_t*)(x)) - ((grub_uint8_t*)&grub_drivem=
ap_int13_handler_base) )=0A> >> > +#define INT13H_REBASE(x) ( (void*) (((gr=
ub_uint8_t*)handler_base) + (x)) )=0A> >> > +#define INT13H_TONEWADDR(x) IN=
T13H_REBASE( INT13H_OFFSET( x ) )=0A> >> > +=0A> >> > +/* Int13h handler in=
staller - reserves conventional memory for the handler,=0A> >> > +=C2=A0 co=
pies it over and sets the IVT entry for int13h.=C2=A0 =0A> >> > +=C2=A0 Thi=
s code rests on the assumption that GRUB does not activate any kind of=0A> =
>> > +=C2=A0 memory mapping apart from identity paging, since it accesses r=
ealmode=0A> >> > +=C2=A0 structures by their absolute addresses, like the I=
VT at 0 or the BDA at=0A> >> > +=C2=A0 0x400; and transforms a pmode pointe=
r into a rmode seg:off far ptr.=C2=A0 */=0A> >> > +static grub_err_t=0A> >>=
 > +install_int13_handler (void)=0A> >> > +{=0A> >> > +=C2=A0 grub_size_t e=
ntries =3D 0;=0A> >> > +=C2=A0 drivemap_node_t *curentry =3D drivemap;=0A> =
>> > +=C2=A0 while (curentry)=C2=A0 /* Count entries to prepare a contiguou=
s map block.=C2=A0 */=0A> >> =0A> >> ...=0A> > Comment moved up.=0A> >> =0A=
> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 entries++;=0A> >> > =
+=C2=A0 =C2=A0 =C2=A0 curentry =3D curentry->next;=0A> >> > +=C2=A0 =C2=A0 =
}=0A> >> > +=C2=A0 if (0 =3D=3D entries)=0A> >> =0A> >> I know this is what=
 you prefer, but can you change this nevertheless?=0A> > I refer to my obje=
ction near the top of the post.=0A> =0A> I know you object, but did you cha=
nge it?=0ADone.=0A> =0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, =
"No drives marked as remapped, installation of"=0A> >> > +=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "an int13h handler is not req=
uired.");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;=C2=A0 /* No =
need to install the int13h handler.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 }=0A> =
>> > +=C2=A0 else=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
grub_dprintf (MODNAME, "Installing int13h handler...\n");=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 grub_uint32_t *ivtslot =3D (grub_uint32_t*)0x0000004c;=0A> >>=
 > +=C2=A0 =C2=A0 =C2=A0 =0A> >> > +=C2=A0 =C2=A0 =C2=A0 /* Save the pointe=
r to the old int13h handler.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_d=
rivemap_int13_oldhandler =3D *ivtslot;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_=
dprintf (MODNAME, "Old int13 handler at %04x:%04x\n",=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_drivemap_int13_o=
ldhandler >> 16) & 0x0ffff,=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_drivemap_int13_oldhandler & 0x0ffff);=0A> =
>> > +=0A> >> > +=C2=A0 =C2=A0 =C2=A0 /* Reserve a section of conventional =
memory as "BIOS memory" for handler:=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
BDA offset 0x13 contains the top of such memory.=C2=A0 */=0A> >> > +=C2=A0 =
=C2=A0 =C2=A0 grub_uint16_t *bpa_freekb =3D (grub_uint16_t*)0x00000413;=0A>=
 >> > +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, "Top of conventional mem=
ory: %u KiB\n", *bpa_freekb);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_size_t to=
tal_size =3D grub_drivemap_int13_size=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + (e=
ntries + 1) * sizeof(int13map_node_t);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_=
uint16_t payload_sizekb =3D (total_size >> 10) +=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (((total_size % 1024) =3D=3D 0) ? 0 =
: 1);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if ((*bpa_freekb - payload_sizekb) < M=
IN_FREE_MEM_KB)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GR=
UB_ERR_OUT_OF_MEMORY, "refusing to install"=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "int1=
3 handler, not enough free memory after");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 g=
rub_dprintf (MODNAME, "Payload is %u b long, reserving %u Kb\n",=0A> >> > +=
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
 =C2=A0=C2=A0=C2=A0 total_size, payload_sizekb);=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 *bpa_freekb -=3D payload_sizekb;=0A> >> > +=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 /* Copy int13h handler chunk to reserved area.=C2=A0 */=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 grub_uint8_t *handler_base =3D (grub_uint8_t*)(*bpa_fr=
eekb << 10);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, "Copying=
 int13 handler to: %p\n", handler_base);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 gru=
b_memcpy (handler_base, &grub_drivemap_int13_handler_base,=0A> >> > +=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_drivemap_int1=
3_size);=0A> >> > +=0A> >> > +=C2=A0 =C2=A0 =C2=A0 /* Copy the mappings to =
the reserved area.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 curentry =3D dri=
vemap;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_size_t i;=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 int13map_node_t *handler_map =3D (int13map_node_t*)=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 INT13H_TONEWADDR (&grub_drivemap_int13_mapstart);=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 grub_dprintf (MODNAME, "Target map at %p, copying mappings...\n"=
, handler_map);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i < entries &&=
 curentry; i++, curentry =3D curentry->next)=0A> >> > +=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 handler_map[i].diskn=
um =3D curentry->newdrive;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 han=
dler_map[i].mapto =3D curentry->redirto;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_dprintf (MODNAME, "\t#%d: 0x%02x <- 0x%02x\n", i,=0A> >> > =
+=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=
=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 handler_map[i].disknum, handler_m=
ap[i].mapto);=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=
=A0 =C2=A0 /* Signal end-of-map.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 ha=
ndler_map[i].disknum =3D 0;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 handler_map[i].m=
apto =3D 0;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, "\t#%d: 0=
x%02x <- 0x%02x (end)\n", i,=0A> >> > +=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=
=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 handler_map[i]=
.disknum, handler_map[i].mapto);=0A> >> > +=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
/* Install our function as the int13h handler in the IVT.=C2=A0 */=0A> >> >=
 +=C2=A0 =C2=A0 =C2=A0 grub_uint32_t ivtentry =3D ((grub_uint32_t)handler_b=
ase) << 12; /* Segment address.=C2=A0 */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 ivt=
entry |=3D (grub_uint16_t) INT13H_OFFSET(grub_drivemap_int13_handler);=0A> =
>> > +=C2=A0 =C2=A0 =C2=A0 grub_dprintf (MODNAME, "New int13 handler IVT po=
inter: %04x:%04x\n",=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 (ivtentry >> 16) & 0x0ffff, ivtentry & 0x0ffff);=0A> >=
> > +=C2=A0 =C2=A0 =C2=A0 *ivtslot =3D ivtentry;=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 =0A> >> > +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;=0A> >> > +=C2=
=A0 =C2=A0 }=0A> >> > +}=0A> >> > +=0A> >> > +GRUB_MOD_INIT (drivemap)=0A> =
>> > +{=0A> >> > +=C2=A0 (void) mod;=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =
=C2=A0=C2=A0=C2=A0 /* Stop warning.=C2=A0 */=0A> >> > +=C2=A0 grub_register=
_command (MODNAME, grub_cmd_drivemap,=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_COMMAND_FLAG_=
BOTH,=0A> >> > +=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 MODNAME " -s=
 | -r | (hdX) newdrivenum",=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 "Manage the BIOS drive map=
pings", options);=0A> >> > +=C2=A0 insthandler_hook =3D grub_loader_registe=
r_preboot (&install_int13_handler, 1);=0A> >> > +}=0A> >> > +=0A> >> > +GRU=
B_MOD_FINI (drivemap)=0A> >> > +{=0A> >> > +=C2=A0 grub_loader_unregister_p=
reboot (insthandler_hook);=0A> >> > +=C2=A0 insthandler_hook =3D 0;=0A> >> =
> +=C2=A0 grub_unregister_command (MODNAME);=0A> >> > +}=0A> >> > +=0A> >> =
> Index: commands/i386/pc/drivemap_int13h.S=0A> >> > =3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0A> >> > --- commands/i386/pc/drivemap_int13=
h.S=C2=A0=C2=A0=C2=A0 (revisi=C3=B3n: 0)=0A> >> > +++ commands/i386/pc/driv=
emap_int13h.S=C2=A0=C2=A0=C2=A0 (revisi=C3=B3n: 0)=0A> >> > @@ -0,0 +1,118 =
@@=0A> >> > +/*=0A> >> > + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootlo=
ader=0A> >> > + *=C2=A0 Copyright (C) 1999,2000,2001,2002,2003,2005,2006,20=
07,2008 Free Software Foundation, Inc.=0A> >> > + *=0A> >> > + *=C2=A0 GRUB=
 is free software: you can redistribute it and/or modify=0A> >> > + *=C2=A0=
 it under the terms of the GNU General Public License as published by=0A> >=
> > + *=C2=A0 the Free Software Foundation, either version 3 of the License=
, or=0A> >> > + *=C2=A0 (at your option) any later version.=0A> >> > + *=0A=
> >> > + *=C2=A0 GRUB is distributed in the hope that it will be useful,=0A=
> >> > + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warrant=
y of=0A> >> > + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE=
.=C2=A0 See the=0A> >> > + *=C2=A0 GNU General Public License for more deta=
ils.=0A> >> > + *=0A> >> > + *=C2=A0 You should have received a copy of the=
 GNU General Public License=0A> >> > + *=C2=A0 along with GRUB.=C2=A0 If no=
t, see <http://www.gnu.org/licenses/>.=0A> >> > + */=0A> >> > +=0A> >> > +=
=0A> >> > +/*=0A> >> > + * Note: These functions defined in this file may b=
e called from C.=0A> >> > + *=C2=A0 =C2=A0 =C2=A0 Be careful of that you mu=
st not modify some registers. Quote=0A> >> > + *=C2=A0 =C2=A0 =C2=A0 from g=
cc-2.95.2/gcc/config/i386/i386.h:=0A> >> > +=0A> >> > +=C2=A0 1 for registe=
rs not available across function calls.=0A> >> > +=C2=A0 These must include=
 the FIXED_REGISTERS and also any=0A> >> > +=C2=A0 registers that can be us=
ed without being saved.=0A> >> > +=C2=A0 The latter must include the regist=
ers where values are returned=0A> >> > +=C2=A0 and the register where struc=
ture-value addresses are passed.=0A> >> > +=C2=A0 Aside from that, you can =
include as many other registers as you like.=0A> >> > +=0A> >> > +=C2=A0 ax=
,dx,cx,bx,si,di,bp,sp,st,st1,st2,st3,st4,st5,st6,st7,arg=0A> >> > +{=C2=A0 =
1, 1, 1, 0, 0, 0, 0, 1, 1,=C2=A0 1,=C2=A0 1,=C2=A0 1,=C2=A0 1,=C2=A0 1,=C2=
=A0 1,=C2=A0 1,=C2=A0 1 }=0A> >> > + */=0A> >> > +=0A> >> > +/*=0A> >> > + =
* Note: GRUB is compiled with the options -mrtd and -mregparm=3D3.=0A> >> >=
 + *=C2=A0 =C2=A0 =C2=A0 So the first three arguments are passed in %eax, %=
edx, and %ecx,=0A> >> > + *=C2=A0 =C2=A0 =C2=A0 respectively, and if a func=
tion has a fixed number of arguments=0A> >> > + *=C2=A0 =C2=A0 =C2=A0 and t=
he number if greater than three, the function must return=0A> >> > + *=C2=
=A0 =C2=A0 =C2=A0 with "ret $N" where N is ((the number of arguments) - 3) =
* 4.=0A> >> > + */=0A> >> > +=0A> >> > +#include <grub/symbol.h>=0A> >> > +=
=0A> >> > +#define GRUB_DRIVEMAP_INT13H_OFFSET(x) ((x) - grub_drivemap_int1=
3_handler_base)=0A> >> > +=0A> >> > +/* Copy starts here. When deployed, th=
is label must be segment-aligned */=0A> >> > +VARIABLE(grub_drivemap_int13_=
handler_base)=0A> >> > +=0A> >> > +VARIABLE(grub_drivemap_int13_oldhandler)=
=0A> >> > +=C2=A0 .word 0xdead, 0xbeef=0A> >> > +/* Drivemap module - INT 1=
3h handler - BIOS HD map */=0A> >> > +/* We need to use relative addressing=
, and with CS to top it all, since we=0A> >> > +=C2=A0 must make as few cha=
nges to the registers as possible.=C2=A0 IP-relative=0A> >> > +=C2=A0 addre=
ssing like on amd64 would make life way easier here. */=0A> >> > +.code16=
=0A> >> > +FUNCTION(grub_drivemap_int13_handler)=0A> >> > +=C2=A0 push %bp=
=0A> >> > +=C2=A0 mov %sp, %bp=0A> >> > +=C2=A0 push %ax=C2=A0 /* We'll nee=
d it later to determine the used BIOS function */=0A> >> > +=0A> >> > +=C2=
=A0 /* Map the drive number (always in DL?) */=0A> >> > +=C2=A0 push %ax=0A=
> >> > +=C2=A0 push %bx=0A> >> > +=C2=A0 push %si=0A> >> > +=C2=A0 mov $GRU=
B_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_mapstart), %bx=0A> >> > +=C2=
=A0 xor %si, %si=0A> >> > +1:movw %cs:(%bx,%si), %ax=0A> >> > +=C2=A0 cmp %=
ah, %al=0A> >> > +=C2=A0 jz 3f /* DRV=3DDST =3D> map end - drive not remapp=
ed, leave DL as-is */=0A> >> > +=C2=A0 cmp %dl, %al=0A> >> > +=C2=A0 jz 2f =
/* Found - drive remapped, modify DL */=0A> >> > +=C2=A0 add $2, %si=0A> >>=
 > +=C2=A0 jmp 1b /* Not found, but more remaining, loop=C2=A0 */=0A> >> > =
+2:mov %ah, %dl=0A> >> > +3:pop %si=0A> >> > +=C2=A0 pop %bx=0A> >> > +=C2=
=A0 xchgw %ax, -4(%bp) /* Recover the old AX and save the map entry for lat=
er */=0A> >> > +=C2=A0 =0A> >> > +=C2=A0 push %bp=0A> >> > +=C2=A0 /* Simul=
ate interrupt call: push flags and do a far call in order to set=0A> >> > +=
=C2=A0 =C2=A0 the stack the way the old handler expects it so that its iret=
 works */=0A> >> > +=C2=A0 push 6(%bp)=0A> >> > +=C2=A0 movw (%bp), %bp=C2=
=A0 /* Restore the caller BP (is this needed and/or sensible?) */=0A> >> > =
+=C2=A0 lcall *%cs:GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_oldhandl=
er)=0A> >> > +=C2=A0 pop %bp /* The pushed flags were removed by iret */=0A=
> >> > +=C2=A0 /* Set the saved flags to what the int13h handler returned *=
/=0A> >> > +=C2=A0 push %ax=0A> >> > +=C2=A0 pushf=0A> >> > +=C2=A0 pop %ax=
=0A> >> > +=C2=A0 movw %ax, 6(%bp)=0A> >> > +=C2=A0 pop %ax=0A> >> > +=0A> =
>> > +=C2=A0 /* Reverse map any returned drive number if the data returned =
includes it.=C2=A0 =0A> >> > +=C2=A0 =C2=A0 The only func that does this se=
ems to be origAH =3D 0x08, but many BIOS=0A> >> > +=C2=A0 =C2=A0 refs say r=
etDL =3D # of drives connected.=C2=A0 However, the GRUB Legacy code=0A> >> =
> +=C2=A0 =C2=A0 treats this as the _drive number_ and "undoes" the remappi=
ng.=C2=A0 Thus,=0A> >> > +=C2=A0 =C2=A0 this section has been disabled for =
testing if it's required */=0A> >> > +#=C2=A0 cmpb $0x08, -1(%bp) /* Caller=
's AH */=0A> >> > +#=C2=A0 jne 4f=0A> >> > +#=C2=A0 xchgw %ax, -4(%bp) /* M=
ap entry used */=0A> >> > +#=C2=A0 cmp %ah, %al=C2=A0 /* DRV=3DDST =3D> dri=
ve not remapped */=0A> >> > +#=C2=A0 je 4f=0A> >> > +#=C2=A0 mov %ah, %dl=
=C2=A0 /* Undo remap */=0A> >> > +=0A> >> > +4:mov %bp, %sp=0A> >> > +=C2=
=A0 pop %bp=0A> >> > +=C2=A0 iret=0A> >> > +/* This label MUST be at the en=
d of the copied block, since the installer code=0A> >> > +=C2=A0 reserves a=
dditional space for mappings at runtime and copies them over it */=0A> >> >=
 +.align 2=0A> >> > +VARIABLE(grub_drivemap_int13_mapstart)=0A> >> > +/* Co=
py stops here */=0A> >> > +.code32=0A> >> > +VARIABLE(grub_drivemap_int13_s=
ize)=0A> >> > +=C2=A0 .word GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13=
_size)=0A> >> > +=0A> >> > Index: conf/i386-pc.rmk=0A> >> > =3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0A> >> > --- conf/i386-pc.rmk=C2=A0=C2=
=A0=C2=A0 (revisi=C3=B3n: 1766)=0A> >> > +++ conf/i386-pc.rmk=C2=A0=C2=A0=
=C2=A0 (copia de trabajo)=0A> >> > @@ -158,7 +158,7 @@=0A> >> >=C2=A0 =C2=
=A0=C2=A0=C2=A0 vbe.mod vbetest.mod vbeinfo.mod video.mod gfxterm.mod \=0A>=
 >> >=C2=A0 =C2=A0=C2=A0=C2=A0 videotest.mod play.mod bitmap.mod tga.mod cp=
uid.mod serial.mod=C2=A0=C2=A0=C2=A0 \=0A> >> >=C2=A0 =C2=A0=C2=A0=C2=A0 at=
a.mod vga.mod memdisk.mod jpeg.mod png.mod pci.mod lspci.mod \=0A> >> > -=
=C2=A0=C2=A0=C2=A0 aout.mod _bsd.mod bsd.mod=0A> >> > +=C2=A0=C2=A0=C2=A0 a=
out.mod _bsd.mod bsd.mod drivemap.mod=0A> >> >=C2=A0 =0A> >> >=C2=A0 # For =
biosdisk.mod.=0A> >> >=C2=A0 biosdisk_mod_SOURCES =3D disk/i386/pc/biosdisk=
.c=0A> >> > @@ -325,4 +325,11 @@=0A> >> >=C2=A0 bsd_mod_CFLAGS =3D $(COMMON=
_CFLAGS)=0A> >> >=C2=A0 bsd_mod_LDFLAGS =3D $(COMMON_LDFLAGS)=0A> >> >=C2=
=A0 =0A> >> > +# For drivemap.mod.=0A> >> > +drivemap_mod_SOURCES =3D comma=
nds/i386/pc/drivemap.c \=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 commands/i386/pc/drivemap_int13h.S=
=0A> >> > +drivemap_mod_ASFLAGS =3D $(COMMON_ASFLAGS)=0A> >> > +drivemap_mo=
d_CFLAGS =3D $(COMMON_CFLAGS)=0A> >> > +drivemap_mod_LDFLAGS =3D $(COMMON_L=
DFLAGS)=0A> >> > +=0A> >> >=C2=A0 include $(srcdir)/conf/common.mk=0A> >> >=
 Index: include/grub/loader.h=0A> >> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=0A> >> > --- include/grub/loader.h=C2=A0=C2=A0=C2=A0 (revis=
i=C3=B3n: 1766)=0A> >> > +++ include/grub/loader.h=C2=A0=C2=A0=C2=A0 (copia=
 de trabajo)=0A> >> > @@ -37,6 +37,22 @@=0A> >> >=C2=A0 /* Unset current lo=
ader, if any.=C2=A0 */=0A> >> >=C2=A0 void EXPORT_FUNC(grub_loader_unset) (=
void);=0A> >> >=C2=A0 =0A> >> > +typedef struct hooklist_node *grub_preboot=
_hookid;=0A> >> > +=0A> >> > +/* Register a function to be called before th=
e boot hook.=C2=A0 Returns an id that=0A> >> > +=C2=A0 can be later used to=
 unregister the preboot (i.e. on module unload).=C2=A0 If=0A> >> > +=C2=A0 =
abort_on_error is set, the boot sequence will abort if any of the registere=
d=0A> >> > +=C2=A0 functions return anything else than GRUB_ERR_NONE.=0A> >=
> > +=C2=A0 On error, the return value will compare equal to 0 and the erro=
r information=0A> >> > +=C2=A0 will be available in errno and errmsg.=C2=A0=
 However, if the call is successful=0A> >> > +=C2=A0 those variables are _n=
ot_ modified. */=0A> >> =0A> >> No need to mention errmsg, it's internal to=
 GRUB.=C2=A0 As for errno (which=0A> >> is grub_errno, actually) it does no=
t need to be mentioned, otherwise=0A> >> we would have to do so everywhere.=
=C2=A0 Please capitalize HOOK and=0A> >> ABORT_ON_ERROR in the comments abo=
ve.=0A> > Done. "hook" removed because it referred to the loader module boo=
t=0A> > function.=0A> >> =0A> >> > +grub_preboot_hookid EXPORT_FUNC(grub_lo=
ader_register_preboot)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_e=
rr_t (*hook) (void), int abort_on_error);=0A> >> > +=0A> >> > +/* Unregiste=
r a preboot hook by the id returned by loader_register_preboot.=0A> >> > +=
=C2=A0 This functions becomes a no-op if no such function is registered */=
=0A> >> > +void EXPORT_FUNC(grub_loader_unregister_preboot) (grub_preboot_h=
ookid id);=0A> >> > +=0A> >> >=C2=A0 /* Call the boot hook in current loade=
r. This may or may not return,=0A> >> >=C2=A0 =C2=A0 depending on the setti=
ng by grub_loader_set.=C2=A0 */=0A> >> =0A> >> Nitpick: "loader.=C2=A0 This=
..."=0A> > Are you a bot? =C2=AC=C2=AC Corrected=0A> =0A> It would make lik=
e much simpler if I were ;-).=C2=A0 What makes you think=0A> so?=0AYour abi=
lity to spot these kind of smallish things, like the "deltion" word and the=
 lack of a double space. You even write normal text with double spaces!=0A=
=0A> =0A> >> >=C2=A0 grub_err_t EXPORT_FUNC(grub_loader_boot) (void);=0A> >=
> > Index: kern/loader.c=0A> >> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=0A> >> > --- kern/loader.c=C2=A0=C2=A0=C2=A0 (revisi=C3=B3n: 1=
766)=0A> >> > +++ kern/loader.c=C2=A0=C2=A0=C2=A0 (copia de trabajo)=0A> >>=
 > @@ -61,11 +61,82 @@=0A> >> >=C2=A0 =C2=A0 grub_loader_loaded =3D 0;=0A> =
>> >=C2=A0 }=0A> >> >=C2=A0 =0A> >> > +struct hooklist_node=0A> >> > +{=0A>=
 >> > +=C2=A0 grub_err_t (*hook) (void);=0A> >> > +=C2=A0 int abort_on_erro=
r;=0A> >> > +=C2=A0 struct hooklist_node *next;=0A> >> > +};=0A> >> > +=0A>=
 >> > +static struct hooklist_node *preboot_hooks =3D 0;=0A> >> > +=0A> >> =
> +grub_preboot_hookid=0A> >> > +grub_loader_register_preboot(grub_err_t (*=
hook) (void), int abort_on_error)=0A> >> > +{=0A> >> > +=C2=A0 if (!hook)=
=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_=
ERR_BAD_ARGUMENT, "preboot hook must not be NULL");=0A> >> > +=C2=A0 =C2=A0=
 =C2=A0 return 0;=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=C2=A0 grub_preboot_h=
ookid newentry =3D grub_malloc (sizeof (struct hooklist_node));=0A> >> =0A>=
 >> Mixed declarations/code.=0A> > Oops, sorry. I put most of my attention =
on drivemap.c (and even then=0A> > many comments slipped through). Correcte=
d.=0A> =0A> Please re-check them, I might have missed things this time...=
=0A> =0A> >> > +=C2=A0 if (!newentry)=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, "cannot alloc a ho=
okinfo structure");=0A> >> > +=C2=A0 =C2=A0 =C2=A0 return 0;=0A> >> > +=C2=
=A0 =C2=A0 }=0A> >> > +=C2=A0 else=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 newentry->hook =3D hook;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 n=
ewentry->abort_on_error =3D abort_on_error;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =
newentry->next =3D preboot_hooks;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 preboot_ho=
oks =3D newentry;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 return newentry;=0A> >> > =
+=C2=A0 =C2=A0 }=0A> >> > +}=0A> >> > +=0A> >> > +void=0A> >> > +grub_loade=
r_unregister_preboot(grub_preboot_hookid id)=0A> >> =0A> >> "preboot (grub"=
=0A> > Corrected on both functions ;)=0A> >> =0A> >> > +{=0A> >> > +=C2=A0 =
grub_preboot_hookid entry =3D 0;=0A> >> > +=C2=A0 grub_preboot_hookid searc=
h =3D preboot_hooks;=0A> >> > +=C2=A0 grub_preboot_hookid previous =3D 0;=
=0A> >> > +=0A> >> > +=C2=A0 if (0 =3D=3D id)=0A> >> > +=C2=A0 =C2=A0 retur=
n;=0A> >> =0A> >> ...=0A> > ... xD=0A> >> =0A> >> > +=C2=A0 while (search)=
=0A> >> > +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (search =3D=3D=
 id)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 entry =3D search;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 break;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=0A> >> > +=C2=A0 =C2=A0 =
=C2=A0 previous =3D search;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 search =3D searc=
h->next;=0A> >> > +=C2=A0 =C2=A0 }=0A> >> > +=C2=A0 if (entry) /* Found */=
=0A> >> =0A> >> ...=0A> > Comment removed, was unnecessary.=0A> >> =0A> >> =
> +=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (previous)=0A> >> > +=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 previous->next =3D entry->next;=0A> >> > +=C2=
=A0 =C2=A0 =C2=A0 else preboot_hooks =3D entry->next; /* Entry was head of =
list */=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_free (entry);=0A> >> > +=C2=A0 =
=C2=A0 }=0A> >> > +}=0A> >> > +=0A> >> >=C2=A0 grub_err_t=0A> >> >=C2=A0 gr=
ub_loader_boot (void)=0A> >> >=C2=A0 {=0A> >> >=C2=A0 =C2=A0 if (! grub_loa=
der_loaded)=0A> >> >=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_NO_KER=
NEL, "no loaded kernel");=0A> >> > +=C2=A0 =0A> >> > +=C2=A0 grub_preboot_h=
ookid entry =3D preboot_hooks;=0A> >> =0A> >> Mixed declarations/code.=0A> =
> Moved the whole line up.=0A> >> =0A> >> > +=C2=A0 while (entry)=0A> >> > =
+=C2=A0 =C2=A0 {=0A> >> > +=C2=A0 =C2=A0 =C2=A0 grub_err_t possible_error =
=3D entry->hook();=0A> >> > +=C2=A0 =C2=A0 =C2=A0 if (possible_error !=3D G=
RUB_ERR_NONE && entry->abort_on_error)=0A> >> > +=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 return possible_error;=0A> >> > +=C2=A0 =C2=A0 =C2=A0 entry =3D entry->=
next;=0A> >> > +=C2=A0 =C2=A0 }=0A> >> >=C2=A0 =0A> >> >=C2=A0 =C2=A0 if (g=
rub_loader_noreturn)=0A> >> >=C2=A0 =C2=A0 =C2=A0 grub_machine_fini ();=0A>=
 =0A> =0A> =0A> _______________________________________________=0A> Grub-de=
vel mailing list=0A> Grub-devel@gnu.org=0A> http://lists.gnu.org/mailman/li=
stinfo/grub-devel=0A=0AEl mar, 05-08-2008 a las 13:28 +0200, Marco Gerards =
escribi=C3=B3:=0A> Hi,=0A> =0A> Javier Mart=C3=ADn <lordhabbit@gmail.com> w=
rites:=0A> =0A> >> > There is, however, one point in which I keep my object=
ion: comparisons=0A> >> > between a variable and a constant should be of th=
e form CONSTANT =3D=3D=0A> >> > variable and not in the reverse order, sinc=
e an erroneous but quite=0A> >> > possible change of =3D=3D for =3D results=
 in a compile-time error instead of a=0A> >> > _extremely_ difficult to tra=
ce runtime bug. Such kind of bugs are quite=0A> >> > excruciating to find i=
n userspace applications within an IDE, so I can't=0A> >> > even consider t=
he pain to debug them in a bootloader.=0A> >> =0A> >> I understand your con=
cern, nevertheless, can you please change it?=0A> > You understand my conce=
rn, but seemingly do not understand that in order=0A> > to conform to the H=
oly Coding Style you are asking me to write code that=0A> > can become bugg=
y (and with a very hard to trace bug) with a simple=0A> > deltion! (point: =
did you notice that last word _without_ a spelling=0A> > checker? Now try t=
o do so in a multithousand-line program).=0A> =0A> BTW, your patch still co=
ntains this, can you please change it before I=0A> go over it again?=0A> =
=0A> I know people who claim that this code will become buggy because we=0A=
> write it in C.=C2=A0 Should we start accepting patches to rewrite GRUB in=
=0A> Haskell or whatever? :-)=0AWhat about Ada? The stock GCC has Ada suppo=
rt ^^=0A> =0A> Really, as a maintainer I should set some standards and stic=
k to it.=0A> Of course not everyone will like me and sometimes I have to ac=
t like a=0A> jerk.=C2=A0 But I rather be a jerk, than committing code that =
do not meet=0A> my expectations.=C2=A0 But please understand, this contribu=
tion is highly=0A> appreciated.=C2=A0 However, we want to have something ma=
intainable for the=0A> far future as well :-)=0AI understand these kind of =
concerns, particularly seeing how GRUB Legacy=0Aended - tangled, unscalable=
 spaghetti code. You're not a jerk, just a=0Abit obsessive, but that's fine=
 when trying to handle herds of us=0Aall-important devs which think all we =
do is The Right Thing (tm) and=0Aothers are heretics to The Truth.=0A> =0A>=
 --=0A> Marco=0A> =0A> =0A> =0A> __________________________________________=
_____=0A> Grub-devel mailing list=0A> Grub-devel@gnu.org=0A> http://lists.g=
nu.org/mailman/listinfo/grub-devel=0A=0AOk, so here is the new version of t=
he patch, with a new drivemap.h=0Aheader and the =3D=3D arguments put in th=
e Holy Ordering ^^. I hope I didn't=0Aforget anything this time. Here is th=
e new CL entry:=0A=0A=EF=BB=BF=EF=BB=BF2008-08-XX=C2=A0 Javier Martin=C2=A0=
 <lordhabbit@gmail.com>=0A=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* command=
s/i386/pc/drivemap.c: New file.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 * commands/i3=
86/pc/drivemap_int13h.S: New file.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF*=
 conf/i386-pc.rmk (pkglib_MODULES): Added drivemap.mod.=0A=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 (drivemap_mod_SOURCES): New variable.=0A=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 (drivemap_mod_ASFLAGS): Likewise.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=
=BF(drivemap_mod_CFLAGS): Likewise.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF=
(drivemap_mod_LDFLAGS): Likewise.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* =
include/grub/loader.h (grub_loader_register_preboot): New=0A=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 function prototype.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_loade=
r_unregister_preboot): Likewise.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_preboo=
t_hookid): New typedef.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =EF=BB=BF* kern/loade=
r.c =EF=BB=BF(grub_loader_register_preboot): New function.=0A=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 (grub_loader_unregister_preboot): Likewise.=0A=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 (preboot_hooks): New variable.=0A=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
(grub_loader_boot): Call the list of preboot-hooks before the=0A=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 actual loader.=0A=0ABy the way, is there anything I can d=
o to make `svn up' updates less=0Atraumatic? I don't want to search each "C=
" file for "<<<<<< mine" lines=0Aand correct them: is there any tool to do =
this with a workflow not=0Aunlike that of Gentoo's `etc-update'?=0A=0AHabbi=
t=0A=0A=0A=0A      Add more friends to your messenger and enjoy! Go to http=
://in.messenger.yahoo.com/invite/
--0-1133575639-1218033794=:55348
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><P>Hi,</P>=0A<P>&nbsp;</P>=0A<P>Could you let all know how to use your=
 drivemap command.Is it similar to the map command in legacy grub.</P>=0A<P=
>&nbsp;</P>=0A<P>drivemap (hd0) (hd1)</P>=0A<P>drivemap (hd1) (hd0)</P>=0A<=
P>&nbsp;</P>=0A<P>with the grub.cfg to be </P>=0A<P>&nbsp;</P>=0A<P>menuent=
ry "Linux" {</P>=0A<P>linux ....</P>=0A<P>initrd ...</P>=0A<P>}</P>=0A<P>&n=
bsp;</P>=0A<P>menuentry "Windows" {</P>=0A<P>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp=
;&nbsp; set root=3D(hd1,1)</P>=0A<P>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; c=
hainloader +1</P>=0A<P>}</P>=0A<P>&nbsp;</P>=0A<DIV>Viswesh<BR></DIV>=0A<DI=
V style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif"><BR>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">----- Original Message ----<BR>From: Javier Mart=C3=ADn &lt;lordhabbit@gm=
ail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.org&gt;<BR>=
Sent: Tuesday, 5 August, 2008 10:09:41 PM<BR>Subject: Re: [PATCH] Drivemap =
module<BR><BR>Ok, I will reply to your last three messages on a single post=
:<BR>Hi there!<BR><BR>=EF=BB=BFEl mar, 05-08-2008 a las 13:31 +0200, Marco =
Gerards escribi=C3=B3: <BR>&gt; Hi,<BR>&gt; <BR>&gt; Javier Mart=C3=ADn &lt=
;<A href=3D"mailto:lordhabbit@gmail.com" ymailto=3D"mailto:lordhabbit@gmail=
.com">lordhabbit@gmail.com</A>&gt; writes:<BR>&gt; <BR>&gt; &gt;&gt; Anyway=
, since "they" are more likely to maintain the code in <BR>&gt; &gt;&gt; th=
e long run than you, in general, the question is whether <BR>&gt; &gt;&gt; =
the code is more likely to become buggy by their hacking on <BR>&gt; &gt;&g=
t; it, if it follows project coding style or someone else's <BR>&gt; &gt;&g=
t; (your) "safer"
 coding style.&nbsp; Likely it's safer if using a <BR>&gt; &gt;&gt; consist=
ent programming style.&nbsp; Although I personally don't <BR>&gt; &gt;&gt; =
see that it's very helpful to have a style that makes things <BR>&gt; &gt;&=
gt; down to the order of "=3D=3D" arguments be consistent within the <BR>&g=
t; &gt;&gt; project; haphazard only slows reading the tiniest bit, and I <B=
R>&gt; &gt;&gt; don't think it makes a different what order the arguments a=
re...<BR>&gt; &gt; =EF=BB=BF<BR>&gt; &gt; Hmm... I was partially expecting =
a flamefest to start. Pity ^^<BR>&gt; &gt; Well, let's spill a little napal=
m: the GNU style bracing is extremely<BR>&gt; &gt; silly!! Why the hell are=
 the "if" and "else" blocks indented differently<BR>&gt; &gt; in this examp=
le?<BR>&gt; &gt;&nbsp; if (condition)<BR>&gt; &gt;&nbsp; &nbsp; return 0;<B=
R>&gt; &gt;&nbsp; else<BR>&gt; &gt;&nbsp; &nbsp; {<BR>&gt; &gt;&nbsp; &nbsp=
; &nbsp; return -1;<BR>&gt; &gt;&nbsp; &nbsp; }<BR>&gt; &gt; Nah, I'm not
 really bringing that issue, I was just joking, and in fact<BR>&gt; &gt; I'=
m reconsidering my objections to the operator=3D=3D arguments order rule,<B=
R>&gt; &gt; even though I still consider my style safer and more sensible. =
If<BR>&gt; &gt; someone else wants to express their opinion on that issue, =
do it fast<BR>&gt; &gt; before I completely submit to Master Marco's will :=
D<BR>&gt; <BR>&gt; Please don't be sarcastic, start flame wars or call name=
s.&nbsp; It will not<BR>&gt; help anyone.<BR><BR>Ok, sorry, picturing you a=
s a whip-cracking dominatrix was really not proper ^^. I was just joking ab=
out how fast can flamewars be started.<BR><BR>&gt; <BR>&gt; --<BR>&gt; Marc=
o<BR>&gt; <BR>&gt; <BR>&gt; <BR>&gt; ______________________________________=
_________<BR>&gt; Grub-devel mailing list<BR>&gt; <A href=3D"mailto:Grub-de=
vel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><B=
R>&gt; <A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel"
 target=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR>=
=EF=BB=BF<BR>El mar, 05-08-2008 a las 13:23 +0200, Marco Gerards escribi=C3=
=B3:<BR>&gt; Hi Javier,<BR>&gt; <BR>&gt; Javier Mart=C3=ADn &lt;<A href=3D"=
mailto:lordhabbit@gmail.com" ymailto=3D"mailto:lordhabbit@gmail.com">lordha=
bbit@gmail.com</A>&gt; writes:<BR>&gt; <BR>&gt; &gt; El lun, 04-08-2008 a l=
as 22:51 +0200, Marco Gerards escribi=C3=B3:<BR>&gt; &gt;&gt; Javier Mart=
=C3=ADn &lt;<A href=3D"mailto:lordhabbit@gmail.com" ymailto=3D"mailto:lordh=
abbit@gmail.com">lordhabbit@gmail.com</A>&gt; writes:<BR>&gt; &gt;&gt; <BR>=
&gt; &gt;&gt; &gt; After your latest replay, I "reevaluated" my stubbornnes=
s WRT some of<BR>&gt; &gt;&gt; &gt; your advices, and I've changed a few th=
ings:<BR>&gt; &gt;&gt; &gt;<BR>&gt; &gt;&gt; &gt; - Variables are now decla=
red (and, if possible, initialized) before<BR>&gt; &gt;&gt; &gt; preconditi=
on checks, even simple ones. The install_int13_handler<BR>&gt; &gt;&gt; &gt=
; function has not been
 modified, however, since I find it a bit<BR>&gt; &gt;&gt; &gt; nonsensical=
 to put bunch of declarations without an obvious meaning just<BR>&gt; &gt;&=
gt; &gt; after the "else" line:<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; g=
rub_uint32_t *ivtslot;<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_uint1=
6_t *bpa_freekb;<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_size_t tota=
l_size;<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_uint16_t payload_siz=
ekb;<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_uint8_t *handler_base;<=
BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; int13map_node_t *handler_map;<BR>=
&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_uint32_t ivtentry;<BR>&gt; &gt;=
&gt; <BR>&gt; &gt;&gt; Please understand me correctly.&nbsp; Code just has =
to be written according<BR>&gt; &gt;&gt; to our coding standards before it =
can and will be included.&nbsp; We can<BR>&gt; &gt;&gt; discuss things endl=
essly but we will simply stick to the GNU Coding<BR>&gt; &gt;&gt;
 Standards as you might expect.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; I hope y=
ou can appreciate that all code of GRUB has the same coding<BR>&gt; &gt;&gt=
; style, if you like this style or not.<BR>&gt; &gt; Big sigh. Function mod=
ified to conform to your preciousss coding style.<BR>&gt; &gt; I might look=
 a bit childish or arrogant saying this, but what is the<BR>&gt; &gt; point=
 upholding a coding style that, no matter how consistent it is,<BR>&gt; &gt=
; hinders readability. With so much local variables, they are hard to keep<=
BR>&gt; &gt; track of no matter the coding style, but with the old ("mixed,=
 heretic")<BR>&gt; &gt; style there was not need for a comment before each =
declaration: they<BR>&gt; &gt; were declared and used when needed instead o=
f at the start of a block,<BR>&gt; &gt; because that function is inherently=
 linear, not block-structured.<BR>&gt; <BR>&gt; In your opinion it is not a=
 good coding style.&nbsp; I just avoid<BR>&gt; discussions about it
 because such discussions just waste my time.<BR>&gt; Even if you are able =
to convince me, GRUB is a GNU project and will<BR>&gt; remain to use the GC=
S.<BR><BR>Which is fine, but the order of the arguments to =3D=3D is specif=
ied nowhere in the GCS: the order you defend only appears in examples less =
than five times. Thus, your insistence is a matter of internal consistence =
within GRUB and is only based on examples in the GCS. Additionally, your pr=
evious suggestion to change checks line "entries =3D=3D 0 " to "!entries" a=
re _against_ the examples of the GCS, even for pointers.<BR><BR>Then, given=
 that the _examples_ in the GCS are non-authoritative, I was advocating a s=
imple change for better resilience against future changes. You want to keep=
 consistency with the current sources, and that I understand, so I will per=
form the required trivial changes in my code to use the style used in other=
 GRUB code, but I still think it is worse and more error-prone.<BR><BR>&gt;
 <BR>&gt; <BR>&gt; &gt;&gt; &gt; - Only one declaration per line: even thou=
gh C is a bit absurd in not<BR>&gt; &gt;&gt; &gt; recognizing T* as a first=
 class type and instead thinking of * as a<BR>&gt; &gt;&gt; &gt; qualifier =
to the variable name; and even though my code does not incur<BR>&gt; &gt;&g=
t; &gt; into such ambiguities.<BR>&gt; &gt;&gt; &gt; - Comments moved as yo=
u required, reworded as needed<BR>&gt; &gt;&gt; &gt; - Extensive printf sho=
wing quasi-help in the "show" mode trimmed down to<BR>&gt; &gt;&gt; &gt; ju=
st the first sentence.<BR>&gt; &gt;&gt; &gt; - Internal helper functions no=
w use the standard error handling, i.e.<BR>&gt; &gt;&gt; &gt; return grub_e=
rror (err, fmt, ...)<BR>&gt; &gt;&gt; &gt; - Comment about the strange "voi=
d" type instead of "void*" rephrased to<BR>&gt; &gt;&gt; &gt; be clearer<BR=
>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Thanks a lot!<BR>&gt; &gt;&gt; <BR>&gt; &g=
t;&gt; &gt; There is, however, one point in which I keep my
 objection: comparisons<BR>&gt; &gt;&gt; &gt; between a variable and a cons=
tant should be of the form CONSTANT =3D=3D<BR>&gt; &gt;&gt; &gt; variable a=
nd not in the reverse order, since an erroneous but quite<BR>&gt; &gt;&gt; =
&gt; possible change of =3D=3D for =3D results in a compile-time error inst=
ead of a<BR>&gt; &gt;&gt; &gt; _extremely_ difficult to trace runtime bug. =
Such kind of bugs are quite<BR>&gt; &gt;&gt; &gt; excruciating to find in u=
serspace applications within an IDE, so I can't<BR>&gt; &gt;&gt; &gt; even =
consider the pain to debug them in a bootloader.<BR>&gt; &gt;&gt; <BR>&gt; =
&gt;&gt; I understand your concern, nevertheless, can you please change it?=
<BR>&gt; &gt; You understand my concern, but seemingly do not understand th=
at in order<BR>&gt; &gt; to conform to the Holy Coding Style you are asking=
 me to write code that<BR>&gt; &gt; can become buggy (and with a very hard =
to trace bug) with a simple<BR>&gt; &gt; deltion! (point: did you notice th=
at
 last word _without_ a spelling<BR>&gt; &gt; checker? Now try to do so in a=
 multithousand-line program).<BR>&gt; <BR>&gt; Yes, I did notice it immedia=
tely.<BR>&gt; <BR>&gt; The coding style is not holy in any way.&nbsp; Every=
one has its own coding<BR>&gt; style.&nbsp; You must understand I do not wa=
nt to fully discuss it every<BR>&gt; time someone sends in a patch, especia=
lly since it will not change<BR>&gt; anyways.<BR><BR>By the way, I just not=
iced that you write _normal_ text with two spaces after a dot, just like co=
mments in the code! o_O<BR>&gt; <BR>&gt; &gt; While tools like `svn diff' c=
an help in these kind of problems, their<BR>&gt; &gt; utility is greatly di=
minished if the offending change is part of a<BR>&gt; &gt; multi-line chang=
e. Besides, sometimes checks like "if (a=3Db)", or more<BR>&gt; &gt; freque=
ntly "if (a=3Df())" are intentionally used in C, so the error might<BR>&gt;=
 &gt; become even more difficult to spot and correct. I ask for a
 deep<BR>&gt; &gt; reflection on this issue: =EF=BB=BFmaybe I'm dead wrong =
and an arrogant brat in<BR>&gt; &gt; my attempt to tackle the Holy GNU Codi=
ng Standards, but I'd like to ask<BR>&gt; &gt; input from more people on th=
is.<BR>&gt; <BR>&gt; I will refuse patches with "if (a =3D f())", if that m=
akes you sleep<BR>&gt; better ;-)<BR>In fact the GCS discourages that use, =
but allows the same in loop checks, particularly "while" loops.<BR>&gt;&nbs=
p; <BR>&gt; &gt;&gt; &gt; WRT accepting raw BIOS disk numbers, I agree with=
 you in principle, but<BR>&gt; &gt;&gt; &gt; I'm keeping the functionality =
for now, since I don't quite like the<BR>&gt; &gt;&gt; &gt; "drivemap (hd0)=
 (hd1)" syntax - which device is which?. I'd rather have<BR>&gt; &gt;&gt; &=
gt; something akin to "drivemap (hd0) (bios:hd1)", but I want to hear the<B=
R>&gt; &gt;&gt; &gt; opinions of people in this list.<BR>&gt; &gt;&gt; <BR>=
&gt; &gt;&gt; I personally do not care a lot if BIOS disk numbers are
 used.<BR>&gt; &gt;&gt; Although I do not see why it is useful.<BR>&gt; &gt=
;&gt; <BR>&gt; &gt;&gt; As for the syntax, I would prefer something more GR=
UB2ish, like:<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; map --bios=3D(hd0) --os=3D=
(hd1)<BR>&gt; &gt; I agree. What about "grub" for the source drive instead =
of "os", with<BR>&gt; &gt; "bios" being the target drive? I mean:<BR>&gt; &=
gt; &nbsp;&nbsp;&nbsp; drivemap --grub=3D(hd1) --bios=3D(hd0)<BR>&gt; &gt; =
Would map 0x80 in the BIOS to grub's (hd1) drive which will most likely<BR>=
&gt; &gt; be BIOS drive 0x81.<BR>&gt; <BR>&gt; It will not change the funct=
ionality which GRUB is active.&nbsp; But it<BR>&gt; will change it for the =
OS that is loaded.&nbsp; So I do not think --grub=3D<BR>&gt; is a good idea=
 because of this.&nbsp; As for GRUB Legacy, it confused a lot<BR>&gt; of pe=
ople, so making people explicitly say that it is changed for the<BR>&gt; OS=
, this confusion might go away :-)<BR>&gt; <BR>&gt; &gt; However, I prefer =
not
 to change it right now. Maybe when there are no<BR>&gt; &gt; other issues =
WRT to this patch we can set on to tackle this one.<BR>&gt; <BR>&gt; So fir=
st I'll review this patch, then you will send in a new one?<BR><BR>Of cours=
e. I meant that I prefer to smash all "syntactic" changes in the patch befo=
re introducing a functionality change that could lead to new syntactic issu=
es.<BR>&gt;&nbsp; <BR>&gt; &gt;&gt; Or so, perhaps the long argument names =
can be chosen in a more clever<BR>&gt; &gt;&gt; way :-)<BR>&gt; &gt;&gt; &g=
t; The new version of the patch is attached, and here is my suggested CLog:=
<BR>&gt; &gt;&gt; &gt;<BR>&gt; &gt;&gt; &gt; 2008-08-XX&nbsp; Javier Martin=
&nbsp; &lt;<A href=3D"mailto:lordhabbit@gmail.com" ymailto=3D"mailto:lordha=
bbit@gmail.com">lordhabbit@gmail.com</A>&gt;<BR>&gt; &gt;&gt; <BR>&gt; &gt;=
&gt; (newline)<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; =
&nbsp; =EF=BB=BF* commands/i386/pc/drivemap.c : New file.<BR>&gt; &gt;&gt;
 &gt;&nbsp; &nbsp; &nbsp; &nbsp; * commands/i386/pc/drivemap_int13h.S : New=
 file.<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* conf/i38=
6-pc.rmk (pkglib_MODULES) : Added drivemap.mod<BR>&gt; &gt;&gt; &gt;&nbsp; =
&nbsp; &nbsp; &nbsp; (drivemap_mod_SOURCES) : New variable<BR>&gt; &gt;&gt;=
 &gt;&nbsp; &nbsp; &nbsp; &nbsp; (drivemap_mod_ASFLAGS) : Likewise<BR>&gt; =
&gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF(drivemap_mod_CFLAGS) : L=
ikewise<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF(drivemap=
_mod_LDFLAGS) : Likewise<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =
=EF=BB=BF* include/grub/loader.h (grub_loader_register_preboot) : New<BR>&g=
t; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; function prototype. Register a =
new pre-boot handler<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; No need how the cha=
nge is used or why it was added.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt;&nb=
sp; &nbsp; &nbsp; &nbsp; (grub_loader_unregister_preboot) : Likewise. Unreg=
ister
 handler<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Same here.<BR>&gt; &gt;&gt; <BR=
>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; (grub_preboot_hookid) : New =
typedef. Registered hook "handle"<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Same h=
ere.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=
=BB=BF* kern/loader.c =EF=BB=BF(grub_loader_register_preboot) : New functio=
n.<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; (grub_loader_unregister=
_preboot) : Likewise.<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; (pre=
boot_hooks) : New variable. Linked list of preboot hooks<BR>&gt; &gt;&gt; <=
BR>&gt; &gt;&gt; Same here.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt;&nbsp; &=
nbsp; &nbsp; &nbsp; (grub_loader_boot) : Call the list of preboot-hooks bef=
ore the<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; actual loader<BR>&=
gt; &gt;&gt; <BR>&gt; &gt;&gt; What's the `=EF=BB=BF'?<BR>&gt; &gt; The wha=
t? o_O<BR>&gt; <BR>&gt; I see some weird character in your text.&nbsp; My f=
ont shows
 it as a block<BR>&gt; before every `*'.<BR>I see nothing: "What's the `'?"=
. Maybe it's some kind of tab?<BR>&gt; <BR>&gt; &gt;&gt; Please do not add =
a space before the ":" <BR>&gt; &gt; Ok, everything corrected. New CL entry=
:<BR>&gt; &gt;<BR>&gt; &gt; =EF=BB=BF2008-08-XX&nbsp; Javier Martin&nbsp; &=
lt;<A href=3D"mailto:lordhabbit@gmail.com" ymailto=3D"mailto:lordhabbit@gma=
il.com">lordhabbit@gmail.com</A>&gt;<BR>&gt; &gt;<BR>&gt; &gt;&nbsp; &nbsp;=
 &nbsp; &nbsp; =EF=BB=BF* commands/i386/pc/drivemap.c: New file.<BR>&gt; &g=
t;&nbsp; &nbsp; &nbsp; &nbsp; * commands/i386/pc/drivemap_int13h.S: New fil=
e.<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* conf/i386-pc.rmk (pkg=
lib_MODULES): Added drivemap.mod<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; (d=
rivemap_mod_SOURCES): New variable<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =
(drivemap_mod_ASFLAGS): Likewise<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =
=EF=BB=BF(drivemap_mod_CFLAGS): Likewise<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &=
nbsp;
 =EF=BB=BF(drivemap_mod_LDFLAGS): Likewise<BR>&gt; &gt;&nbsp; &nbsp; &nbsp;=
 &nbsp; =EF=BB=BF* include/grub/loader.h (grub_loader_register_preboot): Ne=
w<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; function prototype.<BR>&gt; &gt;&=
nbsp; &nbsp; &nbsp; &nbsp; (grub_loader_unregister_preboot): Likewise.<BR>&=
gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; (grub_preboot_hookid): New typedef.<BR>=
&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* kern/loader.c =EF=BB=BF(gru=
b_loader_register_preboot): New function.<BR>&gt; &gt;&nbsp; &nbsp; &nbsp; =
&nbsp; (grub_loader_unregister_preboot): Likewise.<BR>&gt; &gt;&nbsp; &nbsp=
; &nbsp; &nbsp; (preboot_hooks): New variable.<BR>&gt; &gt;&nbsp; &nbsp; &n=
bsp; &nbsp; (grub_loader_boot): Call the list of preboot-hooks before the<B=
R>&gt; &gt;&nbsp; &nbsp; &nbsp; &nbsp; actual loader<BR>&gt; <BR>&gt; Pleas=
e add a `.' after "New variable" and "Likewise", same for the<BR>&gt; third=
 and the last sentence.&nbsp; Sometimes you did it right :-).<BR>&gt; <BR>D=
one. New CL entry
 will go at the end of this neverending post.<BR><BR>&gt; <BR>&gt; &gt;&gt;=
 Some comments can be found below.&nbsp; Can you please fix the code mentio=
n<BR>&gt; &gt;&gt; in the review and similar code?&nbsp; I really want the =
code to be just<BR>&gt; &gt;&gt; like any other GRUB code.&nbsp; Please und=
erstand that we have to maintain<BR>&gt; &gt;&gt; this in the future.&nbsp;=
 If everyone would use his own codingstyle, GRUB<BR>&gt; &gt;&gt; would bec=
ome unmaintainable.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; Index: commands=
/i386/pc/drivemap.c<BR>&gt; &gt;&gt; &gt; =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D<BR>&gt; &gt;&gt; &gt; --- commands/i386/pc/drivemap.c&nb=
sp;&nbsp;&nbsp; (revisi=C3=B3n: 0)<BR>&gt; &gt;&gt; &gt; +++ commands/i386/=
pc/drivemap.c&nbsp;&nbsp;&nbsp; (revisi=C3=B3n: 0)<BR>&gt; &gt;&gt; &gt; @@=
 -0,0 +1,417 @@<BR>&gt; &gt;&gt; &gt; +/* drivemap.c - command to manage th=
e BIOS drive mappings.&nbsp; */<BR>&gt; &gt;&gt; &gt;
 +/*<BR>&gt; &gt;&gt; &gt; + *&nbsp; GRUB&nbsp; --&nbsp; GRand Unified Boot=
loader<BR>&gt; &gt;&gt; &gt; + *&nbsp; Copyright (C) 2008&nbsp; Free Softwa=
re Foundation, Inc.<BR>&gt; &gt;&gt; &gt; + *<BR>&gt; &gt;&gt; &gt; + *&nbs=
p; GRUB is free software: you can redistribute it and/or modify<BR>&gt; &gt=
;&gt; &gt; + *&nbsp; it under the terms of the GNU General Public License a=
s published by<BR>&gt; &gt;&gt; &gt; + *&nbsp; the Free Software Foundation=
, either version 3 of the License, or<BR>&gt; &gt;&gt; &gt; + *&nbsp; (at y=
our option) any later version.<BR>&gt; &gt;&gt; &gt; + *<BR>&gt; &gt;&gt; &=
gt; + *&nbsp; GRUB is distributed in the hope that it will be useful,<BR>&g=
t; &gt;&gt; &gt; + *&nbsp; but WITHOUT ANY WARRANTY; without even the impli=
ed warranty of<BR>&gt; &gt;&gt; &gt; + *&nbsp; MERCHANTABILITY or FITNESS F=
OR A PARTICULAR PURPOSE.&nbsp; See the<BR>&gt; &gt;&gt; &gt; + *&nbsp; GNU =
General Public License for more details.<BR>&gt; &gt;&gt; &gt; +
 *<BR>&gt; &gt;&gt; &gt; + *&nbsp; You should have received a copy of the G=
NU General Public License<BR>&gt; &gt;&gt; &gt; + *&nbsp; along with GRUB.&=
nbsp; If not, see &lt;<A href=3D"http://www.gnu.org/licenses/" target=3D_bl=
ank>http://www.gnu.org/licenses/</A>&gt;.<BR>&gt; &gt;&gt; &gt; + */<BR>&gt=
; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +#include &lt;grub/normal.h&gt;<BR>=
&gt; &gt;&gt; &gt; +#include &lt;grub/dl.h&gt;<BR>&gt; &gt;&gt; &gt; +#incl=
ude &lt;grub/mm.h&gt;<BR>&gt; &gt;&gt; &gt; +#include &lt;grub/misc.h&gt;<B=
R>&gt; &gt;&gt; &gt; +#include &lt;grub/disk.h&gt;<BR>&gt; &gt;&gt; &gt; +#=
include &lt;grub/loader.h&gt;<BR>&gt; &gt;&gt; &gt; +#include &lt;grub/mach=
ine/loader.h&gt;<BR>&gt; &gt;&gt; &gt; +#include &lt;grub/machine/biosdisk.=
h&gt;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +#define MODNAME "drive=
map"<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +static const struct gru=
b_arg_option options[] =3D {<BR>&gt; &gt;&gt; &gt; +&nbsp; {"list", 'l',
 0, "show the current mappings", 0, 0},<BR>&gt; &gt;&gt; &gt; +&nbsp; {"res=
et", 'r', 0, "reset all mappings to the default values", 0, 0},<BR>&gt; &gt=
;&gt; &gt; +&nbsp; {0, 0, 0, 0, 0, 0}<BR>&gt; &gt;&gt; &gt; +};<BR>&gt; &gt=
;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* Syms/vars/funcs exported from drivem=
ap_int13h.S - start.&nbsp; */<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt;=
 +/* Realmode far ptr =3D 2 * 16b */<BR>&gt; &gt;&gt; &gt; +extern grub_uin=
t32_t grub_drivemap_int13_oldhandler;<BR>&gt; &gt;&gt; &gt; +/* Size of the=
 section to be copied */<BR>&gt; &gt;&gt; &gt; +extern grub_uint16_t grub_d=
rivemap_int13_size;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* This =
type is used for imported assembly labels, takes no storage and is only<BR>=
&gt; &gt;&gt; &gt; +&nbsp; used to take the symbol address with &amp;label.=
&nbsp; Do NOT put void* here.&nbsp; */<BR>&gt; &gt;&gt; &gt; +typedef void =
grub_symbol_t;<BR>&gt; &gt;&gt; &gt; +extern grub_symbol_t
 grub_drivemap_int13_handler_base;<BR>&gt; &gt;&gt; &gt; +extern grub_symbo=
l_t grub_drivemap_int13_mapstart;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; =
&gt; +void grub_drivemap_int13_handler (void);<BR>&gt; &gt;&gt; <BR>&gt; &g=
t;&gt; The lines above belong in a header file.<BR>&gt; &gt; True, but they=
 are used in a single file in the whole project and thus I<BR>&gt; &gt; see=
 it pointless to extract an unneeded header, which would become one<BR>&gt;=
 &gt; more SVN object to track. However, if you insist I will split the hea=
der<BR>&gt; &gt; file at once. In particular, I think the grub_symbol_t typ=
edef should go<BR>&gt; &gt; into the "standard" GRUB headers somehow (but n=
ot in symbol.h, which is<BR>&gt; &gt; included from assembly files).<BR>&gt=
; <BR>&gt; Please do so.<BR>&gt; <BR>&gt; Other people might want to commen=
t on the symbol change.&nbsp; They will<BR>&gt; most likely miss it if we k=
eep discussing it here ;-).&nbsp; Can you please<BR>&gt; send that
 in as a separate change to give other the opportunity to<BR>&gt; react on =
it?<BR>Ok, so in a first stage I will put the discussed block in a drivemap=
.h file in include/, then when that's committed start a discussion about mo=
ving grub_symbol_t from drivemap.h to another header file.<BR>&gt; <BR>&gt;=
 &gt;&gt; &gt; +/* Syms/vars/funcs exported from drivemap_int13h.S - end.&n=
bsp; */<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &g=
t; +static grub_preboot_hookid insthandler_hook;<BR>&gt; &gt;&gt; &gt; +<BR=
>&gt; &gt;&gt; &gt; +typedef struct drivemap_node<BR>&gt; &gt;&gt; &gt; +{<=
BR>&gt; &gt;&gt; &gt; +&nbsp; grub_uint8_t newdrive;<BR>&gt; &gt;&gt; &gt; =
+&nbsp; grub_uint8_t redirto;<BR>&gt; &gt;&gt; &gt; +&nbsp; struct drivemap=
_node *next;<BR>&gt; &gt;&gt; &gt; +} drivemap_node_t;<BR>&gt; &gt;&gt; &gt=
; +<BR>&gt; &gt;&gt; &gt; +static drivemap_node_t *drivemap =3D 0;<BR>&gt; =
&gt;&gt; <BR>&gt; &gt;&gt; No need to set this to zero.<BR>&gt; &gt;
 Yes, you said so already, but I wanted to make the initial state very<BR>&=
gt; &gt; explicit to a future developer, since that variable is checked aga=
inst<BR>&gt; &gt; zero in several points. Given that the added source size =
is four bytes<BR>&gt; &gt; and the added binary size is _zero_, is all the =
fuss really necessary?<BR>&gt; &gt; Notice that I changed the other variabl=
e in which you pointed out this<BR>&gt; &gt; issue, because it is not check=
ed against zero anywhere.<BR>&gt; <BR>&gt; Please do so anyways.<BR>&gt; <B=
R>&gt; &gt;&gt; &gt; +static grub_err_t install_int13_handler (void);<BR>&g=
t; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* Puts the specified mapping int=
o the table, replacing an existing mapping<BR>&gt; &gt;&gt; &gt; +&nbsp; fo=
r newdrive or adding a new one if required.&nbsp; */<BR>&gt; &gt;&gt; &gt; =
+static grub_err_t<BR>&gt; &gt;&gt; &gt; +drivemap_set (grub_uint8_t newdri=
ve, grub_uint8_t redirto)<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt;
 <BR>&gt; &gt;&gt; Please do not add a newline here.<BR>&gt; &gt; Oops, sor=
ry. I forgot to remove it when moving the comment<BR>&gt; <BR>&gt; :-)<BR>&=
gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; drivemap_node_t *mapping =3D 0;<BR>&gt; =
&gt;&gt; &gt; +&nbsp; drivemap_node_t *search =3D drivemap;<BR>&gt; &gt;&gt=
; &gt; +&nbsp; while (search)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt=
; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (search-&gt;newdrive =3D=3D newdri=
ve)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &=
gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; mapping =3D search;<BR>&gt; &gt;&gt=
; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; break;<BR>&gt; &gt;&gt; &gt; +&n=
bsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; sea=
rch =3D search-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt=
;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; /=
* Check for pre-existing mappings to modify before creating a new one.&nbsp=
;
 */<BR>&gt; &gt;&gt; &gt; +&nbsp; if (mapping)<BR>&gt; &gt;&gt; &gt; +&nbsp=
; &nbsp; mapping-&gt;redirto =3D redirto;<BR>&gt; &gt;&gt; &gt; +&nbsp; els=
e <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nb=
sp; &nbsp; mapping =3D grub_malloc (sizeof (drivemap_node_t));<BR>&gt; &gt;=
&gt; &gt; +&nbsp; &nbsp; &nbsp; if (!mapping)<BR>&gt; &gt;&gt; &gt; +&nbsp;=
 &nbsp; &nbsp; &nbsp; return grub_error (GRUB_ERR_OUT_OF_MEMORY,<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; &nbsp; "cannot allocate map entry, not enough memory"=
);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; mapping-&gt;newdrive =3D new=
drive;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; mapping-&gt;redirto =3D =
redirto;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; mapping-&gt;next =3D d=
rivemap;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; drivemap =3D mapping;<=
BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; return
 GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &g=
t;&gt; &gt; +/* Removes the mapping for newdrive from the table.&nbsp; If t=
here is no mapping,<BR>&gt; &gt;&gt; &gt; +&nbsp; then this function behave=
s like a no-op on the map.&nbsp; */<BR>&gt; &gt;&gt; &gt; +static void<BR>&=
gt; &gt;&gt; &gt; +drivemap_remove (grub_uint8_t newdrive)<BR>&gt; &gt;&gt;=
 &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; drivemap_node_t *mapping =3D 0;<BR>&=
gt; &gt;&gt; &gt; +&nbsp; drivemap_node_t *search =3D drivemap;<BR>&gt; &gt=
;&gt; &gt; +&nbsp; drivemap_node_t *previous =3D 0;<BR>&gt; &gt;&gt; &gt; +=
&nbsp; while (search)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; if (search-&gt;newdrive =3D=3D newdrive)<BR>&=
gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; mapping =3D search;<BR>&gt; &gt;&gt; &gt; +=
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; break;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nb=
sp;
 &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; previous =3D s=
earch;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; search =3D search-&gt;ne=
xt;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; if=
 (mapping) /* Found.&nbsp; */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; You forgot=
 one.<BR>&gt; &gt; Corrected. Sorry.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt=
; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (previous=
)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; previous-&gt;next =3D =
mapping-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; else /* Entry=
 was head of list.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nb=
sp; drivemap =3D mapping-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nb=
sp; grub_free (mapping);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt=
;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* Given a dev=
ice name, resolves its BIOS disk number and stores it in the<BR>&gt;
 &gt;&gt; &gt; +&nbsp; passed location, which should only be trusted if ERR=
_NONE is returned.&nbsp; */<BR>&gt; &gt;&gt; &gt; +static grub_err_t<BR>&gt=
; &gt;&gt; &gt; +parse_biosdisk (const char *name, grub_uint8_t *disknum)<B=
R>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_disk_t disk;<BR>=
&gt; &gt;&gt; &gt; +&nbsp; if (!name || 0 =3D=3D *name)<BR>&gt; &gt;&gt; &g=
t; +&nbsp; &nbsp; return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name em=
pty");<BR>&gt; &gt;&gt; &gt; +&nbsp; /* Skip the first ( in (hd0) - disk_op=
en wants just the name.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; if (*name =
=3D=3D '(')<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; name++;<BR>&gt; &gt;&gt; &=
gt; +&nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; disk =3D grub_disk_open (name);<=
BR>&gt; &gt;&gt; &gt; +&nbsp; if (!disk)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbs=
p; return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "unknown device \"%s\"", nam=
e);<BR>&gt; &gt;&gt; &gt; +&nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp;
 {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; const enum grub_disk_dev_id =
id =3D disk-&gt;dev-&gt;id;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /* =
The following assignment is only sound if the device is indeed a<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; biosdisk.&nbsp; The caller must ch=
eck the return value.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; =
if (disknum)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; *disknum =
=3D disk-&gt;id;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_disk_clos=
e (disk);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (GRUB_DISK_DEVICE_=
BIOSDISK_ID =3D=3D id)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; r=
eturn GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; else retur=
n grub_error (GRUB_ERR_BAD_DEVICE, "%s is not a BIOS disk", name);<BR>&gt; =
&gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &g=
t; +<BR>&gt; &gt;&gt; &gt; +/* Given a BIOS disk number, returns its GRUB
 device name if it exists.<BR>&gt; &gt;&gt; &gt; +&nbsp; For nonexisting BI=
OS dnums, this function returns ERR_UNKNOWN_DEVICE.&nbsp; */<BR>&gt; &gt;&g=
t; <BR>&gt; &gt;&gt; This is GRUB_ERR_UNKNOWN_DEVICE<BR>&gt; &gt; I know, I=
 consciously left the GRUB_ part out because 1) it would<BR>&gt; &gt; requi=
re the line to be split and 2) that prefix is all over the place.<BR>&gt; &=
gt; Corrected, however.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +static gru=
b_err_t<BR>&gt; &gt;&gt; &gt; +revparse_biosdisk(const grub_uint8_t dnum, c=
onst char **output)<BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; =
int found =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; auto int find (const char *n=
ame);<BR>&gt; &gt;&gt; &gt; +&nbsp; int find (const char *name)<BR>&gt; &gt=
;&gt; &gt; +&nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; const grub_disk_t=
 disk =3D grub_disk_open (name);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; if (!=
disk)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; return 0;<BR>&gt;
 &gt;&gt; &gt; +&nbsp; &nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nb=
sp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; if (disk-&gt;id =
=3D=3D dnum &amp;&amp; GRUB_DISK_DEVICE_BIOSDISK_ID =3D=3D disk-&gt;dev-&gt=
;id)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; found =3D 1;<BR>&gt;=
 &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; if (output)<BR>&g=
t; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; *output =
=3D name;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; }<BR>&g=
t; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; grub_disk_close (disk);<BR>&g=
t; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; return found;<BR>&gt; &gt;&gt=
; &gt; +&nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; }<BR>&gt; &gt;=
&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_disk_dev_iterate (find);<BR>=
&gt; &gt;&gt; &gt; +&nbsp; if (found)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; =
return
 GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +&nbsp; else return grub_error (GRUB_=
ERR_UNKNOWN_DEVICE, "BIOS disk %d not found", dnum);<BR>&gt; &gt;&gt; <BR>&=
gt; &gt;&gt; Please change this.<BR>&gt; &gt; Em... to what? What is the pr=
oblem? Do you want me to reverse the<BR>&gt; &gt; comparison? i.e. if (!fou=
nd) { return error; } else { return ok; }<BR>&gt; <BR>&gt; The return is on=
 the same line as the else.<BR>&gt; <BR><BR>Corrected.<BR><BR>&gt; <BR>&gt;=
 &gt;&gt; &gt; +/* Given a GRUB-like device name and a convenient location,=
 stores the related<BR>&gt; &gt;&gt; &gt; +&nbsp; BIOS disk number.&nbsp; A=
ccepts devices like \((f|h)dN\), with 0 &lt;=3D N &lt; 128.&nbsp; */<BR>&gt=
; &gt;&gt; &gt; +static grub_err_t<BR>&gt; &gt;&gt; &gt; +tryparse_diskstri=
ng (const char *str, grub_uint8_t *output)<BR>&gt; &gt;&gt; &gt; +{<BR>&gt;=
 &gt;&gt; &gt; +&nbsp; if (!str || 0 =3D=3D *str)<BR>&gt; &gt;&gt; &gt; +&n=
bsp; &nbsp; goto fail;<BR>&gt; &gt;&gt; &gt; +&nbsp; /* Skip opening paren
 in order to allow both (hd0) and hd0.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbs=
p; if (*str =3D=3D '(')<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; str++;<BR>&gt;=
 &gt;&gt; &gt; +&nbsp; if ((str[0] =3D=3D 'f' || str[0] =3D=3D 'h') &amp;&a=
mp; str[1] =3D=3D 'd')<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&=
gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint8_t bios_num =3D (str[0] =3D=3D 'h'=
)? 0x80 : 0x00;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_errno =3D =
GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; unsigned long dr=
ivenum =3D grub_strtoul (str + 2, 0, 0);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbs=
p; &nbsp; if (grub_errno !=3D GRUB_ERR_NONE || drivenum &gt; 127)<BR>&gt; &=
gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; /* N not a number or out of range=
 */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; goto fail;<BR>&gt; &=
gt;&gt; <BR>&gt; &gt;&gt; Can you put this between braces, now comment was =
added.<BR>&gt; &gt; Done.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; &=
nbsp; &nbsp;
 else<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt;=
 &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; bios_num |=3D drivenum;<BR>&gt; &=
gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; if (output)<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; *output =3D bios_num;<BR=
>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; return GRUB_ERR_NON=
E;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &g=
t; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; else goto fail;<BR>&gt; &=
gt;&gt; <BR>&gt; &gt;&gt; ...<BR>&gt; &gt; What's the problem here? The lac=
k of braces? The goto (as used in the<BR>&gt; &gt; ext2 code)?<BR>&gt; <BR>=
&gt; goto is on the same line as the else.<BR><BR>Corrected, though I find =
this change less logic than the last one (splitting the else retun grub_err=
or(...)) line because this generates two _extremely_ short lines;<BR>&gt; <=
BR>&gt; &gt;&gt; &gt; +fail:<BR>&gt; &gt;&gt; &gt; +&nbsp; return
 grub_error (GRUB_ERR_BAD_ARGUMENT, "device format \"%s\" invalid: must"<BR=
>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; "be (f|h)dN, with 0 &lt;=3D N &lt; 128", str);<BR>&gt; &gt;=
&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +static grub_err=
_t<BR>&gt; &gt;&gt; &gt; +grub_cmd_drivemap (struct grub_arg_list *state, i=
nt argc, char **args)<BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp=
; if (state[0].set)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt;=
 &gt; +&nbsp; &nbsp; &nbsp; /* Show: list mappings.&nbsp; */<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; if (!drivemap)<BR>&gt; &gt;&gt; &gt; +&nbsp; =
&nbsp; &nbsp; &nbsp; grub_printf ("No drives have been remapped");<BR>&gt; =
&gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbs=
p; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; grub_printf ("Showing only remapped drives.\n");<BR>&gt; &gt;&gt;
 &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_printf ("Mapped\tGRUB\n");<B=
R>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; drivemap_node_t *c=
urnode =3D drivemap;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; while (curnode)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; const char *dname =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; grub_err_t err =3D revparse_biosdisk (curnod=
e-&gt;redirto, &amp;dname);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; if (err !=3D GRUB_ERR_NONE)<BR>&gt; &gt;&gt; &gt; =
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; return grub_error =
(err, "invalid mapping: non-existent disk"<BR>&gt; &gt;&gt; &gt; +&nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "or not managed by
 the BIOS");<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; grub_printf("0x%02x\t%4s\n", curnode-&gt;newdrive, dname);<BR>&gt=
; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; curnode =
=3D curnode-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; =
&gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; else if (state=
[1].set)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbs=
p; &nbsp; &nbsp; /* Reset: just delete all mappings, freeing their memory.&=
nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; drivemap_node_t *curno=
de =3D drivemap;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; drivemap_node_=
t *prevnode =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; while (curno=
de)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &=
gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; prevnode =3D curnode;<BR>&gt;
 &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; curnode =3D curnode-&gt;=
next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_free (=
prevnode);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt=
;&gt; &gt; +&nbsp; &nbsp; &nbsp; drivemap =3D 0;<BR>&gt; &gt;&gt; &gt; +&nb=
sp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbs=
p; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /* Neither flag: pu=
t mapping */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; ".&nbsp; */<BR>&gt; &gt; Do=
ne<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint8=
_t mapfrom =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint8_t =
mapto =3D 0xFF;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_err_t err;=
<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp;=
 &nbsp; &nbsp; if (argc !=3D 2)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp;=
 &nbsp; return grub_error (GRUB_ERR_BAD_ARGUMENT, "two arguments
 required");<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &=
nbsp; err =3D parse_biosdisk (args[0], &amp;mapfrom);<BR>&gt; &gt;&gt; &gt;=
 +&nbsp; &nbsp; &nbsp; if (err !=3D GRUB_ERR_NONE)<BR>&gt; &gt;&gt; &gt; +&=
nbsp; &nbsp; &nbsp; &nbsp; return err;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;=
&gt; &gt; +&nbsp; &nbsp; &nbsp; err =3D tryparse_diskstring (args[1], &amp;=
mapto);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (err !=3D GRUB_ERR_N=
ONE) /* Not a disk string. Maybe a raw num then?&nbsp; */<BR>&gt; &gt;&gt; =
<BR>&gt; &gt;&gt; Please move this up.<BR>&gt; &gt; Done.<BR>&gt; &gt;&gt; =
<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {&nbsp; &nbsp; <BR>&gt;=
 &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_errno =3D GRUB_ERR_=
NONE;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; unsigned lo=
ng num =3D grub_strtoul (args[1], 0, 0);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; if (grub_errno !=3D GRUB_ERR_NONE || num &gt; 0xFF)=
&nbsp;
 /* Not a raw num or too high.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; return grub_error (grub_errno,<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "Target specifier must be of the for=
m (fdN) or "<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "(hdN), w=
ith 0 &lt;=3D N &lt; 128; or a plain dec/hex "<BR>&gt; &gt;&gt; &gt; +&nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; "number between 0 and 255");<BR>&gt; &gt;&gt; &gt;=
 +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; else mapto =3D (grub_uint8_t)num;<BR>&=
gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nb=
sp; &nbsp; &nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (mapto =
=3D=3D mapfrom)&nbsp; /* Reset to default.&nbsp; */<BR>&gt; &gt;&gt; <BR>&g=
t;
 &gt;&gt; Same here.<BR>&gt; &gt; Done.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; =
&gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; grub_dprintf (MODNAME, "Removing the mapping for %s (%02=
x)", args[0], mapfrom);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; drivemap_remove (mapfrom);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbs=
p; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; else&nbsp; /* Map.&=
nbsp; */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Please move the comment inside =
the braces below.<BR>&gt; &gt; Done, and reworded.<BR>&gt; &gt;&gt; <BR>&gt=
; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; grub_dprintf (MODNAME, "Mapping %s (%02x) to =
%02x\n", args[0], mapfrom, mapto);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; return drivemap_set ((grub_uint8_t)mapto, mapfrom);<BR>&g=
t; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt;
 &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp=
; return GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR=
>&gt; &gt;&gt; &gt; +typedef struct __attribute__ ((packed)) int13map_node<=
BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_uint8_t disknum=
;<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_uint8_t mapto;<BR>&gt; &gt;&gt; &gt; +=
} int13map_node_t;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* The mi=
n amount of mem that must remain free after installing the handler.<BR>&gt;=
 &gt;&gt; &gt; +&nbsp; 32 KiB is just above 0x7C00-0x7E00, where the bootse=
ctor is loaded.&nbsp; */<BR>&gt; &gt;&gt; &gt; +#define MIN_FREE_MEM_KB 32<=
BR>&gt; &gt;&gt; &gt; +#define INT13H_OFFSET(x) ( ((grub_uint8_t*)(x)) - ((=
grub_uint8_t*)&amp;grub_drivemap_int13_handler_base) )<BR>&gt; &gt;&gt; &gt=
; +#define INT13H_REBASE(x) ( (void*) (((grub_uint8_t*)handler_base) + (x))=
 )<BR>&gt; &gt;&gt; &gt; +#define INT13H_TONEWADDR(x) INT13H_REBASE(
 INT13H_OFFSET( x ) )<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* Int=
13h handler installer - reserves conventional memory for the handler,<BR>&g=
t; &gt;&gt; &gt; +&nbsp; copies it over and sets the IVT entry for int13h.&=
nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; This code rests on the assumption that=
 GRUB does not activate any kind of<BR>&gt; &gt;&gt; &gt; +&nbsp; memory ma=
pping apart from identity paging, since it accesses realmode<BR>&gt; &gt;&g=
t; &gt; +&nbsp; structures by their absolute addresses, like the IVT at 0 o=
r the BDA at<BR>&gt; &gt;&gt; &gt; +&nbsp; 0x400; and transforms a pmode po=
inter into a rmode seg:off far ptr.&nbsp; */<BR>&gt; &gt;&gt; &gt; +static =
grub_err_t<BR>&gt; &gt;&gt; &gt; +install_int13_handler (void)<BR>&gt; &gt;=
&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_size_t entries =3D 0;<BR>&g=
t; &gt;&gt; &gt; +&nbsp; drivemap_node_t *curentry =3D drivemap;<BR>&gt; &g=
t;&gt; &gt; +&nbsp; while (curentry)&nbsp; /* Count entries to prepare a
 contiguous map block.&nbsp; */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; ...<BR>&=
gt; &gt; Comment moved up.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; =
&nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; entries++;<BR>&gt; &gt=
;&gt; &gt; +&nbsp; &nbsp; &nbsp; curentry =3D curentry-&gt;next;<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; if (0 =3D=3D ent=
ries)<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; I know this is what you prefer, bu=
t can you change this nevertheless?<BR>&gt; &gt; I refer to my objection ne=
ar the top of the post.<BR>&gt; <BR>&gt; I know you object, but did you cha=
nge it?<BR>Done.<BR>&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_=
dprintf (MODNAME, "No drives marked as remapped, installation of"<BR>&gt; &=
gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; "an int13h handler is not required.");<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbs=
p; &nbsp; return GRUB_ERR_NONE;&nbsp; /* No need to install the int13h
 handler.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; =
&gt; +&nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &=
gt; +&nbsp; &nbsp; &nbsp; grub_dprintf (MODNAME, "Installing int13h handler=
...\n");<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint32_t *ivtslot=
 =3D (grub_uint32_t*)0x0000004c;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp=
; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /* Save the pointer to the o=
ld int13h handler.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; gru=
b_drivemap_int13_oldhandler =3D *ivtslot;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nb=
sp; &nbsp; grub_dprintf (MODNAME, "Old int13 handler at %04x:%04x\n",<BR>&g=
t; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; (grub_drivemap_int13_oldhandler &gt;&gt; 16) &amp; 0x0ffff,<BR>&gt; &=
gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; grub_drivemap_int13_oldhandler &amp; 0x0ffff);<BR>&gt; &gt;&gt; &gt;
 +<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /* Reserve a section of conv=
entional memory as "BIOS memory" for handler:<BR>&gt; &gt;&gt; &gt; +&nbsp;=
 &nbsp; &nbsp; &nbsp; BDA offset 0x13 contains the top of such memory.&nbsp=
; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint16_t *bpa_freekb =
=3D (grub_uint16_t*)0x00000413;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp;=
 grub_dprintf (MODNAME, "Top of conventional memory: %u KiB\n", *bpa_freekb=
);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_size_t total_size =3D g=
rub_drivemap_int13_size<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; + (en=
tries + 1) * sizeof(int13map_node_t);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; =
&nbsp; grub_uint16_t payload_sizekb =3D (total_size &gt;&gt; 10) +<BR>&gt; =
&gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
 (((total_size % 1024) =3D=3D 0) ? 0 : 1);<BR>&gt; &gt;&gt; &gt; +&nbsp; &n=
bsp; &nbsp; if ((*bpa_freekb - payload_sizekb) &lt; MIN_FREE_MEM_KB)<BR>&gt=
; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; return grub_error (GRUB_ERR_OU=
T_OF_MEMORY, "refusing to install"<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "=
int13 handler, not enough free memory after");<BR>&gt; &gt;&gt; &gt; +&nbsp=
; &nbsp; &nbsp; grub_dprintf (MODNAME, "Payload is %u b long, reserving %u =
Kb\n",<BR>&gt; &gt;&gt; &gt; +&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&=
nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; total_size, payload_sizek=
b);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; *bpa_freekb -=3D payload_si=
zekb;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /=
* Copy int13h handler chunk to reserved area.&nbsp; */<BR>&gt; &gt;&gt; &gt=
; +&nbsp; &nbsp; &nbsp; grub_uint8_t *handler_base =3D
 (grub_uint8_t*)(*bpa_freekb &lt;&lt; 10);<BR>&gt; &gt;&gt; &gt; +&nbsp; &n=
bsp; &nbsp; grub_dprintf (MODNAME, "Copying int13 handler to: %p\n", handle=
r_base);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_memcpy (handler_b=
ase, &amp;grub_drivemap_int13_handler_base,<BR>&gt; &gt;&gt; &gt; +&nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_drivemap_int13_=
size);<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; =
/* Copy the mappings to the reserved area.&nbsp; */<BR>&gt; &gt;&gt; &gt; +=
&nbsp; &nbsp; &nbsp; curentry =3D drivemap;<BR>&gt; &gt;&gt; &gt; +&nbsp; &=
nbsp; &nbsp; grub_size_t i;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; int=
13map_node_t *handler_map =3D (int13map_node_t*)<BR>&gt; &gt;&gt; &gt; +&nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; I=
NT13H_TONEWADDR (&amp;grub_drivemap_int13_mapstart);<BR>&gt; &gt;&gt; &gt; =
+&nbsp; &nbsp; &nbsp; grub_dprintf (MODNAME, "Target map at %p, copying
 mappings...\n", handler_map);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; =
for (i =3D 0; i &lt; entries &amp;&amp; curentry; i++, curentry =3D curentr=
y-&gt;next)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; handler_map[i].disknum =3D =
curentry-&gt;newdrive;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; handler_map[i].mapto =3D curentry-&gt;redirto;<BR>&gt; &gt;&gt; &gt; =
+&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; grub_dprintf (MODNAME, "\t#%d: 0x%02x &=
lt;- 0x%02x\n", i,<BR>&gt; &gt;&gt; &gt; +&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&n=
bsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&=
nbsp; handler_map[i].disknum, handler_map[i].mapto);<BR>&gt; &gt;&gt; &gt; =
+&nbsp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; =
/* Signal end-of-map.&nbsp; */<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; =
handler_map[i].disknum =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp;
 handler_map[i].mapto =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; gr=
ub_dprintf (MODNAME, "\t#%d: 0x%02x &lt;- 0x%02x (end)\n", i,<BR>&gt; &gt;&=
gt; &gt; +&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&n=
bsp;&nbsp; &nbsp;&nbsp;&nbsp; handler_map[i].disknum, handler_map[i].mapto)=
;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; /* In=
stall our function as the int13h handler in the IVT.&nbsp; */<BR>&gt; &gt;&=
gt; &gt; +&nbsp; &nbsp; &nbsp; grub_uint32_t ivtentry =3D ((grub_uint32_t)h=
andler_base) &lt;&lt; 12; /* Segment address.&nbsp; */<BR>&gt; &gt;&gt; &gt=
; +&nbsp; &nbsp; &nbsp; ivtentry |=3D (grub_uint16_t) INT13H_OFFSET(grub_dr=
ivemap_int13_handler);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_dpr=
intf (MODNAME, "New int13 handler IVT pointer: %04x:%04x\n",<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; (iv=
tentry &gt;&gt; 16) &amp; 0x0ffff, ivtentry &amp; 0x0ffff);<BR>&gt;
 &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; *ivtslot =3D ivtentry;<BR>&gt; &gt;&gt=
; &gt; +&nbsp; &nbsp; &nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; r=
eturn GRUB_ERR_NONE;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt=
; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +GRUB_MOD_INIT (dri=
vemap)<BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; (void) mod;&n=
bsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; /* Stop warning.&nbs=
p; */<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_register_command (MODNAME, grub_cm=
d_drivemap,<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; GRUB_COMMAND_FLAG_BOTH,<BR>&gt;=
 &gt;&gt; &gt; +&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; MODNAME " -s |=
 -r | (hdX) newdrivenum",<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; "Manage the
 BIOS drive mappings", options);<BR>&gt; &gt;&gt; &gt; +&nbsp; insthandler_=
hook =3D grub_loader_register_preboot (&amp;install_int13_handler, 1);<BR>&=
gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +GRUB_MO=
D_FINI (drivemap)<BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; gr=
ub_loader_unregister_preboot (insthandler_hook);<BR>&gt; &gt;&gt; &gt; +&nb=
sp; insthandler_hook =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_unregister_c=
ommand (MODNAME);<BR>&gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; =
&gt;&gt; &gt; Index: commands/i386/pc/drivemap_int13h.S<BR>&gt; &gt;&gt; &g=
t; =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<BR>&gt; &gt;&gt; &gt=
; --- commands/i386/pc/drivemap_int13h.S&nbsp;&nbsp;&nbsp; (revisi=C3=B3n: =
0)<BR>&gt; &gt;&gt; &gt; +++ commands/i386/pc/drivemap_int13h.S&nbsp;&nbsp;=
&nbsp; (revisi=C3=B3n: 0)<BR>&gt; &gt;&gt; &gt; @@ -0,0 +1,118 @@<BR>&gt; &=
gt;&gt; &gt; +/*<BR>&gt; &gt;&gt; &gt; + *&nbsp; GRUB&nbsp;
 --&nbsp; GRand Unified Bootloader<BR>&gt; &gt;&gt; &gt; + *&nbsp; Copyrigh=
t (C) 1999,2000,2001,2002,2003,2005,2006,2007,2008 Free Software Foundation=
, Inc.<BR>&gt; &gt;&gt; &gt; + *<BR>&gt; &gt;&gt; &gt; + *&nbsp; GRUB is fr=
ee software: you can redistribute it and/or modify<BR>&gt; &gt;&gt; &gt; + =
*&nbsp; it under the terms of the GNU General Public License as published b=
y<BR>&gt; &gt;&gt; &gt; + *&nbsp; the Free Software Foundation, either vers=
ion 3 of the License, or<BR>&gt; &gt;&gt; &gt; + *&nbsp; (at your option) a=
ny later version.<BR>&gt; &gt;&gt; &gt; + *<BR>&gt; &gt;&gt; &gt; + *&nbsp;=
 GRUB is distributed in the hope that it will be useful,<BR>&gt; &gt;&gt; &=
gt; + *&nbsp; but WITHOUT ANY WARRANTY; without even the implied warranty o=
f<BR>&gt; &gt;&gt; &gt; + *&nbsp; MERCHANTABILITY or FITNESS FOR A PARTICUL=
AR PURPOSE.&nbsp; See the<BR>&gt; &gt;&gt; &gt; + *&nbsp; GNU General Publi=
c License for more details.<BR>&gt; &gt;&gt; &gt; + *<BR>&gt;
 &gt;&gt; &gt; + *&nbsp; You should have received a copy of the GNU General=
 Public License<BR>&gt; &gt;&gt; &gt; + *&nbsp; along with GRUB.&nbsp; If n=
ot, see &lt;<A href=3D"http://www.gnu.org/licenses/" target=3D_blank>http:/=
/www.gnu.org/licenses/</A>&gt;.<BR>&gt; &gt;&gt; &gt; + */<BR>&gt; &gt;&gt;=
 &gt; +<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/*<BR>&gt; &gt;&gt; =
&gt; + * Note: These functions defined in this file may be called from C.<B=
R>&gt; &gt;&gt; &gt; + *&nbsp; &nbsp; &nbsp; Be careful of that you must no=
t modify some registers. Quote<BR>&gt; &gt;&gt; &gt; + *&nbsp; &nbsp; &nbsp=
; from gcc-2.95.2/gcc/config/i386/i386.h:<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &=
gt;&gt; &gt; +&nbsp; 1 for registers not available across function calls.<B=
R>&gt; &gt;&gt; &gt; +&nbsp; These must include the FIXED_REGISTERS and als=
o any<BR>&gt; &gt;&gt; &gt; +&nbsp; registers that can be used without bein=
g saved.<BR>&gt; &gt;&gt; &gt; +&nbsp; The latter must include the
 registers where values are returned<BR>&gt; &gt;&gt; &gt; +&nbsp; and the =
register where structure-value addresses are passed.<BR>&gt; &gt;&gt; &gt; =
+&nbsp; Aside from that, you can include as many other registers as you lik=
e.<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +&nbsp; ax,dx,cx,bx,si,di,=
bp,sp,st,st1,st2,st3,st4,st5,st6,st7,arg<BR>&gt; &gt;&gt; &gt; +{&nbsp; 1, =
1, 1, 0, 0, 0, 0, 1, 1,&nbsp; 1,&nbsp; 1,&nbsp; 1,&nbsp; 1,&nbsp; 1,&nbsp; =
1,&nbsp; 1,&nbsp; 1 }<BR>&gt; &gt;&gt; &gt; + */<BR>&gt; &gt;&gt; &gt; +<BR=
>&gt; &gt;&gt; &gt; +/*<BR>&gt; &gt;&gt; &gt; + * Note: GRUB is compiled wi=
th the options -mrtd and -mregparm=3D3.<BR>&gt; &gt;&gt; &gt; + *&nbsp; &nb=
sp; &nbsp; So the first three arguments are passed in %eax, %edx, and %ecx,=
<BR>&gt; &gt;&gt; &gt; + *&nbsp; &nbsp; &nbsp; respectively, and if a funct=
ion has a fixed number of arguments<BR>&gt; &gt;&gt; &gt; + *&nbsp; &nbsp; =
&nbsp; and the number if greater than three, the function must
 return<BR>&gt; &gt;&gt; &gt; + *&nbsp; &nbsp; &nbsp; with "ret $N" where N=
 is ((the number of arguments) - 3) * 4.<BR>&gt; &gt;&gt; &gt; + */<BR>&gt;=
 &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +#include &lt;grub/symbol.h&gt;<BR>&=
gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +#define GRUB_DRIVEMAP_INT13H_OFF=
SET(x) ((x) - grub_drivemap_int13_handler_base)<BR>&gt; &gt;&gt; &gt; +<BR>=
&gt; &gt;&gt; &gt; +/* Copy starts here. When deployed, this label must be =
segment-aligned */<BR>&gt; &gt;&gt; &gt; +VARIABLE(grub_drivemap_int13_hand=
ler_base)<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +VARIABLE(grub_driv=
emap_int13_oldhandler)<BR>&gt; &gt;&gt; &gt; +&nbsp; .word 0xdead, 0xbeef<B=
R>&gt; &gt;&gt; &gt; +/* Drivemap module - INT 13h handler - BIOS HD map */=
<BR>&gt; &gt;&gt; &gt; +/* We need to use relative addressing, and with CS =
to top it all, since we<BR>&gt; &gt;&gt; &gt; +&nbsp; must make as few chan=
ges to the registers as possible.&nbsp; IP-relative<BR>&gt; &gt;&gt;
 &gt; +&nbsp; addressing like on amd64 would make life way easier here. */<=
BR>&gt; &gt;&gt; &gt; +.code16<BR>&gt; &gt;&gt; &gt; +FUNCTION(grub_drivema=
p_int13_handler)<BR>&gt; &gt;&gt; &gt; +&nbsp; push %bp<BR>&gt; &gt;&gt; &g=
t; +&nbsp; mov %sp, %bp<BR>&gt; &gt;&gt; &gt; +&nbsp; push %ax&nbsp; /* We'=
ll need it later to determine the used BIOS function */<BR>&gt; &gt;&gt; &g=
t; +<BR>&gt; &gt;&gt; &gt; +&nbsp; /* Map the drive number (always in DL?) =
*/<BR>&gt; &gt;&gt; &gt; +&nbsp; push %ax<BR>&gt; &gt;&gt; &gt; +&nbsp; pus=
h %bx<BR>&gt; &gt;&gt; &gt; +&nbsp; push %si<BR>&gt; &gt;&gt; &gt; +&nbsp; =
mov $GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_mapstart), %bx<BR>&gt;=
 &gt;&gt; &gt; +&nbsp; xor %si, %si<BR>&gt; &gt;&gt; &gt; +1:movw %cs:(%bx,=
%si), %ax<BR>&gt; &gt;&gt; &gt; +&nbsp; cmp %ah, %al<BR>&gt; &gt;&gt; &gt; =
+&nbsp; jz 3f /* DRV=3DDST =3D&gt; map end - drive not remapped, leave DL a=
s-is */<BR>&gt; &gt;&gt; &gt; +&nbsp; cmp %dl, %al<BR>&gt; &gt;&gt; &gt;
 +&nbsp; jz 2f /* Found - drive remapped, modify DL */<BR>&gt; &gt;&gt; &gt=
; +&nbsp; add $2, %si<BR>&gt; &gt;&gt; &gt; +&nbsp; jmp 1b /* Not found, bu=
t more remaining, loop&nbsp; */<BR>&gt; &gt;&gt; &gt; +2:mov %ah, %dl<BR>&g=
t; &gt;&gt; &gt; +3:pop %si<BR>&gt; &gt;&gt; &gt; +&nbsp; pop %bx<BR>&gt; &=
gt;&gt; &gt; +&nbsp; xchgw %ax, -4(%bp) /* Recover the old AX and save the =
map entry for later */<BR>&gt; &gt;&gt; &gt; +&nbsp; <BR>&gt; &gt;&gt; &gt;=
 +&nbsp; push %bp<BR>&gt; &gt;&gt; &gt; +&nbsp; /* Simulate interrupt call:=
 push flags and do a far call in order to set<BR>&gt; &gt;&gt; &gt; +&nbsp;=
 &nbsp; the stack the way the old handler expects it so that its iret works=
 */<BR>&gt; &gt;&gt; &gt; +&nbsp; push 6(%bp)<BR>&gt; &gt;&gt; &gt; +&nbsp;=
 movw (%bp), %bp&nbsp; /* Restore the caller BP (is this needed and/or sens=
ible?) */<BR>&gt; &gt;&gt; &gt; +&nbsp; lcall *%cs:GRUB_DRIVEMAP_INT13H_OFF=
SET(grub_drivemap_int13_oldhandler)<BR>&gt; &gt;&gt; &gt; +&nbsp;
 pop %bp /* The pushed flags were removed by iret */<BR>&gt; &gt;&gt; &gt; =
+&nbsp; /* Set the saved flags to what the int13h handler returned */<BR>&g=
t; &gt;&gt; &gt; +&nbsp; push %ax<BR>&gt; &gt;&gt; &gt; +&nbsp; pushf<BR>&g=
t; &gt;&gt; &gt; +&nbsp; pop %ax<BR>&gt; &gt;&gt; &gt; +&nbsp; movw %ax, 6(=
%bp)<BR>&gt; &gt;&gt; &gt; +&nbsp; pop %ax<BR>&gt; &gt;&gt; &gt; +<BR>&gt; =
&gt;&gt; &gt; +&nbsp; /* Reverse map any returned drive number if the data =
returned includes it.&nbsp; <BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; The only =
func that does this seems to be origAH =3D 0x08, but many BIOS<BR>&gt; &gt;=
&gt; &gt; +&nbsp; &nbsp; refs say retDL =3D # of drives connected.&nbsp; Ho=
wever, the GRUB Legacy code<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; treats thi=
s as the _drive number_ and "undoes" the remapping.&nbsp; Thus,<BR>&gt; &gt=
;&gt; &gt; +&nbsp; &nbsp; this section has been disabled for testing if it'=
s required */<BR>&gt; &gt;&gt; &gt; +#&nbsp; cmpb $0x08, -1(%bp) /*
 Caller's AH */<BR>&gt; &gt;&gt; &gt; +#&nbsp; jne 4f<BR>&gt; &gt;&gt; &gt;=
 +#&nbsp; xchgw %ax, -4(%bp) /* Map entry used */<BR>&gt; &gt;&gt; &gt; +#&=
nbsp; cmp %ah, %al&nbsp; /* DRV=3DDST =3D&gt; drive not remapped */<BR>&gt;=
 &gt;&gt; &gt; +#&nbsp; je 4f<BR>&gt; &gt;&gt; &gt; +#&nbsp; mov %ah, %dl&n=
bsp; /* Undo remap */<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +4:mov =
%bp, %sp<BR>&gt; &gt;&gt; &gt; +&nbsp; pop %bp<BR>&gt; &gt;&gt; &gt; +&nbsp=
; iret<BR>&gt; &gt;&gt; &gt; +/* This label MUST be at the end of the copie=
d block, since the installer code<BR>&gt; &gt;&gt; &gt; +&nbsp; reserves ad=
ditional space for mappings at runtime and copies them over it */<BR>&gt; &=
gt;&gt; &gt; +.align 2<BR>&gt; &gt;&gt; &gt; +VARIABLE(grub_drivemap_int13_=
mapstart)<BR>&gt; &gt;&gt; &gt; +/* Copy stops here */<BR>&gt; &gt;&gt; &gt=
; +.code32<BR>&gt; &gt;&gt; &gt; +VARIABLE(grub_drivemap_int13_size)<BR>&gt=
; &gt;&gt; &gt; +&nbsp; .word
 GRUB_DRIVEMAP_INT13H_OFFSET(grub_drivemap_int13_size)<BR>&gt; &gt;&gt; &gt=
; +<BR>&gt; &gt;&gt; &gt; Index: conf/i386-pc.rmk<BR>&gt; &gt;&gt; &gt; =3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<BR>&gt; &gt;&gt; &gt; --- =
conf/i386-pc.rmk&nbsp;&nbsp;&nbsp; (revisi=C3=B3n: 1766)<BR>&gt; &gt;&gt; &=
gt; +++ conf/i386-pc.rmk&nbsp;&nbsp;&nbsp; (copia de trabajo)<BR>&gt; &gt;&=
gt; &gt; @@ -158,7 +158,7 @@<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp;&nbsp;&nbsp;=
 vbe.mod vbetest.mod vbeinfo.mod video.mod gfxterm.mod \<BR>&gt; &gt;&gt; &=
gt;&nbsp; &nbsp;&nbsp;&nbsp; videotest.mod play.mod bitmap.mod tga.mod cpui=
d.mod serial.mod&nbsp;&nbsp;&nbsp; \<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp;&nbs=
p;&nbsp; ata.mod vga.mod memdisk.mod jpeg.mod png.mod pci.mod lspci.mod \<B=
R>&gt; &gt;&gt; &gt; -&nbsp;&nbsp;&nbsp; aout.mod _bsd.mod bsd.mod<BR>&gt; =
&gt;&gt; &gt; +&nbsp;&nbsp;&nbsp; aout.mod _bsd.mod bsd.mod drivemap.mod<BR=
>&gt; &gt;&gt; &gt;&nbsp; <BR>&gt; &gt;&gt; &gt;&nbsp; #
 For biosdisk.mod.<BR>&gt; &gt;&gt; &gt;&nbsp; biosdisk_mod_SOURCES =3D dis=
k/i386/pc/biosdisk.c<BR>&gt; &gt;&gt; &gt; @@ -325,4 +325,11 @@<BR>&gt; &gt=
;&gt; &gt;&nbsp; bsd_mod_CFLAGS =3D $(COMMON_CFLAGS)<BR>&gt; &gt;&gt; &gt;&=
nbsp; bsd_mod_LDFLAGS =3D $(COMMON_LDFLAGS)<BR>&gt; &gt;&gt; &gt;&nbsp; <BR=
>&gt; &gt;&gt; &gt; +# For drivemap.mod.<BR>&gt; &gt;&gt; &gt; +drivemap_mo=
d_SOURCES =3D commands/i386/pc/drivemap.c \<BR>&gt; &gt;&gt; &gt; +&nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; comman=
ds/i386/pc/drivemap_int13h.S<BR>&gt; &gt;&gt; &gt; +drivemap_mod_ASFLAGS =
=3D $(COMMON_ASFLAGS)<BR>&gt; &gt;&gt; &gt; +drivemap_mod_CFLAGS =3D $(COMM=
ON_CFLAGS)<BR>&gt; &gt;&gt; &gt; +drivemap_mod_LDFLAGS =3D $(COMMON_LDFLAGS=
)<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt;&nbsp; include $(srcdir)/con=
f/common.mk<BR>&gt; &gt;&gt; &gt; Index: include/grub/loader.h<BR>&gt; &gt;=
&gt; &gt;
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<BR>&gt; &gt;&gt; &gt=
; --- include/grub/loader.h&nbsp;&nbsp;&nbsp; (revisi=C3=B3n: 1766)<BR>&gt;=
 &gt;&gt; &gt; +++ include/grub/loader.h&nbsp;&nbsp;&nbsp; (copia de trabaj=
o)<BR>&gt; &gt;&gt; &gt; @@ -37,6 +37,22 @@<BR>&gt; &gt;&gt; &gt;&nbsp; /* =
Unset current loader, if any.&nbsp; */<BR>&gt; &gt;&gt; &gt;&nbsp; void EXP=
ORT_FUNC(grub_loader_unset) (void);<BR>&gt; &gt;&gt; &gt;&nbsp; <BR>&gt; &g=
t;&gt; &gt; +typedef struct hooklist_node *grub_preboot_hookid;<BR>&gt; &gt=
;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +/* Register a function to be called bef=
ore the boot hook.&nbsp; Returns an id that<BR>&gt; &gt;&gt; &gt; +&nbsp; c=
an be later used to unregister the preboot (i.e. on module unload).&nbsp; I=
f<BR>&gt; &gt;&gt; &gt; +&nbsp; abort_on_error is set, the boot sequence wi=
ll abort if any of the registered<BR>&gt; &gt;&gt; &gt; +&nbsp; functions r=
eturn anything else than GRUB_ERR_NONE.<BR>&gt; &gt;&gt;
 &gt; +&nbsp; On error, the return value will compare equal to 0 and the er=
ror information<BR>&gt; &gt;&gt; &gt; +&nbsp; will be available in errno an=
d errmsg.&nbsp; However, if the call is successful<BR>&gt; &gt;&gt; &gt; +&=
nbsp; those variables are _not_ modified. */<BR>&gt; &gt;&gt; <BR>&gt; &gt;=
&gt; No need to mention errmsg, it's internal to GRUB.&nbsp; As for errno (=
which<BR>&gt; &gt;&gt; is grub_errno, actually) it does not need to be ment=
ioned, otherwise<BR>&gt; &gt;&gt; we would have to do so everywhere.&nbsp; =
Please capitalize HOOK and<BR>&gt; &gt;&gt; ABORT_ON_ERROR in the comments =
above.<BR>&gt; &gt; Done. "hook" removed because it referred to the loader =
module boot<BR>&gt; &gt; function.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; =
+grub_preboot_hookid EXPORT_FUNC(grub_loader_register_preboot)<BR>&gt; &gt;=
&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; (grub_err_t (*hook) (void), i=
nt abort_on_error);<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt;
 +/* Unregister a preboot hook by the id returned by loader_register_preboo=
t.<BR>&gt; &gt;&gt; &gt; +&nbsp; This functions becomes a no-op if no such =
function is registered */<BR>&gt; &gt;&gt; &gt; +void EXPORT_FUNC(grub_load=
er_unregister_preboot) (grub_preboot_hookid id);<BR>&gt; &gt;&gt; &gt; +<BR=
>&gt; &gt;&gt; &gt;&nbsp; /* Call the boot hook in current loader. This may=
 or may not return,<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; depending on the set=
ting by grub_loader_set.&nbsp; */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Nitpic=
k: "loader.&nbsp; This..."<BR>&gt; &gt; Are you a bot? =C2=AC=C2=AC Correct=
ed<BR>&gt; <BR>&gt; It would make like much simpler if I were ;-).&nbsp; Wh=
at makes you think<BR>&gt; so?<BR>Your ability to spot these kind of smalli=
sh things, like the "deltion" word and the lack of a double space. You even=
 write normal text with double spaces!<BR><BR>&gt; <BR>&gt; &gt;&gt; &gt;&n=
bsp; grub_err_t EXPORT_FUNC(grub_loader_boot) (void);<BR>&gt; &gt;&gt; &gt;
 Index: kern/loader.c<BR>&gt; &gt;&gt; &gt; =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D<BR>&gt; &gt;&gt; &gt; --- kern/loader.c&nbsp;&nbsp;&n=
bsp; (revisi=C3=B3n: 1766)<BR>&gt; &gt;&gt; &gt; +++ kern/loader.c&nbsp;&nb=
sp;&nbsp; (copia de trabajo)<BR>&gt; &gt;&gt; &gt; @@ -61,11 +61,82 @@<BR>&=
gt; &gt;&gt; &gt;&nbsp; &nbsp; grub_loader_loaded =3D 0;<BR>&gt; &gt;&gt; &=
gt;&nbsp; }<BR>&gt; &gt;&gt; &gt;&nbsp; <BR>&gt; &gt;&gt; &gt; +struct hook=
list_node<BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_err_t=
 (*hook) (void);<BR>&gt; &gt;&gt; &gt; +&nbsp; int abort_on_error;<BR>&gt; =
&gt;&gt; &gt; +&nbsp; struct hooklist_node *next;<BR>&gt; &gt;&gt; &gt; +};=
<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +static struct hooklist_node=
 *preboot_hooks =3D 0;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +grub_=
preboot_hookid<BR>&gt; &gt;&gt; &gt; +grub_loader_register_preboot(grub_err=
_t (*hook) (void), int abort_on_error)<BR>&gt; &gt;&gt; &gt;
 +{<BR>&gt; &gt;&gt; &gt; +&nbsp; if (!hook)<BR>&gt; &gt;&gt; &gt; +&nbsp; =
&nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_error (GRUB_ERR_B=
AD_ARGUMENT, "preboot hook must not be NULL");<BR>&gt; &gt;&gt; &gt; +&nbsp=
; &nbsp; &nbsp; return 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &g=
t;&gt; &gt; +&nbsp; grub_preboot_hookid newentry =3D grub_malloc (sizeof (s=
truct hooklist_node));<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; Mixed declaration=
s/code.<BR>&gt; &gt; Oops, sorry. I put most of my attention on drivemap.c =
(and even then<BR>&gt; &gt; many comments slipped through). Corrected.<BR>&=
gt; <BR>&gt; Please re-check them, I might have missed things this time...<=
BR>&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; if (!newentry)<BR>&gt; &gt;&gt; &gt;=
 +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; grub_error (G=
RUB_ERR_OUT_OF_MEMORY, "cannot alloc a hookinfo structure");<BR>&gt; &gt;&g=
t; &gt; +&nbsp; &nbsp; &nbsp; return 0;<BR>&gt; &gt;&gt; &gt; +&nbsp;
 &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; else<BR>&gt; &gt;&gt; &gt; +&nbsp; =
&nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; newentry-&gt;hook =3D =
hook;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; newentry-&gt;abort_on_err=
or =3D abort_on_error;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; newentry=
-&gt;next =3D preboot_hooks;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; pr=
eboot_hooks =3D newentry;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; retur=
n newentry;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +}=
<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt; +void<BR>&gt; &gt;&gt; &gt; =
+grub_loader_unregister_preboot(grub_preboot_hookid id)<BR>&gt; &gt;&gt; <B=
R>&gt; &gt;&gt; "preboot (grub"<BR>&gt; &gt; Corrected on both functions ;)=
<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +{<BR>&gt; &gt;&gt; &gt; +&nbsp; g=
rub_preboot_hookid entry =3D 0;<BR>&gt; &gt;&gt; &gt; +&nbsp; grub_preboot_=
hookid search =3D preboot_hooks;<BR>&gt; &gt;&gt; &gt; +&nbsp;
 grub_preboot_hookid previous =3D 0;<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&g=
t; &gt; +&nbsp; if (0 =3D=3D id)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; retur=
n;<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; ...<BR>&gt; &gt; ... xD<BR>&gt; &gt;&=
gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; while (search)<BR>&gt; &gt;&gt; &gt; +&n=
bsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (search =3D=3D=
 id)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; {<BR>&gt; &gt;&gt; =
&gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; entry =3D search;<BR>&gt; &gt;&gt;=
 &gt; +&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; break;<BR>&gt; &gt;&gt; &gt; +&nb=
sp; &nbsp; &nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; prev=
ious =3D search;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; search =3D sea=
rch-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; &gt;&gt; &gt; =
+&nbsp; if (entry) /* Found */<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; ...<BR>&g=
t; &gt; Comment removed, was unnecessary.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt=
; &gt;
 +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (previous)=
<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; &nbsp; previous-&gt;next =3D e=
ntry-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp; else preboot_hoo=
ks =3D entry-&gt;next; /* Entry was head of list */<BR>&gt; &gt;&gt; &gt; +=
&nbsp; &nbsp; &nbsp; grub_free (entry);<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp=
; }<BR>&gt; &gt;&gt; &gt; +}<BR>&gt; &gt;&gt; &gt; +<BR>&gt; &gt;&gt; &gt;&=
nbsp; grub_err_t<BR>&gt; &gt;&gt; &gt;&nbsp; grub_loader_boot (void)<BR>&gt=
; &gt;&gt; &gt;&nbsp; {<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; if (! grub_loade=
r_loaded)<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; return grub_error (GRUB=
_ERR_NO_KERNEL, "no loaded kernel");<BR>&gt; &gt;&gt; &gt; +&nbsp; <BR>&gt;=
 &gt;&gt; &gt; +&nbsp; grub_preboot_hookid entry =3D preboot_hooks;<BR>&gt;=
 &gt;&gt; <BR>&gt; &gt;&gt; Mixed declarations/code.<BR>&gt; &gt; Moved the=
 whole line up.<BR>&gt; &gt;&gt; <BR>&gt; &gt;&gt; &gt; +&nbsp; while
 (entry)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; {<BR>&gt; &gt;&gt; &gt; +&nbs=
p; &nbsp; &nbsp; grub_err_t possible_error =3D entry-&gt;hook();<BR>&gt; &g=
t;&gt; &gt; +&nbsp; &nbsp; &nbsp; if (possible_error !=3D GRUB_ERR_NONE &am=
p;&amp; entry-&gt;abort_on_error)<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbs=
p; &nbsp; return possible_error;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; &nbsp=
; entry =3D entry-&gt;next;<BR>&gt; &gt;&gt; &gt; +&nbsp; &nbsp; }<BR>&gt; =
&gt;&gt; &gt;&nbsp; <BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; if (grub_loader_nor=
eturn)<BR>&gt; &gt;&gt; &gt;&nbsp; &nbsp; &nbsp; grub_machine_fini ();<BR>&=
gt; <BR>&gt; <BR>&gt; <BR>&gt; ____________________________________________=
___<BR>&gt; Grub-devel mailing list<BR>&gt; <A href=3D"mailto:Grub-devel@gn=
u.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR>&gt;=
 <A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_bla=
nk>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR><BR>El mar, 05-0=
8-2008
 a las 13:28 +0200, Marco Gerards escribi=C3=B3:<BR>&gt; Hi,<BR>&gt; <BR>&g=
t; Javier Mart=C3=ADn &lt;<A href=3D"mailto:lordhabbit@gmail.com" ymailto=
=3D"mailto:lordhabbit@gmail.com">lordhabbit@gmail.com</A>&gt; writes:<BR>&g=
t; <BR>&gt; &gt;&gt; &gt; There is, however, one point in which I keep my o=
bjection: comparisons<BR>&gt; &gt;&gt; &gt; between a variable and a consta=
nt should be of the form CONSTANT =3D=3D<BR>&gt; &gt;&gt; &gt; variable and=
 not in the reverse order, since an erroneous but quite<BR>&gt; &gt;&gt; &g=
t; possible change of =3D=3D for =3D results in a compile-time error instea=
d of a<BR>&gt; &gt;&gt; &gt; _extremely_ difficult to trace runtime bug. Su=
ch kind of bugs are quite<BR>&gt; &gt;&gt; &gt; excruciating to find in use=
rspace applications within an IDE, so I can't<BR>&gt; &gt;&gt; &gt; even co=
nsider the pain to debug them in a bootloader.<BR>&gt; &gt;&gt; <BR>&gt; &g=
t;&gt; I understand your concern, nevertheless, can you please change it?<B=
R>&gt; &gt; You
 understand my concern, but seemingly do not understand that in order<BR>&g=
t; &gt; to conform to the Holy Coding Style you are asking me to write code=
 that<BR>&gt; &gt; can become buggy (and with a very hard to trace bug) wit=
h a simple<BR>&gt; &gt; deltion! (point: did you notice that last word _wit=
hout_ a spelling<BR>&gt; &gt; checker? Now try to do so in a multithousand-=
line program).<BR>&gt; <BR>&gt; BTW, your patch still contains this, can yo=
u please change it before I<BR>&gt; go over it again?<BR>&gt; <BR>&gt; I kn=
ow people who claim that this code will become buggy because we<BR>&gt; wri=
te it in C.&nbsp; Should we start accepting patches to rewrite GRUB in<BR>&=
gt; Haskell or whatever? :-)<BR>What about Ada? The stock GCC has Ada suppo=
rt ^^<BR>&gt; <BR>&gt; Really, as a maintainer I should set some standards =
and stick to it.<BR>&gt; Of course not everyone will like me and sometimes =
I have to act like a<BR>&gt; jerk.&nbsp; But I rather be a jerk,
 than committing code that do not meet<BR>&gt; my expectations.&nbsp; But p=
lease understand, this contribution is highly<BR>&gt; appreciated.&nbsp; Ho=
wever, we want to have something maintainable for the<BR>&gt; far future as=
 well :-)<BR>I understand these kind of concerns, particularly seeing how G=
RUB Legacy<BR>ended - tangled, unscalable spaghetti code. You're not a jerk=
, just a<BR>bit obsessive, but that's fine when trying to handle herds of u=
s<BR>all-important devs which think all we do is The Right Thing (tm) and<B=
R>others are heretics to The Truth.<BR>&gt; <BR>&gt; --<BR>&gt; Marco<BR>&g=
t; <BR>&gt; <BR>&gt; <BR>&gt; _____________________________________________=
__<BR>&gt; Grub-devel mailing list<BR>&gt; <A href=3D"mailto:Grub-devel@gnu=
.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR>&gt; =
<A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blan=
k>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR><BR>Ok, so here i=
s
 the new version of the patch, with a new drivemap.h<BR>header and the =3D=
=3D arguments put in the Holy Ordering ^^. I hope I didn't<BR>forget anythi=
ng this time. Here is the new CL entry:<BR><BR>=EF=BB=BF=EF=BB=BF2008-08-XX=
&nbsp; Javier Martin&nbsp; &lt;<A href=3D"mailto:lordhabbit@gmail.com" ymai=
lto=3D"mailto:lordhabbit@gmail.com">lordhabbit@gmail.com</A>&gt;<BR><BR>&nb=
sp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* commands/i386/pc/drivemap.c: New file.<=
BR>&nbsp; &nbsp; &nbsp; &nbsp; * commands/i386/pc/drivemap_int13h.S: New fi=
le.<BR>&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* conf/i386-pc.rmk (pkglib_MODU=
LES): Added drivemap.mod.<BR>&nbsp; &nbsp; &nbsp; &nbsp; (drivemap_mod_SOUR=
CES): New variable.<BR>&nbsp; &nbsp; &nbsp; &nbsp; (drivemap_mod_ASFLAGS): =
Likewise.<BR>&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF(drivemap_mod_CFLAGS): Li=
kewise.<BR>&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF(drivemap_mod_LDFLAGS): Lik=
ewise.<BR>&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF* include/grub/loader.h (gru=
b_loader_register_preboot): New<BR>&nbsp;
 &nbsp; &nbsp; &nbsp; function prototype.<BR>&nbsp; &nbsp; &nbsp; &nbsp; (g=
rub_loader_unregister_preboot): Likewise.<BR>&nbsp; &nbsp; &nbsp; &nbsp; (g=
rub_preboot_hookid): New typedef.<BR>&nbsp; &nbsp; &nbsp; &nbsp; =EF=BB=BF*=
 kern/loader.c =EF=BB=BF(grub_loader_register_preboot): New function.<BR>&n=
bsp; &nbsp; &nbsp; &nbsp; (grub_loader_unregister_preboot): Likewise.<BR>&n=
bsp; &nbsp; &nbsp; &nbsp; (preboot_hooks): New variable.<BR>&nbsp; &nbsp; &=
nbsp; &nbsp; (grub_loader_boot): Call the list of preboot-hooks before the<=
BR>&nbsp; &nbsp; &nbsp; &nbsp; actual loader.<BR><BR>By the way, is there a=
nything I can do to make `svn up' updates less<BR>traumatic? I don't want t=
o search each "C" file for "&lt;&lt;&lt;&lt;&lt;&lt; mine" lines<BR>and cor=
rect them: is there any tool to do this with a workflow not<BR>unlike that =
of Gentoo's `etc-update'?<BR><BR>Habbit<BR></DIV></DIV></div><br>=0A=0A=0A =
     <!--1--><hr size=3D1></hr> Connect with friends all over the world. <a=
 href=3D"http://in.rd.yahoo.com/tagline_messenger_1/*http://in.messenger.ya=
hoo.com/?wm=3Dn/"> Get Yahoo! India Messenger.</a></body></html>
--0-1133575639-1218033794=:55348--


