Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRLNC-00078x-Vr
	for mharc-grub-devel@gnu.org; Fri, 08 Aug 2008 02:22:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRLNB-000782-0A
	for grub-devel@gnu.org; Fri, 08 Aug 2008 02:22:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRLN7-00074Q-JY
	for grub-devel@gnu.org; Fri, 08 Aug 2008 02:22:48 -0400
Received: from [199.232.76.173] (port=55890 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRLN7-00074I-Ea
	for grub-devel@gnu.org; Fri, 08 Aug 2008 02:22:45 -0400
Received: from web31602.mail.mud.yahoo.com ([68.142.198.148]:41959)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KRLN6-0001TL-Mk
	for grub-devel@gnu.org; Fri, 08 Aug 2008 02:22:45 -0400
Received: (qmail 86637 invoked by uid 60001); 8 Aug 2008 06:22:41 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=S9b/Md0sjbZ7p/nFyx7IzVclbnkC2PLVvpSgej34ddT0119CXOw6pg+G3WSJfhvBzIKGXguZmyg4vslpglLGvD6VmwLn3vadppPb9LJhKyi0/7i9WbkEDFOkqEqgyj3UxRwVk60aUyoguEMbNcgFXeRkdSHnoZH9ov0YIqo7RtI=;
Received: from [202.62.94.130] by web31602.mail.mud.yahoo.com via HTTP;
	Thu, 07 Aug 2008 23:22:41 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Thu, 7 Aug 2008 23:22:41 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-596137973-1218176561=:86484"
Message-ID: <436844.86484.qm@web31602.mail.mud.yahoo.com>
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
X-List-Received-Date: Fri, 08 Aug 2008 06:22:49 -0000

--0-596137973-1218176561=:86484
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Friday, 8 Aug=
ust, 2008 9:13:09 AM=0ASubject: Re: Windows boot=0A=0AOn Fri, Aug 8, 2008 a=
t 9:58 AM, Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>=0A>=0A> ----- Ori=
ginal Message ----=0A> From: Javier Mart=C3=ADn <lordhabbit@gmail.com>=0A> =
To: The development of GRUB 2 <grub-devel@gnu.org>=0A> Sent: Friday, 8 Augu=
st, 2008 3:56:35 AM=0A> Subject: Re: Windows boot=0A>=0A> Hi again,=0A>=0A>=
 2008/8/7 Viswesh S <viswesh_vichu@yahoo.com>:=0A>> Hi,=0A>>=0A>> I install=
ed ubuntu in the same harddisk(hda) as windows.=0A>>=0A>> After installing =
ubuntu, using grub legacy, I was able to log in to=0A>> windows,=0A>> using=
 the entries, rootnoverify and chainloader +1.=0A>>=0A>> But when I install=
 grub2 and then modify the grub.cfg with the following,=0A>> statements, it=
 is not working, says ...A disk read error occurred ,Press=0A>> Ctrl+Alt+De=
l .=0A>>=0A>> This is my grub.cfg=0A>>=0A>> menuentry "Windows" {=0A>>=C2=
=A0 =C2=A0 set root=3D(hd0,3)=0A>>=C2=A0 =C2=A0 chainloader +1=0A>>=0A>> }=
=0A>>=0A>> My windows file sytem is in NTFS and not vfat=0A>>=0A>> One more=
 thing to check with is, the need of ntfs mod present as part of=0A>> grub2=
.So where exactly that is getting used,though I have tried to load=0A>> the=
=0A>> module ntfs and ntfscomp in grub using insmod in grub menu,...but no=
=0A>> positive results.=0A> The FS only matters if you try to access files =
on the volume, but=0A> chainloader just reads raw sectors from disk, so the=
 FS module does=0A> not matter: you could have an SFS partition for the sak=
e of it and it=0A> would work if the superblock was executable.=0A>>=0A>> W=
hat might be in grub2, which prevents windows to boot.=0A> Hmm... you could=
 try booting (hd1) instead of (hd1,1), i.e. Windows'=0A> MBR instead of its=
 boot sector directly. I'll be back in town tomorrow=0A> night and then I'l=
l be able to look at my own GRUB config file, but=0A> Windows has always be=
en a wild beast to master. For the record, my=0A> tests were with Windows X=
P Home in an Athlon X2 and with Windows XP=0A> x64 on an Athlon 64. Thus, I=
 don't know if Intel CPUs triple-fault on=0A> my code (improbable, because =
it runs on QEMU) or if Windows Vista=0A> (which has a changed boot process)=
 works with it.=0A>=0A>=0A> Hi,=0A>=0A> Windows I am trying to boot is Wind=
ows Server 2003, but anyway that doesnt=0A> matter, as from legacy grub,I a=
m able to boot.This makes it more=0A> interesting, as I feel we are missing=
 some small intricacy in grub2 in this=0A> case.=0A>=0A> Let me also have a=
 look.=0A=0AHi,=0A=0AWhat's the command you use in grub legacy ?=0A=0ABTW, =
you should know that device number of grub2 is not the same as=0Agrub legac=
y, the first partition is (hd0,1) instead of (hd0,0).=0AAnyway, you can use=
 ls to list the current devices.=0A=0A-- =0ABean=0A=0AHi,=0AThe partition n=
umber difference I am aware of.That difference was taken into account.=0AIn=
 the case of grub legacy,the grub.cfg was in this way.=0Amenuentry "Windows=
" {=0Arootnoverify=0Achainloader +1=0A}=0AAs windows is in the 3 partition,=
 using ls (hd0,3) I could see windows files.=0Aso the grub.cfg =0Amenuentry=
 "Win" {=0Achainloader (hd0,3)+1=0A}=0A(or) =0Amenuentry "Win" {=0Aset root=
=3D(hd0,3)=0Achainloader +1=0A}=0ATried both the combinations.But not worki=
ng, getting the message ." A disk read Error occurred=0A=C2=A0=C2=A0=C2=A0 =
=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=
=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=
=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=
=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=
=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=
=A0=C2=A0=C2=A0 Press Ctrl+Alt+Del to restart.=0AI am not sure whether this=
 is a filesystem issue (ntfs) which grub2 is not able to identify as such (=
or) Grub2 is not able to read the boot sector correctly.( As=C2=A0 legacy g=
rub was able to boot quite easily the same thing)=0AI am badly stuck and I =
dont want to go back to legacy grub also.=0AViswesh=0A=0A=0A_______________=
________________________________=0AGrub-devel mailing list=0AGrub-devel@gnu=
.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A      Di=
d you know? You can CHAT without downloading messenger. Go to http://in.web=
messenger.yahoo.com/
--0-596137973-1218176561=:86484
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Friday, 8 August, 2008 9:13:09 AM<BR>Subject: Re: Windows =
boot<BR><BR>On Fri, Aug 8, 2008 at 9:58 AM, Viswesh S &lt;<A href=3D"mailto=
:viswesh_vichu@yahoo.com" ymailto=3D"mailto:viswesh_vichu@yahoo.com">viswes=
h_vichu@yahoo.com</A>&gt; wrote:<BR>&gt;<BR>&gt;<BR>&gt; ----- Original Mes=
sage ----<BR>&gt; From: Javier Mart=C3=ADn &lt;<A href=3D"mailto:lordhabbit=
@gmail.com" ymailto=3D"mailto:lordhabbit@gmail.com">lordhabbit@gmail.com</A=
>&gt;<BR>&gt; To: The development of GRUB 2 &lt;<A href=3D"mailto:grub-deve=
l@gnu.org" ymailto=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</A>&gt;=
<BR>&gt; Sent: Friday, 8 August, 2008 3:56:35 AM<BR>&gt; Subject: Re: Windo=
ws boot<BR>&gt;<BR>&gt; Hi again,<BR>&gt;<BR>&gt; 2008/8/7 Viswesh S &lt;<A=
 href=3D"mailto:viswesh_vichu@yahoo.com"
 ymailto=3D"mailto:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</A>&gt;=
:<BR>&gt;&gt; Hi,<BR>&gt;&gt;<BR>&gt;&gt; I installed ubuntu in the same ha=
rddisk(hda) as windows.<BR>&gt;&gt;<BR>&gt;&gt; After installing ubuntu, us=
ing grub legacy, I was able to log in to<BR>&gt;&gt; windows,<BR>&gt;&gt; u=
sing the entries, rootnoverify and chainloader +1.<BR>&gt;&gt;<BR>&gt;&gt; =
But when I install grub2 and then modify the grub.cfg with the following,<B=
R>&gt;&gt; statements, it is not working, says ...A disk read error occurre=
d ,Press<BR>&gt;&gt; Ctrl+Alt+Del .<BR>&gt;&gt;<BR>&gt;&gt; This is my grub=
.cfg<BR>&gt;&gt;<BR>&gt;&gt; menuentry "Windows" {<BR>&gt;&gt;&nbsp; &nbsp;=
 set root=3D(hd0,3)<BR>&gt;&gt;&nbsp; &nbsp; chainloader +1<BR>&gt;&gt;<BR>=
&gt;&gt; }<BR>&gt;&gt;<BR>&gt;&gt; My windows file sytem is in NTFS and not=
 vfat<BR>&gt;&gt;<BR>&gt;&gt; One more thing to check with is, the need of =
ntfs mod present as part of<BR>&gt;&gt; grub2.So where exactly that is
 getting used,though I have tried to load<BR>&gt;&gt; the<BR>&gt;&gt; modul=
e ntfs and ntfscomp in grub using insmod in grub menu,...but no<BR>&gt;&gt;=
 positive results.<BR>&gt; The FS only matters if you try to access files o=
n the volume, but<BR>&gt; chainloader just reads raw sectors from disk, so =
the FS module does<BR>&gt; not matter: you could have an SFS partition for =
the sake of it and it<BR>&gt; would work if the superblock was executable.<=
BR>&gt;&gt;<BR>&gt;&gt; What might be in grub2, which prevents windows to b=
oot.<BR>&gt; Hmm... you could try booting (hd1) instead of (hd1,1), i.e. Wi=
ndows'<BR>&gt; MBR instead of its boot sector directly. I'll be back in tow=
n tomorrow<BR>&gt; night and then I'll be able to look at my own GRUB confi=
g file, but<BR>&gt; Windows has always been a wild beast to master. For the=
 record, my<BR>&gt; tests were with Windows XP Home in an Athlon X2 and wit=
h Windows XP<BR>&gt; x64 on an Athlon 64. Thus, I don't know if
 Intel CPUs triple-fault on<BR>&gt; my code (improbable, because it runs on=
 QEMU) or if Windows Vista<BR>&gt; (which has a changed boot process) works=
 with it.<BR>&gt;<BR>&gt;<BR>&gt; Hi,<BR>&gt;<BR>&gt; Windows I am trying t=
o boot is Windows Server 2003, but anyway that doesnt<BR>&gt; matter, as fr=
om legacy grub,I am able to boot.This makes it more<BR>&gt; interesting, as=
 I feel we are missing some small intricacy in grub2 in this<BR>&gt; case.<=
BR>&gt;<BR>&gt; Let me also have a look.<BR><BR>Hi,<BR><BR>What's the comma=
nd you use in grub legacy ?<BR><BR>BTW, you should know that device number =
of grub2 is not the same as<BR>grub legacy, the first partition is (hd0,1) =
instead of (hd0,0).<BR>Anyway, you can use ls to list the current devices.<=
BR><BR>-- <BR>Bean<BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: =
arial, helvetica, sans-serif">Hi,</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FO=
NT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">The partition number=
 difference I am aware of.That difference was taken into account.</DIV>=0A<=
DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&n=
bsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, =
sans-serif">In the case of grub legacy,the grub.cfg was in this way.</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">menuentry "Windows" {</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt=
; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"F=
ONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">rootnoverify</DI=
V>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-ser=
if">chainloader +1</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: aria=
l, helvetica, sans-serif">}</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAM=
ILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: =
10pt; FONT-FAMILY: arial, helvetica, sans-serif">As windows is in the 3 par=
tition, using ls (hd0,3) I could see windows files.</DIV>=0A<DIV style=3D"F=
ONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<=
DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">so=
 the grub.cfg </DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FA=
MILY: arial, helvetica, sans-serif">menuentry "Win" {</DIV>=0A<DIV style=3D=
"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">chainloader (hd0,3)+1</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY:=
 arial, helvetica, sans-serif">}</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FON=
T-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">(or) </DIV>=0A<DIV st=
yle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</=
DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-s=
erif">menuentry "Win" {</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY:=
 arial, helvetica, sans-serif">set root=3D(hd0,3)</DIV>=0A<DIV style=3D"FON=
T-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">chainloader +1</DI=
V>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-ser=
if">}</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ari=
al, helvetica, sans-serif">Tried both the combinations.But not working, get=
ting the message ." A disk read Error occurred</DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;&nbsp;&nbsp; &n=
bsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &=
nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; =
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;=
 &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp=
; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbs=
p; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nb=
sp; Press Ctrl+Alt+Del to restart.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; F=
ONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT=
-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">I am not sure wheth=
er this is a filesystem issue (ntfs) which grub2 is not able to identify as=
 such (or) Grub2 is not able to read the boot sector correctly.( As&nbsp; l=
egacy grub was able to boot quite easily the same thing)</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV=
>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-seri=
f">I am badly stuck and I dont want to go back to legacy grub also.</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: =
arial, helvetica, sans-serif">Viswesh</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt=
; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"F=
ONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<=
DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&n=
bsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, =
sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: aria=
l, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FON=
T-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV s=
tyle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;<=
/DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-=
serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, he=
lvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAM=
ILY: arial, helvetica, sans-serif"><BR><BR>________________________________=
_______________<BR>Grub-devel mailing list<BR><A href=3D"mailto:Grub-devel@=
gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR><A=
 href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blank>=
http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></DIV></DIV></div><=
br>=0A=0A=0A=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimite=
d storage. <a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.ya=
hoo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></bod=
y></html>
--0-596137973-1218176561=:86484--


