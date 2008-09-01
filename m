Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka5Oj-0008Ju-Fz
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 05:08:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka5Og-0008If-UH
	for grub-devel@gnu.org; Mon, 01 Sep 2008 05:08:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka5Oe-0008Ha-Az
	for grub-devel@gnu.org; Mon, 01 Sep 2008 05:08:29 -0400
Received: from [199.232.76.173] (port=40708 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka5Od-0008HA-Jx
	for grub-devel@gnu.org; Mon, 01 Sep 2008 05:08:27 -0400
Received: from web31606.mail.mud.yahoo.com ([68.142.198.152]:24210)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1Ka5Oc-0002Ps-BI
	for grub-devel@gnu.org; Mon, 01 Sep 2008 05:08:26 -0400
Received: (qmail 40444 invoked by uid 60001); 1 Sep 2008 09:08:25 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=WPwK/64bLGbhnIdLJj20b/wrRCjoWBVfGoQpfIpGfNUjXzLs9FXqggMiiyew5VjeLtgIt3hV2J5ieUYmY2DwnteDWiU0LVwoxaffnPi2ZFOxNiA7uMMwmuXoQs3hcq/7KxCjA6y9cgLLwJNdKa4WrTUB/CS11Flc5ojxHNe9yWI=;
X-YMail-OSG: AGAcyyMVM1md0cXjQy0Z58sOD6fxo8.ocMP7Ax05HLCXCKE3zWhMn3MasUgslwon1IFPxxdH74SqM4P8kmwPd1_HmMhVSS_T2dOQi_wzl0yeJzDT6qMIqj.YOEtRob369EJZLS_o3rey7sonkxPYiVo-
Received: from [202.62.94.130] by web31606.mail.mud.yahoo.com via HTTP;
	Mon, 01 Sep 2008 02:08:25 PDT
X-Mailer: YahooMailRC/1096.28 YahooMailWebService/0.7.218.2
Date: Mon, 1 Sep 2008 02:08:25 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-704646474-1220260105=:39737"
Message-ID: <599868.39737.qm@web31606.mail.mud.yahoo.com>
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
X-List-Received-Date: Mon, 01 Sep 2008 09:08:31 -0000

--0-704646474-1220260105=:39737
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Bean <bean123ch@gmail.com>=
=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Saturday, 30 =
August, 2008 11:01:18 AM=0ASubject: Re: Windows,grub and grub2=0A=0A> Hi,=
=0A>=0A> I thinks it's caused by partition entry pointer %esi which isn't=
=0A> correct in grub2, please see if this patch fixes the problem.=0A>=0A> =
--=0A> Bean=0A>=0A=0AHi,=0A=0ABTW, you should use the following command:=0A=
=0Aset root=3D(hd0,1)=0Achainloader +1=0A=0AIt's not the same as chainloade=
r (hd0,1)+1, as chainloader command=0Awould use the value of root to decide=
 the boot partition index.=0A=0A-- =0ABean=0A=0AHi,=0A=0AThere was no need =
for the initial partition to me made active, as it was already active.So tr=
ying that didnt help out anyway.=0A=0AInitially I was not calling set root=
=3D(hd0,1).=0A=0ABut even after I use it, the results were the same.=0A=0AT=
he location 7c00 was good, so the boot record is getting copied correctly.=
=0A=0AI am repeating my earlier doubt, are we sure that,the assembly part o=
f both grub-legacy and grub2 doesnt have any changes with respect to grub2,=
 especially in th=0A=0AI still feel, there might be a problem with that, as=
 I feel we are jumping into boot record of windows and then going to an inf=
inite after dumping the error :A disk read error occurred'=0A=0AViswesh=0A=
=0A=0A_______________________________________________=0AGrub-devel mailing =
list=0AGrub-devel@gnu.org=0Ahttp://lists.gnu.org/mailman/listinfo/grub-deve=
l=0A=0A=0A=0A      Download prohibited? No problem. CHAT from any browser, =
without download. Go to http://in.webmessenger.yahoo.com/
--0-704646474-1220260105=:39737
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Bean &lt;b=
ean123ch@gmail.com&gt;<BR>To: The development of GRUB 2 &lt;grub-devel@gnu.=
org&gt;<BR>Sent: Saturday, 30 August, 2008 11:01:18 AM<BR>Subject: Re: Wind=
ows,grub and grub2<BR><BR>&gt; Hi,<BR>&gt;<BR>&gt; I thinks it's caused by =
partition entry pointer %esi which isn't<BR>&gt; correct in grub2, please s=
ee if this patch fixes the problem.<BR>&gt;<BR>&gt; --<BR>&gt; Bean<BR>&gt;=
<BR><BR>Hi,<BR><BR>BTW, you should use the following command:<BR><BR>set ro=
ot=3D(hd0,1)<BR>chainloader +1<BR><BR>It's not the same as chainloader (hd0=
,1)+1, as chainloader command<BR>would use the value of root to decide the =
boot partition index.<BR><BR>-- <BR>Bean</DIV>=0A<DIV style=3D"FONT-SIZE: 1=
0pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Hi,</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">There was no need for the initial partition to me made acti=
ve, as it was already active.So trying that didnt help out anyway.</DIV>=0A=
<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&=
nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">Initially I was not calling set root=3D(hd0,1).</DIV>=0A<DIV s=
tyle=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;<=
/DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-=
serif">But even after I use it, the results were the same.</DIV>=0A<DIV sty=
le=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</D=
IV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-se=
rif">The location 7c00 was good, so the boot record is getting copied corre=
ctly.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica,=
 sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ari=
al, helvetica, sans-serif">I am repeating my earlier doubt, are we sure tha=
t,the assembly part of both grub-legacy and grub2 doesnt have any changes w=
ith respect to grub2, especially in th</DIV>=0A<DIV style=3D"FONT-SIZE: 10p=
t; FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"=
FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">I still feel, t=
here might be a problem with that, as I feel we are jumping into boot recor=
d of windows and then going to an infinite after dumping the error :A disk =
read error occurred'</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; F=
ONT-FAMILY: arial, helvetica, sans-serif">Viswesh<BR><BR><BR>______________=
_________________________________<BR>Grub-devel mailing list<BR><A href=3D"=
mailto:Grub-devel@gnu.org" ymailto=3D"mailto:Grub-devel@gnu.org">Grub-devel=
@gnu.org</A><BR><A href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel=
" target=3D_blank>http://lists.gnu.org/mailman/listinfo/grub-devel</A><BR><=
/DIV></DIV></div><br>=0A=0A=0A      <!--6--><hr size=3D1></hr> Add more fri=
ends to your messenger and enjoy! <a href=3D"http://in.rd.yahoo.com/tagline=
_messenger_6/*http://in.messenger.yahoo.com/invite/"> Invite them now.</a><=
/body></html>
--0-704646474-1220260105=:39737--


