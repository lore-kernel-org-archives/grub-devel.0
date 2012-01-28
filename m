Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RrCbH-0008FT-7K
	for mharc-grub-devel@gnu.org; Sat, 28 Jan 2012 13:02:07 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52617)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jcarneiro@netcabo.pt>) id 1Rr6Ok-0000yM-JX
	for grub-devel@gnu.org; Sat, 28 Jan 2012 06:24:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jcarneiro@netcabo.pt>) id 1Rr6Oj-0005hY-Fg
	for grub-devel@gnu.org; Sat, 28 Jan 2012 06:24:46 -0500
Received: from mx.netcabo.pt ([212.113.174.24]:46768)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jcarneiro@netcabo.pt>) id 1Rr6Oj-0005hS-9v
	for grub-devel@gnu.org; Sat, 28 Jan 2012 06:24:45 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: An8QALPZI09cgAIY/2dsb2JhbAApGoJNgj6gOIgGAYEHgQaCARszLgoDBwE9AjskGwkKh2MGKZhUjguRO4hwBjIGBCcRDQMCAYJkSQOBN4IGM2MEjUOSXIdJ
Received: from amontsouris-756-1-27-24.w92-128.abo.wanadoo.fr (HELO
	jcarneiroPC) ([92.128.2.24])
	by neti06smtpa.hdi.tvcabo with ESMTP; 28 Jan 2012 11:24:44 +0000
Message-ID: <280DAACFC704413087935A0838C86378@jcarneiroPC>
From: "Joao Carneiro" <jcarneiro@netcabo.pt>
To: <grub-devel@gnu.org>
Subject: uefi install, grub2 - relocator.c:529 blocking at
Date: Sat, 28 Jan 2012 12:23:59 +0100
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0074_01CCDDB7.B64439E0"
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 15.4.3538.513
X-MimeOLE: Produced By Microsoft MimeOLE V15.4.3538.513
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 212.113.174.24
X-Mailman-Approved-At: Sat, 28 Jan 2012 13:02:05 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 28 Jan 2012 11:24:47 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_0074_01CCDDB7.B64439E0
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all!

Used arch for a couple years.=20
Currently trying to get it to work on my asus n43sl, dual boot with =
windows 7 uefi mode.

Followed install instructions on wiki about efi/gpt/grub2_efi_x86_64
Install went fine but cannot get grub2 to boot arch, as system hangs =
loading ramdisk.

Using verbose I find the same as reported here:
http://imgur.com/40lLO
https://bbs.archlinux.org/viewtopic.php =E2=80=A6 64#p887664

Couldn't find any solution.

Can anyone point me out to some hints?
Thanks!


posted here: https://bbs.archlinux.org/viewtopic.php?id=3D134536

------=_NextPart_000_0074_01CCDDB7.B64439E0
Content-Type: text/html;
	charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<HTML><HEAD></HEAD>
<BODY dir=3Dltr>
<DIV dir=3Dltr>
<DIV style=3D"FONT-FAMILY: 'Calibri'; COLOR: #000000; FONT-SIZE: 12pt">
<DIV class=3Dpostmsg>
<P><FONT face=3D"Times New Roman">Hi all!</FONT></P>
<P><FONT face=3D"Times New Roman">Used arch for a couple years. =
<BR>Currently=20
trying to get it to work on my asus n43sl, dual boot with windows 7 uefi =

mode.</FONT></P>
<P><FONT face=3D"Times New Roman">Followed install instructions on wiki =
about=20
efi/gpt/grub2_efi_x86_64<BR>Install went fine but cannot get grub2 to =
boot arch,=20
as system hangs loading ramdisk.</FONT></P>
<P><FONT face=3D"Times New Roman">Using verbose I find the same as =
reported=20
here:<BR></FONT><A href=3D"http://imgur.com/40lLO"><FONT=20
face=3D"Times New Roman">http://imgur.com/40lLO</FONT></A><BR><A=20
href=3D"https://bbs.archlinux.org/viewtopic.php?pid=3D887664#p887664"><FO=
NT=20
face=3D"Times New Roman">https://bbs.archlinux.org/viewtopic.php =
=E2=80=A6=20
64#p887664</FONT></A></P>
<P><FONT face=3D"Times New Roman">Couldn't find any solution.</FONT></P>
<P><FONT face=3D"Times New Roman">Can anyone point me out to some=20
hints?<BR>Thanks!</FONT></P>
<P><FONT face=3D"Times New Roman"></FONT></P>
<P><FONT face=3D"Times New Roman">posted here: <A=20
title=3Dhttps://bbs.archlinux.org/viewtopic.php?id=3D134536=20
href=3D"https://bbs.archlinux.org/viewtopic.php?id=3D134536">https://bbs.=
archlinux.org/viewtopic.php?id=3D134536</A></FONT></P></DIV></DIV></DIV><=
/BODY></HTML>

------=_NextPart_000_0074_01CCDDB7.B64439E0--


