Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7Y7P-0007ir-V1
	for mharc-grub-devel@gnu.org; Tue, 02 Dec 2008 11:29:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7Y7N-0007ii-S7
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:28:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7Y7J-0007iS-DF
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:28:56 -0500
Received: from [199.232.76.173] (port=44028 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7Y7J-0007iP-7C
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:28:53 -0500
Received: from web31607.mail.mud.yahoo.com ([68.142.198.153]:43048)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1L7Y7I-0000al-Iz
	for grub-devel@gnu.org; Tue, 02 Dec 2008 11:28:53 -0500
Received: (qmail 74165 invoked by uid 60001); 2 Dec 2008 16:28:49 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=GEuXKhImfFPKs+MjYzEiUvKboPGySZUIBGSU7dB8IcoAKOotZE40iWA9tHiaWkc1j++8ustAKMcZ6gisDm8q+80EaV78APp7TO2dKZ51y2ia8ajzeSLVazrbmN5Uov7zMZbs9dbKTp0UaED6mO+wK4uDJRqHlsegWAWi2NUrU5s=;
X-YMail-OSG: R6VMVG0VM1m7_ymHVAkBk1sipVDzw8mxnnp0K1B6192NDvUZ3fljSJNMYHe2BIE63cMA3hyF6NvwTT9wq.xH75.8yYIz4LgNeZ8vG5piqPdGDsjS.dGV6cwt8ldML2.oVLpO6_244fe7GfX1RTXMuu76zxPsLQ41RkfVxfsv3zL.6WRauJLoFPB7SOU-
Received: from [122.166.178.52] by web31607.mail.mud.yahoo.com via HTTP;
	Tue, 02 Dec 2008 08:28:49 PST
X-Mailer: YahooMailRC/1155.32 YahooMailWebService/0.7.260.1
References: <2f271b430811291748r4298417ct5d430551ad41dcd0@mail.gmail.com>
	<49326B0D.7060501@nic.fi>
	<2f271b430812010031y7763f67dh8fecfd1ecb7f1bf3@mail.gmail.com>
	<2f271b430812020719s56b61665xafdb7771b28b3fe3@mail.gmail.com>
Date: Tue, 2 Dec 2008 08:28:49 -0800 (PST)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-2108106561-1228235329=:74144"
Message-ID: <607563.74144.qm@web31607.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: I'm a newb, looking for guidance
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
X-List-Received-Date: Tue, 02 Dec 2008 16:28:58 -0000

--0-2108106561-1228235329=:74144
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jay,=0A=0AAfter make install , you may proceed with grub-install "boot d=
isk" and then do update grub so as to update the files in /boot/grub in acc=
ordance with grub2.=0A=0Agrub-install will change the /usr/local/bin/grub a=
nd other binaries to grub2.=0A=0ARegards,=0A=0AViswesh=0A=0A=0A=C2=A0=0A=0A=
=0A=0A________________________________=0AFrom: Jay Sullivan <notfed@gmail.c=
om>=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Tuesday, 2=
 December, 2008 8:49:45 PM=0ASubject: Re: I'm a newb, looking for guidance=
=0A=0AOkay! I realized now that I would like to install the newest version =
of grub2 to a USB drive.=C2=A0 Can anyone recommend to me the best way to d=
o this?=C2=A0 This seems like a good idea since if it fails to boot, I can =
easily fallback to my harddrive's bootloader.=C2=A0 =0A=0AI'd like to point=
 out that I'm currently having trouble getting started with grub2 developme=
nt.=C2=A0 The reason is that I currently have grub-legacy installed to my s=
ystem, and I can't figure out how to get grub2 working properly and I have =
a feeling that they are conflicting.=C2=A0 I have downloaded GRUB-1.96, and=
 configured and successfully ran makefile, but if I run make-install will I=
 overwrite grub-legacy? If not, how can I access the grub2 shell?=C2=A0 I'v=
e attempted to install it but /usr/local/bin/grub still holds grub-legacy.=
=C2=A0 Do I chainload core.img? Am I doing this whole thing wrong?=C2=A0 Th=
anks and I'm sorry if I'm asking stupid questions =3D)=0A=0A=0AOn Mon, Dec =
1, 2008 at 3:31 AM, Jay Sullivan <notfed@gmail.com> wrote:=0A=0AThank you f=
or responding in such detail, it helps a lot.=C2=A0 =0ARight now I'm not su=
re what I'm interested in -- I'm interested in everything.=C2=A0 =0AI'm goi=
ng to try to install the current svn of grub2 to an test computer that I ha=
ve, and see what works and what doesn't. =0A=0A=0A=0A=0AOn Sun, Nov 30, 200=
8 at 5:29 AM, Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:=0A=0AH=
i Jay,=0A=0AWelcome on the board!=0A=0A=0AJay Sullivan wrote:=0A> Hi, I'm v=
ery interested in helping out with the grub project, but I don't=0A> know w=
here to begin! =C2=A0I've been interested in the project for a long time,=
=0A> but I try to respect people's time and I don't like to ask stupid ques=
tions=0A> until I've searched hard for the answers by myself. =C2=A0I've tr=
ied very hard to=0A> find good documentation for GRUB, but, erm......all of=
 the decent tutorials=0A> out there are incomplete at best, and many of the=
m make too many assumptions=0A> to be very helpful. =C2=A0I've read many tu=
torials but it seems like each one=0A> conflicts with the others.=0A=0AI as=
sume you are wanting to help with GRUB 2.=0A=0AWell we have wiki.=0A=0Ahttp=
://grub.enbug.org/=0Ahttp://grub.enbug.org/ContributingChangesToGrub=0A=0AT=
his is supposed to be central point for developer oriented information.=0AT=
here are parts that are outdated. So if you see something weird or=0Awould =
like to know something better, please ask so we can improve the wiki.=0A=0A=
=0A> First of all, I'm having trouble even understanding the grub architect=
ure,=0A> and most of that is because I am constantly seeing conflicting inf=
ormation=0A> all over the internet due to the common fact that many people =
are ambiguous=0A> with which branch of grub they are referring to. Also, th=
ere seems to be a=0A> plague of broken and outdated links.=0A=0AFor GRUB 2 =
there exists only one official development branch (there are=0Aothers but b=
asically we want to keep it as one branch). Idea for GRUB 2=0Ais to promote=
 other people to contribute patches to upstream.=0A=0A=0A> In general, thou=
gh, I've found that grub is extremely underdocumented; but=0A> of the readi=
ng material which I have found to be at all helpful, there is a=0A> MAJOR t=
endency to overcomplicate things. =C2=A0I have a background in C and x86=0A=
> assembly programming, and have had my fair share of device driving=0A> pr=
ogramming. =C2=A0I enjoy helping others track down bugs in their code, and =
I=0A> love writing idiot-proof tutorials (being the idiot that I am).=0A>=
=0A> I'm not afraid to sit down and read thousands of lines of code if that=
's=0A> what it takes to be up to date with the project. I just want to make=
 sure=0A> I'm not headed in the wrong direction or anything.=0A=0AAsk what =
you want to know :)=0A=0A=0A> I remember reading a LONG time ago that the E=
TA for GRUB-2.0 was "November=0A> 2008," and so I expected to start seeing =
a lot more tutorials devoted to=0A> helping people prepare for it, but this=
 hasn't happened as quickly as I'd=0A> hoped. =C2=A0So I figured I would tr=
y to delve into the project and see what's=0A> REALLY going on.=0A=0AI woul=
d assume 2006 but hey :). So basically there are things to be=0Adone. There=
 are different roles of developers. Some of them are=0Adeveloping specific =
features, and some of them are trying to catch up=0Awith features of GRUB l=
egacy, and some just trying to follow the=0A"roadmap" for GRUB 2. Which is =
kinda zapped at this time.=0A=0AKeypoint here is, what are your interests? =
What do you want to work on.=0A=0ASome pointers that we see missing:=0A=0Ah=
ttps://savannah.gnu.org/task/?group=3Dgrub=0Ahttp://grub.enbug.org/TodoList=
=0A=0AOh.. before you start coding. Better start discussion on this list=0A=
because there might be others working on the same thing, or there might=0Ab=
e some ideas from long term developers how it should be made.=0A=0A=0A> I'v=
e only been using linux for a little over a year, and before that was a=0A>=
 windows programmer (yes, I'm ashamed of my past), so I know I won't be muc=
h=0A> help as far as programming anything useful anytime soon. =C2=A0I can,=
 however,=0A> offer to seek and hunt down typos or inconsistencies in the c=
ode comments,=0A> that is unless the grub team is against that idea. =C2=A0=
I think proper=0A> documentation is the key to any project's long term surv=
ival, and I take=0A> comments seriously and expect them to be unambiguous a=
nd at the same time=0A> not superfluous.=0A=0ADon't be shamed by your past.=
 It is good to have variable development=0Abackground.=0A=0ADocumentation f=
or GRUB 2 is missing so I have nothing against updating=0Athat one.=0A=0AHo=
wever just walking the source code and trying to understand everything=0A=
=C2=A0might be boring task. So I would prefer that take some of the bugs an=
d=0Asee how they work (or why they wont) and then discuss it. Please skip=
=0Abug reports about GRUB legacy and look at GRUB 2 issues if you go that p=
ath.=0A=0Ahttps://savannah.gnu.org/bugs/?group=3Dgrub=0A=0AThanks,=0AVesa J=
=C3=A4=C3=A4skel=C3=A4inen=0A=0A=0A________________________________________=
_______=0AGrub-devel mailing list=0AGrub-devel@gnu.org=0Ahttp://lists.gnu.o=
rg/mailman/listinfo/grub-devel=0A=0A=0A      Add more friends to your messe=
nger and enjoy! Go to http://messenger.yahoo.com/invite/
--0-2108106561-1228235329=:74144
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV>Hi Jay,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>After make install , you=
 may proceed with grub-install "boot disk" and then do update grub so as to=
 update the files in /boot/grub in accordance with grub2.</DIV>=0A<DIV>&nbs=
p;</DIV>=0A<DIV>grub-install will change the /usr/local/bin/grub and other =
binaries to grub2.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Regards,</DIV>=0A<DIV>&=
nbsp;</DIV>=0A<DIV>Viswesh</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV><BR>&nbsp;</DIV=
>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-seri=
f"><BR>=0A<DIV style=3D"FONT-SIZE: 12pt; FONT-FAMILY: times new roman, new =
york, times, serif"><FONT face=3DTahoma size=3D2>=0A<HR SIZE=3D1>=0A<B><SPA=
N style=3D"FONT-WEIGHT: bold">From:</SPAN></B> Jay Sullivan &lt;notfed@gmai=
l.com&gt;<BR><B><SPAN style=3D"FONT-WEIGHT: bold">To:</SPAN></B> The develo=
pment of GRUB 2 &lt;grub-devel@gnu.org&gt;<BR><B><SPAN style=3D"FONT-WEIGHT=
: bold">Sent:</SPAN></B> Tuesday, 2 December, 2008 8:49:45 PM<BR><B><SPAN s=
tyle=3D"FONT-WEIGHT: bold">Subject:</SPAN></B> Re: I'm a newb, looking for =
guidance<BR></FONT><BR>Okay! I realized now that I would like to install th=
e newest version of grub2 to a USB drive.&nbsp; Can anyone recommend to me =
the best way to do this?&nbsp; This seems like a good idea since if it fail=
s to boot, I can easily fallback to my harddrive's bootloader.&nbsp; <BR><B=
R>I'd like to point out that I'm currently having trouble getting started w=
ith grub2 development.&nbsp; The reason is that I currently have grub-legac=
y installed to my system, and I can't figure out how to get grub2 working p=
roperly and I have a feeling that they are conflicting.&nbsp; I have
 downloaded GRUB-1.96, and configured and successfully ran makefile, but if=
 I run make-install will I overwrite grub-legacy? If not, how can I access =
the grub2 shell?&nbsp; I've attempted to install it but /usr/local/bin/grub=
 still holds grub-legacy.&nbsp; Do I chainload core.img? Am I doing this wh=
ole thing wrong?&nbsp; Thanks and I'm sorry if I'm asking stupid questions =
=3D)<BR><BR>=0A<DIV class=3Dgmail_quote>On Mon, Dec 1, 2008 at 3:31 AM, Jay=
 Sullivan <SPAN dir=3Dltr>&lt;<A href=3D"mailto:notfed@gmail.com" target=3D=
_blank rel=3Dnofollow ymailto=3D"mailto:notfed@gmail.com">notfed@gmail.com<=
/A>&gt;</SPAN> wrote:<BR>=0A<BLOCKQUOTE class=3Dgmail_quote style=3D"PADDIN=
G-LEFT: 1ex; MARGIN: 0pt 0pt 0pt 0.8ex; BORDER-LEFT: rgb(204,204,204) 1px s=
olid">Thank you for responding in such detail, it helps a lot.&nbsp; <BR>Ri=
ght now I'm not sure what I'm interested in -- I'm interested in everything=
.&nbsp; <BR>I'm going to try to install the current svn of grub2 to an test=
 computer that I have, and see what works and what doesn't.=0A<DIV>=0A<DIV>=
</DIV>=0A<DIV class=3DWj3C7c><BR><BR><BR>=0A<DIV class=3Dgmail_quote>On Sun=
, Nov 30, 2008 at 5:29 AM, Vesa J=C3=A4=C3=A4skel=C3=A4inen <SPAN dir=3Dltr=
>&lt;<A href=3D"mailto:chaac@nic.fi" target=3D_blank rel=3Dnofollow ymailto=
=3D"mailto:chaac@nic.fi">chaac@nic.fi</A>&gt;</SPAN> wrote:<BR>=0A<BLOCKQUO=
TE class=3Dgmail_quote style=3D"PADDING-LEFT: 1ex; MARGIN: 0pt 0pt 0pt 0.8e=
x; BORDER-LEFT: rgb(204,204,204) 1px solid">Hi Jay,<BR><BR>Welcome on the b=
oard!<BR>=0A<DIV><BR>Jay Sullivan wrote:<BR>&gt; Hi, I'm very interested in=
 helping out with the grub project, but I don't<BR>&gt; know where to begin=
! &nbsp;I've been interested in the project for a long time,<BR>&gt; but I =
try to respect people's time and I don't like to ask stupid questions<BR>&g=
t; until I've searched hard for the answers by myself. &nbsp;I've tried ver=
y hard to<BR>&gt; find good documentation for GRUB, but, erm......all of th=
e decent tutorials<BR>&gt; out there are incomplete at best, and many of th=
em make too many assumptions<BR>&gt; to be very helpful. &nbsp;I've read ma=
ny tutorials but it seems like each one<BR>&gt; conflicts with the others.<=
BR><BR></DIV>I assume you are wanting to help with GRUB 2.<BR><BR>Well we h=
ave wiki.<BR><BR><A href=3D"http://grub.enbug.org/" target=3D_blank rel=3Dn=
ofollow>http://grub.enbug.org/</A><BR><A href=3D"http://grub.enbug.org/Cont=
ributingChangesToGrub" target=3D_blank
 rel=3Dnofollow>http://grub.enbug.org/ContributingChangesToGrub</A><BR><BR>=
This is supposed to be central point for developer oriented information.<BR=
>There are parts that are outdated. So if you see something weird or<BR>wou=
ld like to know something better, please ask so we can improve the wiki.<BR=
>=0A<DIV><BR>&gt; First of all, I'm having trouble even understanding the g=
rub architecture,<BR>&gt; and most of that is because I am constantly seein=
g conflicting information<BR>&gt; all over the internet due to the common f=
act that many people are ambiguous<BR>&gt; with which branch of grub they a=
re referring to. Also, there seems to be a<BR>&gt; plague of broken and out=
dated links.<BR><BR></DIV>For GRUB 2 there exists only one official develop=
ment branch (there are<BR>others but basically we want to keep it as one br=
anch). Idea for GRUB 2<BR>is to promote other people to contribute patches =
to upstream.<BR>=0A<DIV><BR>&gt; In general, though, I've found that grub i=
s extremely underdocumented; but<BR>&gt; of the reading material which I ha=
ve found to be at all helpful, there is a<BR>&gt; MAJOR tendency to overcom=
plicate things. &nbsp;I have a background in C and x86<BR>&gt; assembly pro=
gramming, and have had my fair share of device driving<BR>&gt; programming.=
 &nbsp;I enjoy helping others track down bugs in their code, and I<BR>&gt; =
love writing idiot-proof tutorials (being the idiot that I am).<BR>&gt;<BR>=
&gt; I'm not afraid to sit down and read thousands of lines of code if that=
's<BR>&gt; what it takes to be up to date with the project. I just want to =
make sure<BR>&gt; I'm not headed in the wrong direction or anything.<BR><BR=
></DIV>Ask what you want to know :)<BR>=0A<DIV><BR>&gt; I remember reading =
a LONG time ago that the ETA for GRUB-2.0 was "November<BR>&gt; 2008," and =
so I expected to start seeing a lot more tutorials devoted to<BR>&gt; helpi=
ng people prepare for it, but this hasn't happened as quickly as I'd<BR>&gt=
; hoped. &nbsp;So I figured I would try to delve into the project and see w=
hat's<BR>&gt; REALLY going on.<BR><BR></DIV>I would assume 2006 but hey :).=
 So basically there are things to be<BR>done. There are different roles of =
developers. Some of them are<BR>developing specific features, and some of t=
hem are trying to catch up<BR>with features of GRUB legacy, and some just t=
rying to follow the<BR>"roadmap" for GRUB 2. Which is kinda zapped at this =
time.<BR><BR>Keypoint here is, what are your interests? What do you want to=
 work on.<BR><BR>Some pointers that we see missing:<BR><BR><A href=3D"https=
://savannah.gnu.org/task/?group=3Dgrub" target=3D_blank
 rel=3Dnofollow>https://savannah.gnu.org/task/?group=3Dgrub</A><BR><A href=
=3D"http://grub.enbug.org/TodoList" target=3D_blank rel=3Dnofollow>http://g=
rub.enbug.org/TodoList</A><BR><BR>Oh.. before you start coding. Better star=
t discussion on this list<BR>because there might be others working on the s=
ame thing, or there might<BR>be some ideas from long term developers how it=
 should be made.<BR>=0A<DIV><BR>&gt; I've only been using linux for a littl=
e over a year, and before that was a<BR>&gt; windows programmer (yes, I'm a=
shamed of my past), so I know I won't be much<BR>&gt; help as far as progra=
mming anything useful anytime soon. &nbsp;I can, however,<BR>&gt; offer to =
seek and hunt down typos or inconsistencies in the code comments,<BR>&gt; t=
hat is unless the grub team is against that idea. &nbsp;I think proper<BR>&=
gt; documentation is the key to any project's long term survival, and I tak=
e<BR>&gt; comments seriously and expect them to be unambiguous and at the s=
ame time<BR>&gt; not superfluous.<BR><BR></DIV>Don't be shamed by your past=
. It is good to have variable development<BR>background.<BR><BR>Documentati=
on for GRUB 2 is missing so I have nothing against updating<BR>that one.<BR=
><BR>However just walking the source code and trying to understand everythi=
ng<BR>&nbsp;might be boring task. So I would prefer that take some of the b=
ugs and<BR>see
 how they work (or why they wont) and then discuss it. Please skip<BR>bug r=
eports about GRUB legacy and look at GRUB 2 issues if you go that path.<BR>=
<BR><A href=3D"https://savannah.gnu.org/bugs/?group=3Dgrub" target=3D_blank=
 rel=3Dnofollow>https://savannah.gnu.org/bugs/?group=3Dgrub</A><BR><BR>Than=
ks,<BR>Vesa J=C3=A4=C3=A4skel=C3=A4inen<BR><BR><BR>________________________=
_______________________<BR>Grub-devel mailing list<BR><A href=3D"mailto:Gru=
b-devel@gnu.org" target=3D_blank rel=3Dnofollow ymailto=3D"mailto:Grub-deve=
l@gnu.org">Grub-devel@gnu.org</A><BR><A href=3D"http://lists.gnu.org/mailma=
n/listinfo/grub-devel" target=3D_blank rel=3Dnofollow>http://lists.gnu.org/=
mailman/listinfo/grub-devel</A><BR></BLOCKQUOTE></DIV><BR></DIV></DIV></BLO=
CKQUOTE></DIV><BR></DIV></DIV></div><br>=0A      <!--6--><hr size=3D1></hr>=
 Add more friends to your messenger and enjoy! <a href=3D"http://in.rd.yaho=
o.com/tagline_messenger_6/*http://messenger.yahoo.com/invite/"> Invite them=
 now.</a></body></html>
--0-2108106561-1228235329=:74144--


