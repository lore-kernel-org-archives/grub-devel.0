Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOFyW-0001Af-K2
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOFyV-0001AZ-HL
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOFyU-0001AL-99
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:35 -0400
Received: from [199.232.76.173] (port=55879 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOFyU-0001AI-1o
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:34 -0400
Received: from web31608.mail.mud.yahoo.com ([68.142.198.154]:40913)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <viswesh_vichu@yahoo.com>) id 1KOFyT-0000hS-Fy
	for grub-devel@gnu.org; Wed, 30 Jul 2008 14:00:33 -0400
Received: (qmail 26651 invoked by uid 60001); 30 Jul 2008 18:00:31 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=F55yjGzzc/Fu4VqWuKVC3hm4gXyyu3sJEnQjEUGpWtP60zDrTF4079kePf+VQyOdR4BQ9KJAOHHcXKvcTQc5qjeOSfEXXhvsOqTNeJ/6T5O1ddIygPRONq5fg6sa1d6e7T09ErxVB5kmOXSeOvcrdnJjpr9HWIPgnGGl0y7xGts=;
Received: from [202.62.94.130] by web31608.mail.mud.yahoo.com via HTTP;
	Wed, 30 Jul 2008 11:00:30 PDT
X-Mailer: YahooMailRC/1042.48 YahooMailWebService/0.7.218
Date: Wed, 30 Jul 2008 11:00:30 -0700 (PDT)
From: Viswesh S <viswesh_vichu@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-963941299-1217440830=:26585"
Message-ID: <261342.26585.qm@web31608.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Windows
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
X-List-Received-Date: Wed, 30 Jul 2008 18:00:35 -0000

--0-963941299-1217440830=:26585
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,=0AWith grub2,what are the things I should take care,=C2=A0if I have ano=
ther hard disk (ide , primary) with windows.=0AMy initial boot device is a =
sata one with linux.=0AThis is my device map =0A(hd0)=C2=A0=C2=A0 /dev/sda=
=0A(hd1)=C2=A0=C2=A0 /dev/hda=0A=0AMy fdisk=0ADisk /dev/sda: 160.0 GB, 1600=
41885696 bytes=0A255 heads, 63 sectors/track, 19457 cylinders=0AUnits =3D c=
ylinders of 16065 * 512 =3D 8225280 bytes=0A=C2=A0=C2=A0 Device Boot=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 Start=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 End=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 Blocks=C2=A0=C2=A0 Id=C2=A0 System=0A=
/dev/sda1=C2=A0=C2=A0 *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 1=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 3647=C2=A0=C2=A0=C2=
=A0 29294496=C2=A0=C2=A0 83=C2=A0 Linux=0A/dev/sda2=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 3648=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 4133=C2=A0=C2=A0=C2=A0=C2=A0 3903795=C2=A0=C2=A0 82=C2=A0 L=
inux swap / Solaris=0A/dev/sda3=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 4134=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 10322=C2=
=A0=C2=A0=C2=A0 49713142+=C2=A0 83=C2=A0 Linux=0A/dev/sda4=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 10323=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 19457=C2=A0=C2=A0=C2=A0 73376887+=C2=A0=C2=A0 5=C2=A0 Extended=
=0A/dev/sda5=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 10=
323=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 19457=C2=A0=C2=A0=C2=A0 73376856=C2=
=A0=C2=A0 83=C2=A0 Linux=0ADisk /dev/hda: 160.0 GB, 160041885696 bytes=0A25=
5 heads, 63 sectors/track, 19457 cylinders=0AUnits =3D cylinders of 16065 *=
 512 =3D 8225280 bytes=0A=C2=A0=C2=A0 Device Boot=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 Start=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 End=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 Blocks=C2=A0=C2=A0 Id=C2=A0 System=0A/dev/hda1=C2=A0=
=C2=A0 *=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 1=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 9729=C2=A0=C2=A0=C2=A0 78148161=C2=
=A0=C2=A0=C2=A0 7=C2=A0 HPFS/NTFS=0A/dev/hda2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 9730=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 19458=C2=A0=C2=A0=C2=A0 78140416=C2=A0=C2=A0=C2=A0 7=C2=A0 HPFS/NTFS=0A=
=0AThis is my grub.cfg for windows=0Amenuentry "GNU/Linux, linux 2.6.15-51-=
amd64-k8" {=0A=C2=A0=C2=A0=C2=A0 linux=C2=A0=C2=A0 (hd0,1)/boot/vmlinuz-2.6=
.15-51-amd64-k8 root=3D/dev/sda1 ro=0A=C2=A0=C2=A0=C2=A0 initrd=C2=A0 (hd0,=
1)/boot/initrd.img-2.6.15-51-amd64-k8=0A}=0Amenuentry "GNU/Linux, linux 2.6=
.15-51-amd64-k8 (single-user mode)" {=0A=C2=A0=C2=A0=C2=A0 linux=C2=A0=C2=
=A0 (hd0,1)/boot/vmlinuz-2.6.15-51-amd64-k8 root=3D/dev/sda1 ro single=0A=
=C2=A0=C2=A0=C2=A0 initrd=C2=A0 (hd0,1)/boot/initrd.img-2.6.15-51-amd64-k8=
=0A}=0Amenuentry "Windows" {=0A=C2=A0=C2=A0=C2=A0 chainloader (hd1,1)+1=0A}=
=0AIs all this is sufficient or is there anything else I should add.=0AVisw=
esh=0A=0A=0A      Connect with friends all over the world. Get Yahoo! India=
 Messenger at http://in.messenger.yahoo.com/?wm=3Dn/
--0-963941299-1217440830=:26585
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html><head><style type=3D"text/css"><!-- DIV {margin:0px;} --></style></he=
ad><body><div style=3D"font-family:arial, helvetica, sans-serif;font-size:1=
0pt"><DIV>Hi,</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>With grub2,what are the thin=
gs I should take care,&nbsp;if I have another hard disk (ide , primary) wit=
h windows.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>My initial boot device is a sat=
a one with linux.</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>This is my device map </=
DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>(hd0)&nbsp;&nbsp; /dev/sda<BR>(hd1)&nbsp;&n=
bsp; /dev/hda<BR></DIV>=0A<DIV>My fdisk</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Di=
sk /dev/sda: 160.0 GB, 160041885696 bytes<BR>255 heads, 63 sectors/track, 1=
9457 cylinders<BR>Units =3D cylinders of 16065 * 512 =3D 8225280 bytes</DIV=
>=0A<DIV>&nbsp;&nbsp; Device Boot&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Start&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; End&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
; Blocks&nbsp;&nbsp; Id&nbsp; System<BR>/dev/sda1&nbsp;&nbsp; *&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp; 3647&nbsp;&nbsp;&nbsp; 29294496&nbsp;&nbsp; 83&nbsp; Linu=
x<BR>/dev/sda2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp; 3648&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4133&nbsp;&nbsp;&nbsp;=
&nbsp; 3903795&nbsp;&nbsp; 82&nbsp; Linux swap / Solaris<BR>/dev/sda3&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4134&nbsp;&nbs=
p;&nbsp;&nbsp;&nbsp;&nbsp; 10322&nbsp;&nbsp;&nbsp; 49713142+&nbsp; 83&nbsp;=
 Linux<BR>/dev/sda4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp; 10323&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19457&nbsp;&nbsp;&nbsp; 7337=
6887+&nbsp;&nbsp; 5&nbsp;
 Extended<BR>/dev/sda5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp; 10323&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19457&nbsp;&nbsp;&nbsp; 7=
3376856&nbsp;&nbsp; 83&nbsp; Linux</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>Disk /d=
ev/hda: 160.0 GB, 160041885696 bytes<BR>255 heads, 63 sectors/track, 19457 =
cylinders<BR>Units =3D cylinders of 16065 * 512 =3D 8225280 bytes</DIV>=0A<=
DIV>&nbsp;&nbsp; Device Boot&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Start&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; End&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Blo=
cks&nbsp;&nbsp; Id&nbsp; System<BR>/dev/hda1&nbsp;&nbsp; *&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; 9729&nbsp;&nbsp;&nbsp; 78148161&nbsp;&nbsp;&nbsp; 7&nbsp; HPFS=
/NTFS<BR>/dev/hda2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; 9730&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19458&nbsp;&nbsp;&nbsp; =
78140416&nbsp;&nbsp;&nbsp; 7&nbsp; HPFS/NTFS<BR></DIV>=0A<DIV>&nbsp;</DIV>=
=0A<DIV>This is my grub.cfg for windows</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>me=
nuentry "GNU/Linux, linux 2.6.15-51-amd64-k8" {<BR>&nbsp;&nbsp;&nbsp; linux=
&nbsp;&nbsp; (hd0,1)/boot/vmlinuz-2.6.15-51-amd64-k8 root=3D/dev/sda1 ro<BR=
>&nbsp;&nbsp;&nbsp; initrd&nbsp; (hd0,1)/boot/initrd.img-2.6.15-51-amd64-k8=
<BR>}<BR>menuentry "GNU/Linux, linux 2.6.15-51-amd64-k8 (single-user mode)"=
 {<BR>&nbsp;&nbsp;&nbsp; linux&nbsp;&nbsp; (hd0,1)/boot/vmlinuz-2.6.15-51-a=
md64-k8 root=3D/dev/sda1 ro single<BR>&nbsp;&nbsp;&nbsp; initrd&nbsp; (hd0,=
1)/boot/initrd.img-2.6.15-51-amd64-k8<BR>}<BR>menuentry "Windows" {<BR>&nbs=
p;&nbsp;&nbsp; chainloader (hd1,1)+1<BR>}</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>=
Is all this is sufficient or is there anything else I should add.</DIV>=0A<=
DIV>&nbsp;</DIV>=0A<DIV>Viswesh</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>&nbsp;</DI=
V>=0A<DIV>&nbsp;</DIV>=0A<DIV>&nbsp;</DIV>=0A<DIV>&nbsp;</DIV></div><br>=0A=
=0A=0A=0A      <!--2--><hr size=3D1></hr> Unlimited freedom, unlimited stor=
age. <a href=3D"http://in.rd.yahoo.com/tagline_mail_2/*http://help.yahoo.co=
m/l/in/yahoo/mail/yahoomail/tools/tools-08.html/">Get it now</a></body></ht=
ml>
--0-963941299-1217440830=:26585--


