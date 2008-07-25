Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMKS5-0004NJ-43
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 06:23:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMKRz-0004MF-CK
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:23:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMKRw-0004Ld-4C
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:23:02 -0400
Received: from [199.232.76.173] (port=48354 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMKRu-0004LS-RP
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:22:59 -0400
Received: from web31605.mail.mud.yahoo.com ([68.142.198.151]:27901)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KMKRu-0001GK-Hm
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:22:58 -0400
Received: (qmail 36131 invoked by uid 60001); 25 Jul 2008 10:22:57 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=Xl4Viza9M240JLuO+wAid8IRM/sVLTLHVHpj4U7rmYlM4khkbx3hn6tVu7kQEjiDdEXgSveTIjiVYzeImdXNI27PyUITLwKTp7IawycrvaiPkyAbxMze0OMGpy8qJY8DNwQhh+fZT08Vp5hK0yixnkTipbGNK4bL4q+IFZVKntU=;
Received: from [202.62.94.130] by web31605.mail.mud.yahoo.com via HTTP;
	Fri, 25 Jul 2008 03:22:57 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Fri, 25 Jul 2008 03:22:57 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-2059273091-1216981377=:36100"
Message-ID: <561595.36100.qm@web31605.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Linking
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
X-List-Received-Date: Fri, 25 Jul 2008 10:23:04 -0000

--0-2059273091-1216981377=:36100
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The reason for hello to be put in a directory because it is a module and no=
t a simple command.Understood myself=0A=0A=0A=0A----- Original Message ----=
=0AFrom: Viswesh S <viswesh_vichu@yahoo.com>=0ATo: The development of GRUB =
2 <grub-devel@gnu.org>=0ASent: Friday, 25 July, 2008 3:44:48 PM=0ASubject: =
Re: Linking=0A=0A=0AHi,=0A=C2=A0=0ASo if I add a module or add a new comman=
d,which are the files which I should modify in general and which all gets g=
enerated automatically.=0A=C2=A0=0AIs this somewhere documented ?=0A=C2=A0=
=0AWhy is it that hello command is put in a separate directory, while lspci=
 is put inside the commands directory.=0A=C2=A0=0AIs there a specific reaso=
n for this.=0A=C2=A0=0A=C2=A0=0AViswesh=0A=0A=0A=0A----- Original Message -=
---=0AFrom: Pavel Roskin <proski@gnu.org>=0ATo: grub-devel@gnu.org=0ASent: =
Friday, 25 July, 2008 11:59:21 AM=0ASubject: Re: Linking=0A=0AQuoting Viswe=
sh S <viswesh_vichu@yahoo.com>:=0A=0A> Hi Pavel,=0A> Could you please attac=
h the modified file ?=0A> Viswesh=0A=0ANo, I'm just giving you an idea what=
 you may be doing wrong.=0A=0A-- =0ARegards,=0APavel Roskin=0A=0A=0A_______=
________________________________________=0AGrub-devel mailing list=0AGrub-d=
evel@gnu.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A______=
__________________________=0ABring your gang together. Do your thing. Find =
your favourite Yahoo! Group.=0A=0A=0A      Forgot the famous last words? Ac=
cess your message archive online at http://in.webmessenger.yahoo.com/
--0-2059273091-1216981377=:36100
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt">The reason for hello to be put in a directory because it is a module a=
nd not a simple command.Understood myself=0A<DIV><BR></DIV>=0A<DIV style=3D=
"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif"><BR>=0A<DIV st=
yle=3D"FONT-SIZE: 12pt; FONT-FAMILY: times new roman, new york, times, seri=
f">----- Original Message ----<BR>From: Viswesh S &lt;viswesh_vichu@yahoo.c=
om&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.org&gt;<BR>Sent:=
 Friday, 25 July, 2008 3:44:48 PM<BR>Subject: Re: Linking<BR><BR>=0A<DIV st=
yle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">=0A<P>Hi=
,</P>=0A<P>&nbsp;</P>=0A<P>So if I add a module or add a new command,which =
are the files which I should modify in general and which all gets generated=
 automatically.</P>=0A<P>&nbsp;</P>=0A<P>Is this somewhere documented ?</P>=
=0A<P>&nbsp;</P>=0A<P>Why is it that hello command is put in a separate dir=
ectory, while lspci is put inside the commands directory.</P>=0A<P>&nbsp;</=
P>=0A<P>Is there a specific reason for this.</P>=0A<P>&nbsp;</P>=0A<P>&nbsp=
;</P>=0A<P>Viswesh</P>=0A<DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; F=
ONT-FAMILY: arial, helvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 1=
0pt; FONT-FAMILY: arial, helvetica, sans-serif">----- Original Message ----=
<BR>From: Pavel Roskin &lt;proski@gnu.org&gt;<BR>To: grub-devel@gnu.org<BR>=
Sent: Friday, 25 July, 2008 11:59:21 AM<BR>Subject: Re: Linking<BR><BR>Quot=
ing Viswesh S &lt;<A href=3D"mailto:viswesh_vichu@yahoo.com" target=3D_blan=
k rel=3Dnofollow ymailto=3D"mailto:viswesh_vichu@yahoo.com">viswesh_vichu@y=
ahoo.com</A>&gt;:<BR><BR>&gt; Hi Pavel,<BR>&gt; Could you please attach the=
 modified file ?<BR>&gt; Viswesh<BR><BR>No, I'm just giving you an idea wha=
t you may be doing wrong.<BR><BR>-- <BR>Regards,<BR>Pavel Roskin<BR><BR><BR=
>_______________________________________________<BR>Grub-devel mailing list=
<BR><A href=3D"mailto:Grub-devel@gnu.org" target=3D_blank rel=3Dnofollow ym=
ailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR><A href=3D"ht=
tp://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blank
 rel=3Dnofollow>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></D=
IV></DIV></DIV><BR>=0A<HR SIZE=3D1>=0ABring your gang together. Do your thi=
ng. <A href=3D"http://in.rd.yahoo.com/tagline_groups_9/*http://in.promos.ya=
hoo.com/groups/" target=3D_blank rel=3Dnofollow>Find your favourite Yahoo! =
Group.</A></DIV></DIV></div><br>=0A=0A=0A      <!--1--><hr size=3D1></hr> D=
ownload prohibited? No problem. <a href=3D"http://in.rd.yahoo.com/tagline_w=
ebmessenger_1/*http://in.webmessenger.yahoo.com/">CHAT</a> from any browser=
, without download.</body></html>
--0-2059273091-1216981377=:36100--


