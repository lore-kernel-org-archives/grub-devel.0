Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eyZ6b-0001u6-5A
	for mharc-grub-devel@gnu.org; Wed, 21 Mar 2018 04:28:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52822)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1eyZ6Y-0001tp-Sq
	for grub-devel@gnu.org; Wed, 21 Mar 2018 04:28:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1eyZ6Y-0007bn-0m
	for grub-devel@gnu.org; Wed, 21 Mar 2018 04:28:18 -0400
Received: from mail.gw90.de ([2a01:4f8:140:71f5::3]:32890)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1eyZ6X-0007bI-QG
	for grub-devel@gnu.org; Wed, 21 Mar 2018 04:28:17 -0400
Received: from [2a02:8109:b5c0:430e:fa51:1615:7b90:1d1b] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1eyZ6W-0002kt-3Q
	for grub-devel@gnu.org; Wed, 21 Mar 2018 08:28:16 +0000
Message-ID: <1521620881.7171.736.camel@users.sourceforge.net>
Subject: [PATCH v2] Makefile.am: Add `all_video` to `default_payload.elf`
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Wed, 21 Mar 2018 09:28:01 +0100
In-Reply-To: <1492379105.2561.128.camel@users.sourceforge.net>
References: <1492251954.3639.117.camel@users.sourceforge.net>
	<fc8e835b-b518-4d9c-711e-bc9a4a862722@gmail.com>
	<1492371090.2561.114.camel@users.sourceforge.net>
	<1492379105.2561.128.camel@users.sourceforge.net>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-8INAxOgo3Cs5iN9i3QaQ"
X-Mailer: Evolution 3.26.5-1+b1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a01:4f8:140:71f5::3
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 21 Mar 2018 08:28:19 -0000


--=-8INAxOgo3Cs5iN9i3QaQ
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=46rom a199bc1f64e33aa942b23fe6d16670cc6002bb6c Mon Sep 17 00:00:00 2001
From: Paul Menzel <paulepanter@users.sourceforge.net>
Date: Sun, 16 Apr 2017 21:02:58 +0200
Subject: [PATCH] Makefile.am: Add `all_video` to default_payload.elf

The module `all_video` is used in `util/grub.d/00_header.in`, and
included for grub-pc by default.

To make it easier to load such a GRUB configuration from disk with a GRUB
coreboot payload, add this module also to `default_payload.elf` by
default. That avoids a missing module error by GRUB, forcing the user to
hit enter during the start process.
---
v2: Resend and fix typo in commit message.

 Makefile.am | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Makefile.am b/Makefile.am
index 7795baeb6..80a787e57 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -424,7 +424,7 @@ bootcheck: $(BOOTCHECKS)
 if COND_i386_coreboot
 default_payload.elf: grub-mkstandalone grub-mkimage FORCE
 	test -f $@ && rm $@ || true
-	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i38=
6-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard usbms p=
art_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --install-=
modules=3D'ls linux search configfile normal cbtime cbls memrw iorw minicmd=
 lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain test s=
erial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu $(shell cat g=
rub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --fonts=3D --the=
mes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D$(srcdir)/coreboot.=
cfg
+	pkgdatadir=3D. ./grub-mkstandalone --grub-mkimage=3D./grub-mkimage -O i38=
6-coreboot -o $@ --modules=3D'ahci pata ehci uhci ohci usb_keyboard usbms p=
art_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs' --install-=
modules=3D'ls linux search configfile normal cbtime cbls memrw iorw minicmd=
 lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain test s=
erial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu all_video $(s=
hell cat grub-core/fs.lst) password_pbkdf2 $(EXTRA_PAYLOAD_MODULES)' --font=
s=3D --themes=3D --locales=3D -d grub-core/ /boot/grub/grub.cfg=3D$(srcdir)=
/coreboot.cfg
 endif
=20
 endif
--=20
2.16.2
--=-8INAxOgo3Cs5iN9i3QaQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCWrIXlQAKCRA9fVorbA4d
WNPsAJ9dysHTba9yoAnZTfddJIFDrKNcyQCfeVHUmdWwQH2WQNpqxV9+FU8jZzI=
=V4fq
-----END PGP SIGNATURE-----

--=-8INAxOgo3Cs5iN9i3QaQ--


