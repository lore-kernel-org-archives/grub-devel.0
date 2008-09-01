Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka6xR-0007Q8-JN
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 06:48:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka6xP-0007N8-5E
	for grub-devel@gnu.org; Mon, 01 Sep 2008 06:48:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka6xO-0007MK-CW
	for grub-devel@gnu.org; Mon, 01 Sep 2008 06:48:26 -0400
Received: from [199.232.76.173] (port=50989 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka6xO-0007M4-64
	for grub-devel@gnu.org; Mon, 01 Sep 2008 06:48:26 -0400
Received: from web31601.mail.mud.yahoo.com ([68.142.198.147]:32544)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1Ka6xN-0002rk-IM
	for grub-devel@gnu.org; Mon, 01 Sep 2008 06:48:25 -0400
Received: (qmail 304 invoked by uid 60001); 1 Sep 2008 10:48:24 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=hrcn70W97TumLVcgWkIs4CE3pjLOKfwuEMh71SXZDqy47RJgexqbVylmaUf84UKW/VdX+MrunM6AEuB45o66h4ZBGSr8tLEJhKh8qLnnRBieBeRwqXgkGqudbykUtYBCJAve/Z3OaG2JO4vavnKnBPsO1BcSWd7N34GGYPeCyTI=;
X-YMail-OSG: KIbcxcMVM1nBP0qlSdg6kcuuS9kXWY9QHTzv3FXYVxrLzIP52csHT888P_JJaecQv_dUm9cBbe3fFZRAqV_Wd7njBgqC0N6p2YfOYkFuKZR2vS37V3_u76ARoNYRZWKQilYwrmqUWqME6cdW4m3RwTk-
Received: from [202.62.94.130] by web31601.mail.mud.yahoo.com via HTTP;
	Mon, 01 Sep 2008 03:48:24 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Mon, 1 Sep 2008 03:48:24 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1066878000-1220266104=:273"
Message-ID: <460235.273.qm@web31601.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Mon, 01 Sep 2008 10:48:27 -0000

--0-1066878000-1220266104=:273
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Monday, 1 Sep=
tember, 2008 3:46:32 PM=0ASubject: Re: Windows,grub and grub2=0A=0AOn Mon, =
Sep 1, 2008 at 5:08 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:=0A>=0A>=
=0A=0AHi,=0A=0ADo you mean the result is still the same after you apply my =
patch ? I=0Acheck the source code of grub legacy, the handling should be ex=
actly=0Athe same. Are you using the official branch grub 0.96, or some pack=
age=0Awith modification ?=0A=0AYou can also check memory at 0x7be, this sho=
uld be the partition table=0Ain mbr, %esi would point to the boot partition=
.=0A=0A-- =0ABean=0A=0AHi,=0A=0AThe result is still the same after the patc=
h.=0A=0AI am using the official grub2 released package 1.96.=0A=0AIn that t=
he chainloader patch wasnt there.Hence applied that according to your input=
s as in the mail.=0A=0AI checked the memory at 0x7be, which is the same as =
0x1be in the mbr.=0A=0AThe first partition was already active also.=0A=0AAl=
so as I mentioned,what about the code for the int 13 extension and and thei=
r functionalities for 2,41,42.=0A=0AIs there any change there.=0A=0AOtherwi=
se I am not really sure, why grub is able to boot,but grub2 not.=0A=0AViswe=
sh=0A_______________________________________________=0AGrub-devel mailing l=
ist=0AGrub-devel@gnu.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=
=0A=0A=0A=0A      Unlimited freedom, unlimited storage. Get it now, on http=
://help.yahoo.com/l/in/yahoo/mail/yahoomail/tools/tools-08.html/
--0-1066878000-1220266104=:273
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Monday, 1 September, 2008 3:46:32 PM<BR>Subject: Re: Windo=
ws,grub and grub2<BR><BR>On Mon, Sep 1, 2008 at 5:08 PM, Viswesh S &lt;<A h=
ref=3D"mailto:viswesh_vichu@yahoo.com" ymailto=3D"mailto:viswesh_vichu@yaho=
o.com">viswesh_vichu@yahoo.com</A>&gt; wrote:<BR>&gt;<BR>&gt;<BR><BR>Hi,<BR=
><BR>Do you mean the result is still the same after you apply my patch ? I<=
BR>check the source code of grub legacy, the handling should be exactly<BR>=
the same. Are you using the official branch grub 0.96, or some package<BR>w=
ith modification ?<BR><BR>You can also check memory at 0x7be, this should b=
e the partition table<BR>in mbr, %esi would point to the boot partition.<BR=
><BR>-- <BR>Bean</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial,=
 helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-=
FAMILY: arial, helvetica, sans-serif">Hi,</DIV>=0A<DIV style=3D"FONT-SIZE: =
10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">The result =
is still the same after the patch.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; F=
ONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT=
-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">I am using the offi=
cial grub2 released package 1.96.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FO=
NT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">In that the chainloa=
der patch wasnt there.Hence applied that according to your inputs as in the=
 mail.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica=
, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">I checked the memory at 0x7be, which is the sam=
e as 0x1be in the mbr.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: =
arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">The first partition was already=
 active also.<BR><BR>Also as I mentioned,what about the code for the int 13=
 extension and and their functionalities for 2,41,42.</DIV>=0A<DIV style=3D=
"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">Is there any change there.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FA=
MILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE:=
 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Otherwise I am not really=
 sure, why grub is able to boot,but grub2 not.</DIV>=0A<DIV style=3D"FONT-S=
IZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV s=
tyle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Viswesh=
<BR>_______________________________________________<BR>Grub-devel mailing l=
ist<BR><A href=3D"mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@g=
nu.org">Grub-devel@gnu.org</A><BR><A href=3D"http://lists.gnu.org/mailman/l=
istinfo/grub-devel" target=3D_blank>http://lists.gnu.org/mailman/listinfo/g=
rub-devel</A><BR></DIV></DIV></div><br>=0A=0A=0A=0A      <!--2--><hr size=
=3D1></hr> Unlimited freedom, unlimited storage. <a href=3D"http://in.rd.ya=
hoo.com/tagline_mail_2/*http://help.yahoo.com/l/in/yahoo/mail/yahoomail/too=
ls/tools-08.html/">Get it now</a></body></html>
--0-1066878000-1220266104=:273--


