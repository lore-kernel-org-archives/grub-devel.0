Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRNT6-0007iO-65
	for mharc-grub-devel@gnu.org; Fri, 08 Aug 2008 04:37:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRNT3-0007gF-9f
	for grub-devel@gnu.org; Fri, 08 Aug 2008 04:37:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRNT1-0007eQ-Dv
	for grub-devel@gnu.org; Fri, 08 Aug 2008 04:36:59 -0400
Received: from [199.232.76.173] (port=36208 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRNT0-0007dz-By
	for grub-devel@gnu.org; Fri, 08 Aug 2008 04:36:58 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:24983)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KRNSz-0007Kb-VM
	for grub-devel@gnu.org; Fri, 08 Aug 2008 04:36:58 -0400
Received: (qmail 92543 invoked by uid 60001); 8 Aug 2008 06:50:15 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=rL39AFiqu/9UtpLKza7PDjK41cfvTSvlqKIwOpPEgMRHhDp3rMo/Vu8GaSSJSMSbjrBpI1b5Voxfhtjc3Jk89+AsYgzMA4DTgnoPa6oKDzSDezQ0wLbdOiYmfVy8HWrVn2JPrWM+3FT8hU8a8SzcenL3rsi296Ux7YMTHmQvslc=;
Received: from [202.62.94.130] by web31601.mail.mud.yahoo.com via HTTP;
	Thu, 07 Aug 2008 23:50:14 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Thu, 7 Aug 2008 23:50:14 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1880426090-1218178214=:90397"
Message-ID: <675279.90397.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows boot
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
X-List-Received-Date: Fri, 08 Aug 2008 08:37:01 -0000

--0-1880426090-1218178214=:90397
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Friday, 8 Aug=
ust, 2008 12:10:24 PM=0ASubject: Re: Windows boot=0A=0AOn Fri, Aug 8, 2008 =
at 2:22 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>=0A>=0A> ----- Or=
iginal Message ----=0A> From: Bean <bean123ch@gmail.com>=0A> To: The develo=
pment of GRUB 2 <grub-devel@gnu.org>=0A> Sent: Friday, 8 August, 2008 9:13:=
09 AM=0A> Subject: Re: Windows boot=0A>=0A> On Fri, Aug 8, 2008 at 9:58 AM,=
 Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>>=0A>>=0A>> ----- Original M=
essage ----=0A>> From: Javier Mart=C3=ADn <lordhabbit@gmail.com>=0A>> To: T=
he development of GRUB 2 <grub-devel@gnu.org>=0A>> Sent: Friday, 8 August, =
2008 3:56:35 AM=0A>> Subject: Re: Windows boot=0A>>=0A>> Hi again,=0A>>=0A>=
> 2008/8/7 Viswesh S <viswesh_vichu@yahoo.com>:=0A>>> Hi,=0A>>>=0A>>> I ins=
talled ubuntu in the same harddisk(hda) as windows.=0A>>>=0A>>> After insta=
lling ubuntu, using grub legacy, I was able to log in to=0A>>> windows,=0A>=
>> using the entries, rootnoverify and chainloader +1.=0A>>>=0A>>> But when=
 I install grub2 and then modify the grub.cfg with the following,=0A>>> sta=
tements, it is not working, says ...A disk read error occurred ,Press=0A>>>=
 Ctrl+Alt+Del .=0A>>>=0A>>> This is my grub.cfg=0A>>>=0A>>> menuentry "Wind=
ows" {=0A>>>=C2=A0 =C2=A0 set root=3D(hd0,3)=0A>>>=C2=A0 =C2=A0 chainloader=
 +1=0A>>>=0A>>> }=0A>>>=0A>>> My windows file sytem is in NTFS and not vfat=
=0A>>>=0A>>> One more thing to check with is, the need of ntfs mod present =
as part of=0A>>> grub2.So where exactly that is getting used,though I have =
tried to load=0A>>> the=0A>>> module ntfs and ntfscomp in grub using insmod=
 in grub menu,...but no=0A>>> positive results.=0A>> The FS only matters if=
 you try to access files on the volume, but=0A>> chainloader just reads raw=
 sectors from disk, so the FS module does=0A>> not matter: you could have a=
n SFS partition for the sake of it and it=0A>> would work if the superblock=
 was executable.=0A>>>=0A>>> What might be in grub2, which prevents windows=
 to boot.=0A>> Hmm... you could try booting (hd1) instead of (hd1,1), i.e. =
Windows'=0A>> MBR instead of its boot sector directly. I'll be back in town=
 tomorrow=0A>> night and then I'll be able to look at my own GRUB config fi=
le, but=0A>> Windows has always been a wild beast to master. For the record=
, my=0A>> tests were with Windows XP Home in an Athlon X2 and with Windows =
XP=0A>> x64 on an Athlon 64. Thus, I don't know if Intel CPUs triple-fault =
on=0A>> my code (improbable, because it runs on QEMU) or if Windows Vista=
=0A>> (which has a changed boot process) works with it.=0A>>=0A>>=0A>> Hi,=
=0A>>=0A>> Windows I am trying to boot is Windows Server 2003, but anyway t=
hat doesnt=0A>> matter, as from legacy grub,I am able to boot.This makes it=
 more=0A>> interesting, as I feel we are missing some small intricacy in gr=
ub2 in=0A>> this=0A>> case.=0A>>=0A>> Let me also have a look.=0A>=0A> Hi,=
=0A>=0A> What's the command you use in grub legacy ?=0A>=0A> BTW, you shoul=
d know that device number of grub2 is not the same as=0A> grub legacy, the =
first partition is (hd0,1) instead of (hd0,0).=0A> Anyway, you can use ls t=
o list the current devices.=0A>=0A> --=0A> Bean=0A> Hi,=0A>=0A> The partiti=
on number difference I am aware of.That difference was taken into=0A> accou=
nt.=0A>=0A> In the case of grub legacy,the grub.cfg was in this way.=0A>=0A=
> menuentry "Windows" {=0A>=0A> rootnoverify=0A> chainloader +1=0A> }=0A>=
=0A> As windows is in the 3 partition, using ls (hd0,3) I could see windows=
=0A> files.=0A>=0A> so the grub.cfg=0A>=0A> menuentry "Win" {=0A>=0A> chain=
loader (hd0,3)+1=0A> }=0A>=0A> (or)=0A>=0A> menuentry "Win" {=0A> set root=
=3D(hd0,3)=0A> chainloader +1=0A> }=0A>=0A> Tried both the combinations.But=
 not working, getting the message ." A disk=0A> read Error occurred=0A>=0A>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 Press Ctrl+Alt+Del to restart.=0A>=0A> I am not sure whether thi=
s is a filesystem issue (ntfs) which grub2 is not=0A> able to identify as s=
uch (or) Grub2 is not able to read the boot sector=0A> correctly.( As=C2=A0=
 legacy grub was able to boot quite easily the same thing)=0A>=0A> I am bad=
ly stuck and I dont want to go back to legacy grub also.=0A=0AHi,=0A=0AI th=
ink it's not related to ntfs, chainloader command read the first=0Asector, =
it doesn't matter what file system is used.=0A=0ABut I do remember a small =
issue with chainloader command of grub2, the=0Apartition entry pointed to b=
y %esi is not correct, I wonder if this=0Ahave something to do with your pr=
oblem.=0A=0AHi,=0AThanks,let me have a look at the chainloader command in g=
rub2 and in legacy grub.=0ACould you let me know the issue which you faced =
in the chainloader command.=0AViswesh=0A=0A-- =0ABean=0A=0A=0A=0A__________=
_____________________________________=0AGrub-devel mailing list=0AGrub-deve=
l@gnu.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A   =
   Unlimited freedom, unlimited storage. Get it now, on http://help.yahoo.c=
om/l/in/yahoo/mail/yahoomail/tools/tools-08.html/
--0-1880426090-1218178214=:90397
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Friday, 8 August, 2008 12:10:24 PM<BR>Subject: Re: Windows=
 boot<BR><BR>On Fri, Aug 8, 2008 at 2:22 PM, Viswesh S &lt;<A href=3D"mailt=
o:viswesh_vichu@yahoo.com" ymailto=3D"mailto:viswesh_vichu@yahoo.com">viswe=
sh_vichu@yahoo.com</A>&gt; wrote:<BR>&gt;<BR>&gt;<BR>&gt; ----- Original Me=
ssage ----<BR>&gt; From: Bean &lt;<A href=3D"mailto:bean123ch@gmail.com" ym=
ailto=3D"mailto:bean123ch@gmail.com">bean123ch@gmail.com</A>&gt;<BR>&gt; To=
: The development of GRUB 2 &lt;<A href=3D"mailto:grub-devel@gnu.org" ymail=
to=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</A>&gt;<BR>&gt; Sent: F=
riday, 8 August, 2008 9:13:09 AM<BR>&gt; Subject: Re: Windows boot<BR>&gt;<=
BR>&gt; On Fri, Aug 8, 2008 at 9:58 AM, Viswesh S &lt;<A href=3D"mailto:vis=
wesh_vichu@yahoo.com"
 ymailto=3D"mailto:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</A>&gt;=
 wrote:<BR>&gt;&gt;<BR>&gt;&gt;<BR>&gt;&gt; ----- Original Message ----<BR>=
&gt;&gt; From: Javier Mart=C3=ADn &lt;<A href=3D"mailto:lordhabbit@gmail.co=
m" ymailto=3D"mailto:lordhabbit@gmail.com">lordhabbit@gmail.com</A>&gt;<BR>=
&gt;&gt; To: The development of GRUB 2 &lt;<A href=3D"mailto:grub-devel@gnu=
.org" ymailto=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</A>&gt;<BR>&=
gt;&gt; Sent: Friday, 8 August, 2008 3:56:35 AM<BR>&gt;&gt; Subject: Re: Wi=
ndows boot<BR>&gt;&gt;<BR>&gt;&gt; Hi again,<BR>&gt;&gt;<BR>&gt;&gt; 2008/8=
/7 Viswesh S &lt;<A href=3D"mailto:viswesh_vichu@yahoo.com" ymailto=3D"mail=
to:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</A>&gt;:<BR>&gt;&gt;&gt=
; Hi,<BR>&gt;&gt;&gt;<BR>&gt;&gt;&gt; I installed ubuntu in the same harddi=
sk(hda) as windows.<BR>&gt;&gt;&gt;<BR>&gt;&gt;&gt; After installing ubuntu=
, using grub legacy, I was able to log in to<BR>&gt;&gt;&gt; windows,<BR>&g=
t;&gt;&gt;
 using the entries, rootnoverify and chainloader +1.<BR>&gt;&gt;&gt;<BR>&gt=
;&gt;&gt; But when I install grub2 and then modify the grub.cfg with the fo=
llowing,<BR>&gt;&gt;&gt; statements, it is not working, says ...A disk read=
 error occurred ,Press<BR>&gt;&gt;&gt; Ctrl+Alt+Del .<BR>&gt;&gt;&gt;<BR>&g=
t;&gt;&gt; This is my grub.cfg<BR>&gt;&gt;&gt;<BR>&gt;&gt;&gt; menuentry "W=
indows" {<BR>&gt;&gt;&gt;&nbsp; &nbsp; set root=3D(hd0,3)<BR>&gt;&gt;&gt;&n=
bsp; &nbsp; chainloader +1<BR>&gt;&gt;&gt;<BR>&gt;&gt;&gt; }<BR>&gt;&gt;&gt=
;<BR>&gt;&gt;&gt; My windows file sytem is in NTFS and not vfat<BR>&gt;&gt;=
&gt;<BR>&gt;&gt;&gt; One more thing to check with is, the need of ntfs mod =
present as part of<BR>&gt;&gt;&gt; grub2.So where exactly that is getting u=
sed,though I have tried to load<BR>&gt;&gt;&gt; the<BR>&gt;&gt;&gt; module =
ntfs and ntfscomp in grub using insmod in grub menu,...but no<BR>&gt;&gt;&g=
t; positive results.<BR>&gt;&gt; The FS only matters if you try to
 access files on the volume, but<BR>&gt;&gt; chainloader just reads raw sec=
tors from disk, so the FS module does<BR>&gt;&gt; not matter: you could hav=
e an SFS partition for the sake of it and it<BR>&gt;&gt; would work if the =
superblock was executable.<BR>&gt;&gt;&gt;<BR>&gt;&gt;&gt; What might be in=
 grub2, which prevents windows to boot.<BR>&gt;&gt; Hmm... you could try bo=
oting (hd1) instead of (hd1,1), i.e. Windows'<BR>&gt;&gt; MBR instead of it=
s boot sector directly. I'll be back in town tomorrow<BR>&gt;&gt; night and=
 then I'll be able to look at my own GRUB config file, but<BR>&gt;&gt; Wind=
ows has always been a wild beast to master. For the record, my<BR>&gt;&gt; =
tests were with Windows XP Home in an Athlon X2 and with Windows XP<BR>&gt;=
&gt; x64 on an Athlon 64. Thus, I don't know if Intel CPUs triple-fault on<=
BR>&gt;&gt; my code (improbable, because it runs on QEMU) or if Windows Vis=
ta<BR>&gt;&gt; (which has a changed boot process) works with
 it.<BR>&gt;&gt;<BR>&gt;&gt;<BR>&gt;&gt; Hi,<BR>&gt;&gt;<BR>&gt;&gt; Window=
s I am trying to boot is Windows Server 2003, but anyway that doesnt<BR>&gt=
;&gt; matter, as from legacy grub,I am able to boot.This makes it more<BR>&=
gt;&gt; interesting, as I feel we are missing some small intricacy in grub2=
 in<BR>&gt;&gt; this<BR>&gt;&gt; case.<BR>&gt;&gt;<BR>&gt;&gt; Let me also =
have a look.<BR>&gt;<BR>&gt; Hi,<BR>&gt;<BR>&gt; What's the command you use=
 in grub legacy ?<BR>&gt;<BR>&gt; BTW, you should know that device number o=
f grub2 is not the same as<BR>&gt; grub legacy, the first partition is (hd0=
,1) instead of (hd0,0).<BR>&gt; Anyway, you can use ls to list the current =
devices.<BR>&gt;<BR>&gt; --<BR>&gt; Bean<BR>&gt; Hi,<BR>&gt;<BR>&gt; The pa=
rtition number difference I am aware of.That difference was taken into<BR>&=
gt; account.<BR>&gt;<BR>&gt; In the case of grub legacy,the grub.cfg was in=
 this way.<BR>&gt;<BR>&gt; menuentry "Windows" {<BR>&gt;<BR>&gt;
 rootnoverify<BR>&gt; chainloader +1<BR>&gt; }<BR>&gt;<BR>&gt; As windows i=
s in the 3 partition, using ls (hd0,3) I could see windows<BR>&gt; files.<B=
R>&gt;<BR>&gt; so the grub.cfg<BR>&gt;<BR>&gt; menuentry "Win" {<BR>&gt;<BR=
>&gt; chainloader (hd0,3)+1<BR>&gt; }<BR>&gt;<BR>&gt; (or)<BR>&gt;<BR>&gt; =
menuentry "Win" {<BR>&gt; set root=3D(hd0,3)<BR>&gt; chainloader +1<BR>&gt;=
 }<BR>&gt;<BR>&gt; Tried both the combinations.But not working, getting the=
 message ." A disk<BR>&gt; read Error occurred<BR>&gt;<BR>&gt;&nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Pres=
s Ctrl+Alt+Del to restart.<BR>&gt;<BR>&gt; I am not sure whether this is a =
filesystem issue (ntfs) which grub2 is not<BR>&gt; able to identify as such=
 (or) Grub2 is not able to read the boot sector<BR>&gt; correctly.( As&nbsp=
; legacy grub was able to boot quite easily the same thing)<BR>&gt;<BR>&gt;=
 I am badly stuck and I dont want to go back to legacy grub
 also.<BR><BR>Hi,<BR><BR>I think it's not related to ntfs, chainloader comm=
and read the first<BR>sector, it doesn't matter what file system is used.<B=
R><BR>But I do remember a small issue with chainloader command of grub2, th=
e<BR>partition entry pointed to by %esi is not correct, I wonder if this<BR=
>have something to do with your problem.<BR></DIV>=0A<DIV style=3D"FONT-SIZ=
E: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV sty=
le=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Hi,</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">Thanks,let me have a look at the chainloader command in gru=
b2 and in legacy grub.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: =
arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">Could you let me know the issue=
 which you faced in the chainloader command.</DIV>=0A<DIV style=3D"FONT-SIZ=
E: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV sty=
le=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Viswesh</=
DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-s=
erif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, hel=
vetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMI=
LY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 1=
0pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV=
>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-seri=
f">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvet=
ica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY:=
 arial, helvetica, sans-serif"><BR>-- <BR>Bean<BR><BR></DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV=
>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-seri=
f"><BR>_______________________________________________<BR>Grub-devel mailin=
g list<BR><A href=3D"mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-deve=
l@gnu.org">Grub-devel@gnu.org</A><BR><A href=3D"http://lists.gnu.org/mailma=
n/listinfo/grub-devel" target=3D_blank>http://lists.gnu.org/mailman/listinf=
o/grub-devel</A><BR></DIV></DIV></div><br>=0A=0A=0A      <!--1--><hr size=
=3D1></hr> Bollywood news, movie reviews, film trailers and more! <a href=
=3D"http://in.rd.yahoo.com/tagline_movies_1/*http://in.movies.yahoo.com/?wm=
=3Dn/"> Click here.</a></body></html>
--0-1880426090-1218178214=:90397--


