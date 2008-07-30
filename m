Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOGV5-0008FA-M5
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:34:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOGV2-0008Eu-SQ
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:34:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOGV0-0008EX-K1
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:34:12 -0400
Received: from [199.232.76.173] (port=59204 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOGV0-0008EO-D2
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:34:10 -0400
Received: from web31606.mail.mud.yahoo.com ([68.142.198.152]:43306)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KOGV0-0007vh-2N
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:34:10 -0400
Received: (qmail 62052 invoked by uid 60001); 30 Jul 2008 18:34:09 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=q6cgKjKH1aF7Sqxi566CYoceUTysV8qHvfLjdZV0ceA8sOZwGmCZrkN9fU+IFpSt9x1ULP8ZfvBAtPrvgPzW3I2LB+RYl7eQANq7dHbQMPhdRwDCN/AqwxfbxLzbjKkJjADAVr4T49RDOY7M/Q3ZCziOUeMPIQXqluW4wwMpfp0=;
Received: from [202.62.94.130] by web31606.mail.mud.yahoo.com via HTTP;
	Wed, 30 Jul 2008 11:34:09 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Wed, 30 Jul 2008 11:34:09 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1601137991-1217442849=:62023"
Message-ID: <408647.62023.qm@web31606.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows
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
X-List-Received-Date: Wed, 30 Jul 2008 18:34:13 -0000

--0-1601137991-1217442849=:62023
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I had tried the grub configuration which you have suggested before, from th=
e wiki.=0ABut still there wasnt any use :(=0AViswesh=0A=0A=0A=0A----- Origi=
nal Message ----=0AFrom: Javier Mart=C3=ADn <lordhabbit@gmail.com>=0ATo: Th=
e development of GRUB 2 <grub-devel@gnu.org>=0ASent: Wednesday, 30 July, 20=
08 11:59:34 PM=0ASubject: Re: Windows=0A=0A2008/7/30 Viswesh S <viswesh_vic=
hu@yahoo.com>:=0A> The problem is that, I am not able to boot windows by th=
is configuration.=0A>=0A>=0A>=0A> I am getting the error=0A>=0A>=0A>=0A> "A=
 disk read Error Occurred"=0A>=0A>=0A>=0A> If I make the windows disk as th=
e first boot device,then windows is coming=0A> up properly.=0ADrivemap modu=
le to the rescue!! ^^=0AHoping to resurrect the discussion about it, I deve=
loped the module=0Afor just that purpose: I have a similar configuration, i=
n which=0AWindows refuses to boot if its drive is not "the first BIOS drive=
".=0A=0AIn some cases and versions of Windows you can make it work without =
the=0Adrivemap module with:=0Amenuentry "Windows" {=0A=C2=A0 =C2=A0 set roo=
t=3D(hd1,1)=0A=C2=A0 =C2=A0 chainloader +1=0A}=0ABut not all versions of NT=
LDR obey the "boot drive" parameter passed=0Ain DL: in GRUB legacy, this wa=
s solved by the "map" command which made=0AWindows believed it was booting =
from the first BIOS drive by=0Aintercepting all BIOS I/O calls and mapping =
the drive numbers - the=0Aproposed "drivemap" module does the same in GRUB2=
, but it's not been=0Aaccepted yet (ahem xD).=0A=0A>=0A>=0A>=0A> Hence I fe=
el this is something to do with the grub2 configuration which is=0A> missin=
g.=0A>=0A>=0A>=0A> If any needs any information(about my machine) to config=
ure grub2 for=0A> windows,please let me know.=0A>=0A>=0A>=0A> Regards,=0A>=
=0A>=0A>=0A> Viswesh=0A>=0A> ----- Original Message ----=0A> From: Pavel Ro=
skin <proski@gnu.org>=0A> To: The development of GRUB 2 <grub-devel@gnu.org=
>=0A> Sent: Wednesday, 30 July, 2008 11:39:56 PM=0A> Subject: Re: Windows=
=0A>=0A> On Wed, 2008-07-30 at 11:00 -0700, Viswesh S wrote:=0A>> menuentry=
 "Windows" {=0A>>=C2=A0 =C2=A0 chainloader (hd1,1)+1=0A>> }=0A>>=0A>> Is al=
l this is sufficient or is there anything else I should add.=0A>=0A> I thin=
k you are better off describing the problem, not asking others to=0A> guess=
 what could be wrong without knowing what the problem is.=0A>=0A> --=0A> Re=
gards,=0A> Pavel Roskin=0A>=0A>=0A> _______________________________________=
________=0A> Grub-devel mailing list=0A> Grub-devel@gnu.org=0A> http://list=
s.gnu.org/mailman/listinfo/grub-devel=0A>=0A> _____________________________=
___=0A> Add more friends to your messenger and enjoy! Invite them now.=0A> =
_______________________________________________=0A> Grub-devel mailing list=
=0A> Grub-devel@gnu.org=0A> http://lists.gnu.org/mailman/listinfo/grub-deve=
l=0A>=0A>=0A=0A=0A_______________________________________________=0AGrub-de=
vel mailing list=0AGrub-devel@gnu.org=0Ahttp://lists.gnu.org/mailman/listin=
fo/grub-devel=0A=0A=0A=0A      Did you know? You can CHAT without downloadi=
ng messenger. Go to http://in.webmessenger.yahoo.com/
--0-1601137991-1217442849=:62023
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV>I had tried the grub configuration which you have suggested befor=
e, from the wiki.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>But still there wasnt an=
y use :(</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Viswesh<BR></DIV>=0A<DIV style=3D=
"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif"><BR>=0A<DIV st=
yle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">----- Or=
iginal Message ----<BR>From: Javier Mart=C3=ADn &lt;lordhabbit@gmail.com&gt=
;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.org&gt;<BR>Sent: Wedn=
esday, 30 July, 2008 11:59:34 PM<BR>Subject: Re: Windows<BR><BR>2008/7/30 V=
iswesh S &lt;<A href=3D"mailto:viswesh_vichu@yahoo.com" ymailto=3D"mailto:v=
iswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</A>&gt;:<BR>&gt; The proble=
m is that, I am not able to boot windows by this configuration.<BR>&gt;<BR>=
&gt;<BR>&gt;<BR>&gt; I am getting the error<BR>&gt;<BR>&gt;<BR>&gt;<BR>&gt;=
 "A disk read Error Occurred"<BR>&gt;<BR>&gt;<BR>&gt;<BR>&gt; If I make the=
 windows disk as the first boot device,then windows is coming<BR>&gt; up pr=
operly.<BR>Drivemap module to the rescue!! ^^<BR>Hoping to resurrect the di=
scussion about it, I developed the module<BR>for just that purpose: I have =
a similar configuration, in which<BR>Windows refuses to boot if its
 drive is not "the first BIOS drive".<BR><BR>In some cases and versions of =
Windows you can make it work without the<BR>drivemap module with:<BR>menuen=
try "Windows" {<BR>&nbsp; &nbsp; set root=3D(hd1,1)<BR>&nbsp; &nbsp; chainl=
oader +1<BR>}<BR>But not all versions of NTLDR obey the "boot drive" parame=
ter passed<BR>in DL: in GRUB legacy, this was solved by the "map" command w=
hich made<BR>Windows believed it was booting from the first BIOS drive by<B=
R>intercepting all BIOS I/O calls and mapping the drive numbers - the<BR>pr=
oposed "drivemap" module does the same in GRUB2, but it's not been<BR>accep=
ted yet (ahem xD).<BR><BR>&gt;<BR>&gt;<BR>&gt;<BR>&gt; Hence I feel this is=
 something to do with the grub2 configuration which is<BR>&gt; missing.<BR>=
&gt;<BR>&gt;<BR>&gt;<BR>&gt; If any needs any information(about my machine)=
 to configure grub2 for<BR>&gt; windows,please let me know.<BR>&gt;<BR>&gt;=
<BR>&gt;<BR>&gt; Regards,<BR>&gt;<BR>&gt;<BR>&gt;<BR>&gt;
 Viswesh<BR>&gt;<BR>&gt; ----- Original Message ----<BR>&gt; From: Pavel Ro=
skin &lt;<A href=3D"mailto:proski@gnu.org" ymailto=3D"mailto:proski@gnu.org=
">proski@gnu.org</A>&gt;<BR>&gt; To: The development of GRUB 2 &lt;<A href=
=3D"mailto:grub-devel@gnu.org" ymailto=3D"mailto:grub-devel@gnu.org">grub-d=
evel@gnu.org</A>&gt;<BR>&gt; Sent: Wednesday, 30 July, 2008 11:39:56 PM<BR>=
&gt; Subject: Re: Windows<BR>&gt;<BR>&gt; On Wed, 2008-07-30 at 11:00 -0700=
, Viswesh S wrote:<BR>&gt;&gt; menuentry "Windows" {<BR>&gt;&gt;&nbsp; &nbs=
p; chainloader (hd1,1)+1<BR>&gt;&gt; }<BR>&gt;&gt;<BR>&gt;&gt; Is all this =
is sufficient or is there anything else I should add.<BR>&gt;<BR>&gt; I thi=
nk you are better off describing the problem, not asking others to<BR>&gt; =
guess what could be wrong without knowing what the problem is.<BR>&gt;<BR>&=
gt; --<BR>&gt; Regards,<BR>&gt; Pavel Roskin<BR>&gt;<BR>&gt;<BR>&gt; ______=
_________________________________________<BR>&gt; Grub-devel mailing
 list<BR>&gt; <A href=3D"mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-=
devel@gnu.org">Grub-devel@gnu.org</A><BR>&gt; <A href=3D"http://lists.gnu.o=
rg/mailman/listinfo/grub-devel" target=3D_blank>http://lists.gnu.org/mailma=
n/listinfo/grub-devel</A><BR>&gt;<BR>&gt; ________________________________<=
BR>&gt; Add more friends to your messenger and enjoy! Invite them now.<BR>&=
gt; _______________________________________________<BR>&gt; Grub-devel mail=
ing list<BR>&gt; <A href=3D"mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Gr=
ub-devel@gnu.org">Grub-devel@gnu.org</A><BR>&gt; <A href=3D"http://lists.gn=
u.org/mailman/listinfo/grub-devel" target=3D_blank>http://lists.gnu.org/mai=
lman/listinfo/grub-devel</A><BR>&gt;<BR>&gt;<BR><BR><BR>___________________=
____________________________<BR>Grub-devel mailing list<BR><A href=3D"mailt=
o:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.=
org</A><BR><A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel"
 target=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></=
DIV></DIV></div><br>=0A=0A=0A      <!--1--><hr size=3D1></hr> Bollywood new=
s, movie reviews, film trailers and more! <a href=3D"http://in.rd.yahoo.com=
/tagline_movies_1/*http://in.movies.yahoo.com/?wm=3Dn/"> Click here.</a></b=
ody></html>
--0-1601137991-1217442849=:62023--


