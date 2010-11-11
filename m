Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PGNun-0002jq-Eb
	for mharc-grub-devel@gnu.org; Wed, 10 Nov 2010 22:33:33 -0500
Received: from [140.186.70.92] (port=50693 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PGNuk-0002je-RG
	for Grub-devel@gnu.org; Wed, 10 Nov 2010 22:33:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PGNuj-00072a-Ib
	for Grub-devel@gnu.org; Wed, 10 Nov 2010 22:33:30 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63582)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adhyas@gmail.com>) id 1PGNuj-00072W-82
	for Grub-devel@gnu.org; Wed, 10 Nov 2010 22:33:29 -0500
Received: by wwi17 with SMTP id 17so98899wwi.30
	for <Grub-devel@gnu.org>; Wed, 10 Nov 2010 19:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=hU6jvERyQCrbFQaehGVIVxvVXJeurn3z5Duo3pvT6TM=;
	b=UDkRVTDQ/heLmkgFiyl0P6HU9/nV1HhlGM210eVpVlBwSY+aTM2gRc8UigfQWsEpOG
	zMnkct4BN5fiQoMp/AE08Lq/OiMDB9bwLtSvtc83/ULWQ6wY+qFgpLju2DH5EoqoZCVm
	NmkXd6azG9PNrlbqqiAvYm3GaVfIuOzEg7q38=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=UlWjj4OlmUKnHgiDoUhy7N9D2+zk0w7C1CNmCFzzEz5g+uRSeqhISMxeEjauZemf1b
	BGRbYj1R/sVsnsT/40KrstjqQJDAXymisWHgUlYnoFAYnl+TNNvXgH6qjRlH5G2xPUTf
	QSOChLSzFysb05urlqxK3ZREdscvv66XgvGgw=
MIME-Version: 1.0
Received: by 10.216.3.145 with SMTP id 17mr1705373weh.109.1289446407078; Wed,
	10 Nov 2010 19:33:27 -0800 (PST)
Received: by 10.216.63.201 with HTTP; Wed, 10 Nov 2010 19:33:27 -0800 (PST)
Date: Wed, 10 Nov 2010 19:33:27 -0800
Message-ID: <AANLkTink3sL6F_f3s=0JONAuH9YY=cbr2ARhUL=7H7BZ@mail.gmail.com>
From: Adhyas Avasthi <adhyas@gmail.com>
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e64c1aa40d02ac0494bea380
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: efi Grub2 of Ubuntu 10.10 x64 fails to execute on qemu with
	-enable-kvm
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Nov 2010 03:33:31 -0000

--0016e64c1aa40d02ac0494bea380
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

I am trying to run Ubuntu 10.10 x64 on qemu with OVMF EFI BIOS. Everything
is fresh off the tree. While I can boot into the Bootloader and the
bootloader can boot into OS if I have disabled kvm using -no-kvm option whe=
n
I start the VM.
The qemu system crashes with the following error if I enable kvm in the VM.

!!!! X64 Exception Type - 000000000000000D !!!!
ExceptionData - 0000000000000000
RIP - 000000001FFA937A, RFL - 0000000000010206
RAX - 000000001FF351C0, RCX - 0000000000000000, RDX - 000000001FFBB1B0
RBX - 000000001FF35400, RSP - 000000001FF97540, RBP - 000000001FFBB1B0
RSI - 000000001FFBB1F0, RDI - 000000001FF35200
R8  - 0000000000000000, R9  - 000000001FFBB1EF, R10 - 000000001E5E1728
R11 - 000000001FF973D8, R12 - 000000001FFB6810, R13 - 0000000000000070
R14 - 000000001DDBAFFF, R15 - 0000000000000060
CS  - 0028, DS  - 0008, ES  - 0008, FS  - 0008, GS  - 0008, SS  - 0008
GDT - 000000001FF1CE98; 003F,                   IDT - 000000001FE88BC0; 0FF=
F
LDT - 0000000000000000, TR  - 0000000000000000
CR0 - 0000000080000023, CR2 - 0000000000000000, CR3 - 000000001FF36000
CR4 - 0000000000000668, CR8 - 0000000000000000
DR0 - 0000000000000000, DR1 - 0000000000000000, DR2 - 0000000000000000
DR3 - 0000000000000000, DR6 - 00000000FFFF0FF0, DR7 - 0000000000000400

This is a pain, because without the kvm the installation and booting is
really really slow. I tried to debug it from the EFI BIOS a little bit and
it seems that the boot loader crashed with this exception immediately after
it was started.
Other developers on OVMF and EDK2 development (EFI BIOS) have also pointed
out that in order to use Ubuntu 10.10 with EFI, you have to disable kvm.
This seems to be an issue.

If there are any pointers (or any other debug help you want from me) in
order to help root cause the issue, that would be helpful. Also, I can drop
into the EFI Shell and start the bootloader efi image manually, which
results in the same crash. Can I pass some parameters to the boot loader
image to get some more information about the crash or the boot loader
progress before the crash?

I have downloaded the Grub2 sources and am trying to look into this issue.
If someone has been able to reproduce the issue, do let me know.

--=20
Adhyas
********************************************************************
Two types have compatible type if their types are the same.
    =97 ANSI C Standard, 3.1.2.6.
********************************************************************

--0016e64c1aa40d02ac0494bea380
Content-Type: text/html; charset=windows-1252
Content-Transfer-Encoding: quoted-printable

I am trying to run Ubuntu 10.10 x64 on qemu with OVMF EFI BIOS. Everything =
is fresh off the tree. While I can boot into the Bootloader and the bootloa=
der can boot into OS if I have disabled kvm using -no-kvm option when I sta=
rt the VM.<br>
The qemu system crashes with the following error if I enable kvm in the VM.=
<br><br>!!!! X64 Exception Type - 000000000000000D !!!!<br>
ExceptionData - 0000000000000000<br>RIP - 000000001FFA937A, RFL - 000000000=
0010206<br>RAX - 000000001FF351C0, RCX - 0000000000000000, RDX - 000000001F=
FBB1B0<br>RBX - 000000001FF35400, RSP - 000000001FF97540, RBP - 000000001FF=
BB1B0<br>

RSI - 000000001FFBB1F0, RDI - 000000001FF35200<br>R8=A0 - 0000000000000000,=
 R9=A0 - 000000001FFBB1EF, R10 - 000000001E5E1728<br>R11 - 000000001FF973D8=
, R12 - 000000001FFB6810, R13 - 0000000000000070<br>R14 - 000000001DDBAFFF,=
 R15 - 0000000000000060<br>

CS=A0 - 0028, DS=A0 - 0008, ES=A0 - 0008, FS=A0 - 0008, GS=A0 - 0008, SS=A0=
 - 0008<br>GDT - 000000001FF1CE98; 003F,=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 IDT - 000000001FE88BC0; 0FFF<br>LDT - 000000000000000=
0, TR=A0 - 0000000000000000<br>CR0 - 0000000080000023, CR2 - 00000000000000=
00, CR3 - 000000001FF36000<br>

CR4 - 0000000000000668, CR8 - 0000000000000000<br>DR0 - 0000000000000000, D=
R1 - 0000000000000000, DR2 - 0000000000000000<br>DR3 - 0000000000000000, DR=
6 - 00000000FFFF0FF0, DR7 - 0000000000000400<br><br>This is a pain, because=
 without the kvm the installation and booting is really really slow. I trie=
d to debug it from the EFI BIOS a little bit and it seems that the boot loa=
der crashed with this exception immediately after it was started.<br>
Other developers on OVMF and EDK2 development (EFI BIOS) have also pointed =
out that in order to use Ubuntu 10.10 with EFI, you have to disable kvm. Th=
is seems to be an issue.<br><br>If there are any pointers (or any other deb=
ug help you want from me) in order to help root cause the issue, that would=
 be helpful. Also, I can drop into the EFI Shell and start the bootloader e=
fi image manually, which results in the same crash. Can I pass some paramet=
ers to the boot loader image to get some more information about the crash o=
r the boot loader progress before the crash?<br clear=3D"all">
<br>I have downloaded the Grub2 sources and am trying to look into this iss=
ue. If someone has been able to reproduce the issue, do let me know.<br><br=
>-- <br>Adhyas<br>*********************************************************=
***********<br>
Two types have compatible type if their types are the same.<br>=A0 =A0 =97 =
ANSI C Standard, 3.1.2.6.<br>**********************************************=
**********************<br>

--0016e64c1aa40d02ac0494bea380--

