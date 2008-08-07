Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR6Vx-00026P-0l
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 10:30:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR6Vu-00023r-S7
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:30:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR6Vt-00021n-0R
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:30:50 -0400
Received: from [199.232.76.173] (port=33158 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR6Vs-00021e-Pq
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:30:48 -0400
Received: from web31602.mail.mud.yahoo.com ([68.142.198.148]:47090)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KR6Vs-0008V9-Kn
	for grub-devel@gnu.org; Thu, 07 Aug 2008 10:30:48 -0400
Received: (qmail 44292 invoked by uid 60001); 7 Aug 2008 14:30:47 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=36QXyQR+YXLf8A0Xt+GFv/DJ9S3tEJULvui/9VbiOJKG5zrzX2EjO1GI/6D7xTFyxdoDSTWsO/kPhoYWR4zNplzJ4/WsRth9IKi6IZ2PAB8ywDiTw7CKtaaRz/zgQ5cGmNXSTBhjuiwQBiBDP1TbzdZaabtEOhziAJzuNoTNJDo=;
Received: from [202.62.94.130] by web31602.mail.mud.yahoo.com via HTTP;
	Thu, 07 Aug 2008 07:30:47 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Thu, 7 Aug 2008 07:30:47 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-1635753391-1218119447=:51678"
Message-ID: <378893.51678.qm@web31602.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Windows boot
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
X-List-Received-Date: Thu, 07 Aug 2008 14:30:51 -0000

--0-1635753391-1218119447=:51678
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0AI installed ubuntu in the same harddisk(hda) as windows.=0AAfter inst=
alling ubuntu, using grub legacy, I was able to log in to windows, using th=
e entries, rootnoverify and chainloader +1.=0ABut when I install grub2 and =
then modify the grub.cfg with the following, statements, it is not working,=
 says ...A disk read error occurred ,Press Ctrl+Alt+Del .=0AThis is my grub=
.cfg=0Amenuentry "Windows" {=0A=C2=A0=C2=A0=C2=A0 set root=3D(hd0,3)=0A=C2=
=A0=C2=A0=C2=A0 chainloader +1=0A}=0AMy windows file sytem is in NTFS and n=
ot vfat=0AOne more thing to check with is, the need of ntfs mod present as =
part of grub2.So where exactly that is getting used,though I have tried to =
load the module ntfs and ntfscomp in grub using insmod in grub menu,...but =
no positive results.=0AWhat might be in grub2, which prevents windows to bo=
ot.=0AViswesh=0A=0A=0A      Add more friends to your messenger and enjoy! G=
o to http://in.messenger.yahoo.com/invite/
--0-1635753391-1218119447=:51678
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV>Hi,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>I installed ubuntu in the sa=
me harddisk(hda) as windows.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>After install=
ing ubuntu, using grub legacy, I was able to log in to windows, using the e=
ntries, rootnoverify and chainloader +1.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>B=
ut when I install grub2 and then modify the grub.cfg with the following, st=
atements, it is not working, says ...A disk read error occurred ,Press Ctrl=
+Alt+Del .</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>This is my grub.cfg</DIV>=0A<DI=
V>&nbsp;</DIV>=0A<DIV>menuentry "Windows" {</DIV>=0A<DIV>&nbsp;&nbsp;&nbsp;=
 set root=3D(hd0,3)</DIV>=0A<DIV>&nbsp;&nbsp;&nbsp; chainloader +1</DIV>=0A=
<DIV>&nbsp;</DIV>=0A<DIV>}</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>My windows file=
 sytem is in NTFS and not vfat</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>One more th=
ing to check with is, the need of ntfs mod present as part of grub2.So wher=
e exactly that is getting used,though I have tried to load the module ntfs =
and ntfscomp in grub using insmod in grub menu,...but no positive results.<=
/DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>What might be in grub2, which prevents win=
dows to boot.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Viswesh</DIV>=0A<DIV>&nbsp;<=
/DIV>=0A<DIV>&nbsp;</DIV></div><br>=0A=0A=0A=0A      <!--2--><hr size=3D1><=
/hr> Unlimited freedom, unlimited storage. <a href=3D"http://in.rd.yahoo.co=
m/tagline_mail_2/*http://help.yahoo.com/l/in/yahoo/mail/yahoomail/tools/too=
ls-08.html/">Get it now</a></body></html>
--0-1635753391-1218119447=:51678--


