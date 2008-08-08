Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRSFv-0001Rd-IM
	for mharc-grub-devel@gnu.org; Fri, 08 Aug 2008 09:43:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRSFs-0001OP-5v
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:43:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRSFo-0001JH-4B
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:43:43 -0400
Received: from [199.232.76.173] (port=46392 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRSFn-0001Iz-UD
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:43:39 -0400
Received: from web31604.mail.mud.yahoo.com ([68.142.198.150]:21324)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KRSFm-0001hT-NK
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:43:39 -0400
Received: (qmail 56501 invoked by uid 60001); 8 Aug 2008 13:43:12 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=CLFEub9OyHepf6EPLgyElf8qBsWTd2yFJ3esJN4WdnwibvYqAEqbcoDdxiZESsiqnsKShHkOz962E0/O3qQ+SwrWsQPUThDDdV7hk7jGuiGeqXDOKNeuYgGRP+Zt3y/KmQcykruM9fJidZPeSjNUOO05BGfqDcJtqCoGhz7s3ow=;
Received: from [202.62.94.130] by web31604.mail.mud.yahoo.com via HTTP;
	Fri, 08 Aug 2008 06:43:12 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Fri, 8 Aug 2008 06:43:12 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-628472794-1218202992=:56416"
Message-ID: <444152.56416.qm@web31604.mail.mud.yahoo.com>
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
X-List-Received-Date: Fri, 08 Aug 2008 13:43:44 -0000

--0-628472794-1218202992=:56416
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

=0A=0A=0A=0A----- Original Message ----=0AFrom: Felix Zielcke <fzielcke@z-5=
1.de>=0ATo: The development of GRUB 2 <grub-devel@gnu.org>=0ASent: Friday, =
8 August, 2008 6:50:12 PM=0ASubject: Re: [PATCH] Drivemap module=0A=0AAm Mi=
ttwoch, den 06.08.2008, 19:31 +0200 schrieb Javier Mart=C3=ADn:=0A=0A> This=
 will work on Windows, because no matter where it tries to boot from=0A> it=
 will find the same disk: both the first and second BIOS disks point=0A> to=
 hd1 now. =0A> ...=0A> This is the setup I have=0A> extensively tested in Q=
EMU, while the Windows boot has been tested in=0A> both QEMU (with ReactOS)=
 and some random computers including mine (with=0A> Windows XP Home and Win=
dows XP Pro x64).=0A> =0A=0AEven though I don't need your drivemap at all (=
see one of my replies to=0AMarco's ATA topic) I was so kind to try this out=
 with my Vista x64=0ASP1 ;)=0A=0AI haven't remembered exactly the 2 menuent=
rys you wrote in your mail so=0AI used a mixture of both :)=0A=0Adrivemap (=
hd1) (hd0)=0Aset root=3D(hd0)=0Achainloader (hd1,1)+1=0A=0AThis booted fine=
 for me, GRUB loaded from IDE disk and Vista chainloaded=0Afrom my SATA RAI=
D 0.=0A=0AI really hope that you get this commited, then there's one featur=
e less=0Amissing from grub-legacy ;)=0A=0AHi,=0ANice to know that the patch=
 is working..for others also.meanwhile I am not too much sure,why the same =
is not happening to me.=0AThe only difference in this case is that , my lin=
ux is in sata and my windows is in IDE.=0AViswesh=0A=0A____________________=
___________________________=0AGrub-devel mailing list=0AGrub-devel@gnu.org=
=0Ahttp://lists.gnu.org/mailman/listinfo/grub-devel=0A=0A=0A=0A      Unlimi=
ted freedom, unlimited storage. Get it now, on http://help.yahoo.com/l/in/y=
ahoo/mail/yahoomail/tools/tools-08.html/
--0-628472794-1218202992=:56416
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV><BR></DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, h=
elvetica, sans-serif"><BR>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: ar=
ial, helvetica, sans-serif">----- Original Message ----<BR>From: Felix Ziel=
cke &lt;fzielcke@z-51.de&gt;<BR>To: The development of GRUB 2 &lt;grub-deve=
l@gnu.org&gt;<BR>Sent: Friday, 8 August, 2008 6:50:12 PM<BR>Subject: Re: [P=
ATCH] Drivemap module<BR><BR>Am Mittwoch, den 06.08.2008, 19:31 +0200 schri=
eb Javier Mart=C3=ADn:<BR><BR>&gt; This will work on Windows, because no ma=
tter where it tries to boot from<BR>&gt; it will find the same disk: both t=
he first and second BIOS disks point<BR>&gt; to hd1 now. <BR>&gt; ...<BR>&g=
t; This is the setup I have<BR>&gt; extensively tested in QEMU, while the W=
indows boot has been tested in<BR>&gt; both QEMU (with ReactOS) and some ra=
ndom computers including mine (with<BR>&gt; Windows XP Home and Windows XP =
Pro x64).<BR>&gt; <BR><BR>Even though I don't need your drivemap at all (se=
e one of my replies to<BR>Marco's ATA topic) I was so kind to try this out =
with my Vista x64<BR>SP1
 ;)<BR><BR>I haven't remembered exactly the 2 menuentrys you wrote in your =
mail so<BR>I used a mixture of both :)<BR><BR>drivemap (hd1) (hd0)<BR>set r=
oot=3D(hd0)<BR>chainloader (hd1,1)+1<BR><BR>This booted fine for me, GRUB l=
oaded from IDE disk and Vista chainloaded<BR>from my SATA RAID 0.<BR><BR>I =
really hope that you get this commited, then there's one feature less<BR>mi=
ssing from grub-legacy ;)<BR><BR>Hi,</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt;=
 FONT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FO=
NT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">Nice to know that=
 the patch is working..for others also.meanwhile I am not too much sure,why=
 the same is not happening to me.</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FO=
NT-FAMILY: arial, helvetica, sans-serif">&nbsp;</DIV>=0A<DIV style=3D"FONT-=
SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif">The only difference =
in this case is that , my linux is in sata and my windows is in IDE.</DIV>=
=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helvetica, sans-serif=
">&nbsp;</DIV>=0A<DIV style=3D"FONT-SIZE: 10pt; FONT-FAMILY: arial, helveti=
ca, sans-serif">Viswesh<BR><BR>____________________________________________=
___<BR>Grub-devel mailing list<BR><A href=3D"mailto:Grub-devel@gnu.org" yma=
ilto=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</A><BR><A href=3D"htt=
p://lists.gnu.org/mailman/listinfo/grub-devel" target=3D_blank>http://lists=
.gnu.org/mailman/listinfo/grub-devel</A><BR></DIV></DIV></div><br>=0A=0A=0A=
=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimited storage. <=
a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.yahoo.com/l/in=
/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></body></html>
--0-628472794-1218202992=:56416--


