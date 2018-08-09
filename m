Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fneJC-0005K5-Ub
	for mharc-grub-devel@gnu.org; Thu, 09 Aug 2018 02:20:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49344)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1fneJA-0005Hs-3z
	for grub-devel@gnu.org; Thu, 09 Aug 2018 02:20:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1fneJ8-00080L-VR
	for grub-devel@gnu.org; Thu, 09 Aug 2018 02:20:28 -0400
Received: from mail.gw90.de ([2a01:4f8:140:71f5::3]:40706)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1fneJ8-0007sJ-Nk
	for grub-devel@gnu.org; Thu, 09 Aug 2018 02:20:26 -0400
Received: from [2a02:8109:b5bf:f4d2:17a3:277b:5524:2d1] (helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.84_2) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1fneIw-0002At-WF; Thu, 09 Aug 2018 06:20:15 +0000
Message-ID: <fc81b9617c1d19ca386b7d759dfbb789380c1596.camel@users.sourceforge.net>
Subject: [PATCH v3] Makefile.am: Add `all_video` to `default_payload.elf`
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Date: Thu, 09 Aug 2018 08:20:07 +0200
In-Reply-To: <20180424102006.GB13459@router-fw-old.local.net-space.pl>
References: <1492251954.3639.117.camel@users.sourceforge.net>
	<fc8e835b-b518-4d9c-711e-bc9a4a862722@gmail.com>
	<1492371090.2561.114.camel@users.sourceforge.net>
	<1492379105.2561.128.camel@users.sourceforge.net>
	<1521620881.7171.736.camel@users.sourceforge.net>
	<6015a3c54b12e48c50387beb335e4b5c06ed1df0.camel@users.sourceforge.net>
	<20180424102006.GB13459@router-fw-old.local.net-space.pl>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-LoBOLE+bcnVtQXvyAyCf"
X-Mailer: Evolution 3.28.5-1 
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
X-List-Received-Date: Thu, 09 Aug 2018 06:20:29 -0000


--=-LoBOLE+bcnVtQXvyAyCf
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Date: Sun, 16 Apr 2017 21:02:58 +0200

The module `all_video` is used in `util/grub.d/00_header.in`, and
included for grub-pc by default.

To make it easier to load such a GRUB configuration from disk with a
GRUB built as a coreboot payload, add this module also to
`default_payload.elf` by default. That avoids a missing module error by
GRUB, forcing the user to hit enter during the start process.

    error: file `/boot/grub/i386-coreboot/all_video.mod' not found.

---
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
2.18.0

--=-LoBOLE+bcnVtQXvyAyCf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQQ8+w9d414FAVARIpk9fVorbA4dWAUCW2vdFwAKCRA9fVorbA4d
WBDMAJ9xemZhM2PPUXjxnXW+Cs3+nZW8SgCePzsSjCjDh3BxiXMqd+1vUSrVN08=
=Nwr0
-----END PGP SIGNATURE-----

--=-LoBOLE+bcnVtQXvyAyCf--


