Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKrjN-00055v-Uf
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2020 18:57:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41362)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric@metricspace.net>) id 1jKrjL-00055o-3s
 for grub-devel@gnu.org; Sat, 04 Apr 2020 18:57:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jKrjK-0006xg-5z
 for grub-devel@gnu.org; Sat, 04 Apr 2020 18:57:35 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:17923)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jKrjK-0006ws-11
 for grub-devel@gnu.org; Sat, 04 Apr 2020 18:57:34 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (Client did not present a certificate)
 (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 2D361535A
 for <grub-devel@gnu.org>; Sat,  4 Apr 2020 22:57:33 +0000 (UTC)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Eric McCorkle <eric@metricspace.net>
Autocrypt: addr=eric@metricspace.net; prefer-encrypt=mutual; keydata=
 mDMEXMXabRYJKwYBBAHaRw8BAQdAJ2yzSUUR7u7H/bLAFOzhPII7vvJ45zQeB60TxyCoio20
 JEVyaWMgTWNDb3JrbGUgPGVyaWNAbWV0cmljc3BhY2UubmV0PoiWBBMWCAA+FiEEG/v8wt9b
 D9+AxsV/6Y4m2LfgVbIFAlzF2m0CGwMFCQHhM4AFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AA
 CgkQ6Y4m2LfgVbJ9mwD/YpSeQ5F9gpvKFS5Bs5w1Bw7zTOfO7zJQrh9NzDbWtd0BAOSGr/i5
 zJer2pAjwambsyU0bhgHNy9IDQ7AGnidIyMHuDgEXMXabRIKKwYBBAGXVQEFAQEHQEBwYuBK
 iJPJEDtS6hbLgcDSUSbfUNA2rGp3TJ1G+7EqAwEIB4h+BBgWCAAmFiEEG/v8wt9bD9+AxsV/
 6Y4m2LfgVbIFAlzF2m0CGwwFCQHhM4AACgkQ6Y4m2LfgVbJ2kwEAlJj1z3zRJm3mmi6N81by
 nuwAxk3qcKa67WX2/F3C4soA/iwVuPMnx5RWaoX3i2eKXVNzNwzvTFfeGKxfQBOzMocM
Subject: Patch to add newer i386 modinfo types
Message-ID: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
Date: Sat, 4 Apr 2020 18:57:30 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="vFvdkMFNwl0qws19Qu3KvzDiqTo1ydTEe"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:1f11:617::107
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 04 Apr 2020 22:57:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--vFvdkMFNwl0qws19Qu3KvzDiqTo1ydTEe
Content-Type: multipart/mixed; boundary="DDiFkTpqfjMhkryxYcx6oaeDV7AGDAjHn";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
Subject: Patch to add newer i386 modinfo types

--DDiFkTpqfjMhkryxYcx6oaeDV7AGDAjHn
Content-Type: multipart/mixed;
 boundary="------------4FFB89C2D155A60F36808A98"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------4FFB89C2D155A60F36808A98
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

I'm working on trying to get GRUB to properly set up the EFI framebuffer
info for the freebsd kernel.

This is a patch to one of the includes that adds updates the modinfo
types to match the FreeBSD kernel sources.  Hopefully the EFI
framebuffer patch will come shortly.

--------------4FFB89C2D155A60F36808A98
Content-Type: text/x-chdr; charset=UTF-8;
 name="patch-include-grub-i386-freebsd_linker.h"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-include-grub-i386-freebsd_linker.h"

--- include/grub/i386/freebsd_linker.h.orig	2020-04-04 18:30:09.528583000=
 -0400
+++ include/grub/i386/freebsd_linker.h	2020-04-04 18:33:16.300613000 -040=
0
@@ -65,9 +65,18 @@
 #define FREEBSD_MODINFOMD_HOWTO		0x0007	/* boothowto */
 #define FREEBSD_MODINFOMD_KERNEND	0x0008	/* kernend */
 #define FREEBSD_MODINFOMD_SHDR		0x0009	/* section header table */
+#define FREEBSD_MODINFOMD_CTORS_ADDR    0x000a  /* address of .ctors */
+#define FREEBSD_MODINFOMD_CTORS_SIZE    0x000b  /* size of .ctors */
+#define FREEBSD_MODINFOMD_FW_HANDLE     0x000c  /* firmware dependent ha=
ndle */
+#define FREEBSD_MODINFOMD_KEYBUF        0x000d  /* crypto key intake buf=
fer */
 #define FREEBSD_MODINFOMD_NOCOPY	0x8000	/* don't copy this metadata to t=
he kernel */
=20
 #define FREEBSD_MODINFOMD_SMAP		0x1001
+#define FREEBSD_MODINFOMD_SMAP_XATTR    0x1002
+#define FREEBSD_MODINFOMD_DTBP          0x1003
+#define FREEBSD_MODINFOMD_EFI_MAP       0x1004
+#define FREEBSD_MODINFOMD_EFI_FB        0x1005
+#define FREEBSD_MODINFOMD_EFI_MODULEP   0x1006
=20
 #define FREEBSD_MODINFOMD_DEPLIST	(0x4001 | FREEBSD_MODINFOMD_NOCOPY)  /=
* depends on */
=20

--------------4FFB89C2D155A60F36808A98--

--DDiFkTpqfjMhkryxYcx6oaeDV7AGDAjHn--

--vFvdkMFNwl0qws19Qu3KvzDiqTo1ydTEe
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXokQ3AAKCRDpjibYt+BV
slrTAQDNAzuSO0FtFpy7X95bYCN0OtxFtqx8xmSxiUC3iXit9gEA+stsFEihYxKe
XzdtPlS5xFlRLUsjQjDFQzR34B/GCg0=
=EEgc
-----END PGP SIGNATURE-----

--vFvdkMFNwl0qws19Qu3KvzDiqTo1ydTEe--

