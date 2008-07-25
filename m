Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMKKC-0002SL-Om
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 06:15:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMKK6-0002R4-1N
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:14:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMKK4-0002QL-9Y
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:14:52 -0400
Received: from [199.232.76.173] (port=49681 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMKK2-0002Oj-IC
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:14:50 -0400
Received: from web31602.mail.mud.yahoo.com ([68.142.198.148]:33748)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KMKK1-0008Gh-US
	for grub-devel@gnu.org; Fri, 25 Jul 2008 06:14:50 -0400
Received: (qmail 66863 invoked by uid 60001); 25 Jul 2008 10:14:48 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=NnDWB+r/oDCDODI5YkBqDaZMB4jUWgwcstDKt6So0DBpNO/+blxuwdL2C+V3ivu15GsAcqSFjxLrOjDLTcEJMR3fXPU12Z9mwcRD9A8g6gDG7dwr4oCmzeCt/Bwm/9noT+nAjZ8LYr4wBHi0YpQJYck5/kK56PYjxZp2VAWMqZ4=;
Received: from [202.62.94.130] by web31602.mail.mud.yahoo.com via HTTP;
	Fri, 25 Jul 2008 03:14:48 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Fri, 25 Jul 2008 03:14:48 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1263609706-1216980888=:66833"
Message-ID: <833781.66833.qm@web31602.mail.mud.yahoo.com>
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
X-List-Received-Date: Fri, 25 Jul 2008 10:14:57 -0000

--0-1263609706-1216980888=:66833
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0ASo if I add a module or add a new command,which are the files which I=
 should modify in general and which all gets generated automatically.=0AIs =
this somewhere documented ?=0AWhy is it that hello command is put in a sepa=
rate directory, while lspci is put inside the commands directory.=0AIs ther=
e a specific reason for this.=0AViswesh=0A=0A=0A=0A----- Original Message -=
---=0AFrom: Pavel Roskin <proski@gnu.org>=0ATo: grub-devel@gnu.org=0ASent: =
Friday, 25 July, 2008 11:59:21 AM=0ASubject: Re: Linking=0A=0AQuoting Viswe=
sh S <viswesh_vichu@yahoo.com>:=0A=0A> Hi Pavel,=0A> Could you please attac=
h the modified file ?=0A> Viswesh=0A=0ANo, I'm just giving you an idea what=
 you may be doing wrong.=0A=0A-- =0ARegards,=0APavel Roskin=0A=0A=0A_______=
________________________________________=0AGrub-devel mailing list=0AGrub-d=
evel@gnu.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A=
      Unlimited freedom, unlimited storage. Get it now, on http://help.yaho=
o.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/
--0-1263609706-1216980888=:66833
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><P>Hi,</P>=0A<P>&nbsp;</P>=0A<P>So if I add a module or add a new comm=
and,which are the files which I should modify in general and which all gets=
 generated automatically.</P>=0A<P>&nbsp;</P>=0A<P>Is this somewhere docume=
nted ?</P>=0A<P>&nbsp;</P>=0A<P>Why is it that hello command is put in a se=
parate directory, while lspci is put inside the commands directory.</P>=0A<=
P>&nbsp;</P>=0A<P>Is there a specific reason for this.</P>=0A<P>&nbsp;</P>=
=0A<P>&nbsp;</P>=0A<P>Viswesh</P>=0A<DIV><BR></DIV>=0A<DIV style=3D"FONT-SI=
ZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif"><BR>=0A<DIV style=3D"F=
ONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">----- Original M=
essage ----<BR>From: Pavel Roskin &lt;proski@gnu.org&gt;<BR>To: grub-devel@=
gnu.org<BR>Sent: Friday, 25 July, 2008 11:59:21 AM<BR>Subject: Re: Linking<=
BR><BR>Quoting Viswesh S &lt;<A href=3D"mailto:viswesh_vichu@yahoo.com" yma=
ilto=3D"mailto:viswesh_vichu@yahoo.com">viswesh_vichu@yahoo.com</A>&gt;:<BR=
><BR>&gt; Hi Pavel,<BR>&gt; Could you please attach the modified file ?<BR>=
&gt; Viswesh<BR><BR>No, I'm just giving you an idea what you may be doing w=
rong.<BR><BR>-- <BR>Regards,<BR>Pavel Roskin<BR><BR><BR>___________________=
____________________________<BR>Grub-devel mailing list<BR><A href=3D"mailt=
o:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.=
org</A><BR><A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" tar=
get=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR></DIV>=
</DIV></div><br>=0A=0A=0A      <!--9--><hr size=3D1></hr> Bring your gang t=
ogether. Do your thing. <a href=3D"http://in.rd.yahoo.com/tagline_groups_9/=
*http://in.promos.yahoo.com/groups/">Find your favourite Yahoo! Group.</a><=
/body></html>
--0-1263609706-1216980888=:66833--


