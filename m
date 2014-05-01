Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wfu22-0006k8-3Q
	for mharc-grub-devel@gnu.org; Thu, 01 May 2014 12:40:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48699)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wfu1r-0006ip-9Z
	for grub-devel@gnu.org; Thu, 01 May 2014 12:40:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wfu1g-0001Sy-Pp
	for grub-devel@gnu.org; Thu, 01 May 2014 12:40:11 -0400
Received: from mail-la0-x22c.google.com ([2a00:1450:4010:c03::22c]:50792)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Wfu1g-0001SS-DJ
	for grub-devel@gnu.org; Thu, 01 May 2014 12:40:00 -0400
Received: by mail-la0-f44.google.com with SMTP id hr17so2321249lab.17
	for <grub-devel@gnu.org>; Thu, 01 May 2014 09:39:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=CxbrObiQDkIK0msdwdlVc9sZEdJa572U+djZimrDfgo=;
	b=LFTRYfHUv2DYCrl/CMwZTRWEfFLhSsYRrKbIQ33xHhtZGBd3PxktDpiy9AITuBIckc
	hwzee9xMMfMwgNqDWAC0409WJomY3QOlWVTWsDsdCgt+UqqY9Qn6yqTS5hXS2mtt9u0r
	AhBjBzZEaerfpNDg7k1yi8gM1FCELc3hnjN3E9wnhDIhJSMuxo+j5Cb4/Z3pdFuK4I0f
	QUB5T2KsWjyIwkATIxplmoFhlzo1y9oaGT6U2YQi7l8lcWDk6l5Tf04niWVksvEE03K6
	aJBhgP2coUKssh1a/hUrwrNS9pKdksUkxnW1Kl/QSMfeyZTMfu8bWrtknR3cdffx0cyX
	xORA==
X-Received: by 10.112.150.162 with SMTP id uj2mr506162lbb.52.1398962399057;
	Thu, 01 May 2014 09:39:59 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id dl4sm30415412lbc.4.2014.05.01.09.39.57
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 01 May 2014 09:39:57 -0700 (PDT)
Date: Thu, 1 May 2014 20:39:56 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Unable to run grub-mkrescue powerpc ISO in QEMU
Message-ID: <20140501203956.5ca5d660@opensuse.site>
In-Reply-To: <53412598.8070801@gmail.com>
References: <20140406082457.5c46f78c@opensuse.site>
	<53412598.8070801@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/RzN+a9k0rZgTWIS+WM84nZX";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22c
Cc: phcoder@gmail.com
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
X-List-Received-Date: Thu, 01 May 2014 16:40:20 -0000

--Sig_/RzN+a9k0rZgTWIS+WM84nZX
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sun, 06 Apr 2014 11:59:52 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 06.04.2014 06:24, Andrey Borzenkov wrote:
> > Using "qemu-system-ppc -cdrom /tmp/grub2-ppc.iso -boot d
> > -nographic" (-nographic just to capture output) I get
> >=20
> CNR with either upstream or phcoder/no-libgcc. Do you put anything in
> grub.cfg?

grub.cfg is empty. Not sure what exactly changed but using QEMU 2.0 +
current no-libgcc tip + whatever was changed in build system I now get
grub prompt but it fails to access devices. Looks like something is
missing in OBP? Could you show your command line you use to start grub?

bor@opensuse:~> qemu-system-ppc -cdrom /tmp/grub2-ppc.iso -boot d -hda /dat=
astore/kvm/btrfs/hda.img -nographic
Warning: default mac address being used, creating potential for address con=
flict

>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> OpenBIOS 1.1 [Mar 10 2014 08:42]
>> Configuration device id QEMU version 1 machine id 2
>> CPUs: 1
>> Memory: 128M
>> UUID: 00000000-0000-0000-0000-000000000000
>> CPU type PowerPC,750
Welcome to OpenBIOS v1.1 built on Mar 10 2014 08:42
Trying cd:,\\:tbxi...
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
call-method color!: exception -21=20
>> call-method color! failed with error ffffffdf
Welcome to GRUB!

call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf



                          GNU GRUB  version 2.02~beta2

   Minimal BASH-like line editing is supported. For the first word, TAB  =20
   lists possible command completions. Anywhere else TAB lists possible  =20
   device or file completions.                                           =20


grub> insmod disk
call-mlshod block-size: exception -21=20
call-method block-size: exception -21 error ffffffdf
>> call-method block-size failed with error ffffffdf
(ieee1275/ide0) call-method block-size: exception -21=20
>> call-method block-size failed with error ffffffdf
(ieee1275//pci@80000000/mac-io@3/ata-1@20000/disk@0) call-method block-size=
: exception -21=20
>> call-method block-size failed with error ffffffdf
(ieee1275/
/pci@80000000/mac-io@3/ata-2@21000/cdrom@0) call-method block-size: excepti=
on -21=20
>> call-method block-size failed with error ffffffdf

grub>=20




--Sig_/RzN+a9k0rZgTWIS+WM84nZX
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlNieNwACgkQR6LMutpd94zIRQCfbbCJCvxEP7BrzM6+AYYhHTBN
b10AoJagSsiM7dHC7mzKztvv6nMSeDHJ
=J9bN
-----END PGP SIGNATURE-----

--Sig_/RzN+a9k0rZgTWIS+WM84nZX--

