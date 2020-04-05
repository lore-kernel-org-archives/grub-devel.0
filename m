Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKuUX-0004HN-Tc
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2020 21:54:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56419)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric@metricspace.net>) id 1jKuUV-0004Gx-45
 for grub-devel@gnu.org; Sat, 04 Apr 2020 21:54:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jKuUT-0001I1-Qj
 for grub-devel@gnu.org; Sat, 04 Apr 2020 21:54:27 -0400
Received: from static-108-31-38-18.washdc.fios.verizon.net
 ([108.31.38.18]:20979 helo=mail.metricspace.net)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jKuUT-0001Gs-Lg
 for grub-devel@gnu.org; Sat, 04 Apr 2020 21:54:25 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (Client did not present a certificate)
 (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id CBD495367
 for <grub-devel@gnu.org>; Sun,  5 Apr 2020 01:54:24 +0000 (UTC)
Subject: Re: Patch to add newer i386 modinfo types
To: grub-devel@gnu.org
References: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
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
Message-ID: <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
Date: Sat, 4 Apr 2020 21:54:19 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="lTu1cznKWteisOkF28Lss1B5KyZSvQmLM"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 108.31.38.18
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
X-List-Received-Date: Sun, 05 Apr 2020 01:54:28 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--lTu1cznKWteisOkF28Lss1B5KyZSvQmLM
Content-Type: multipart/mixed; boundary="o6OqD8NqDZFoTVYu0yNIBaNnkkE0G3URm";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <4047acb6-6e51-be88-4eed-ecda4ab4aa25@metricspace.net>
Subject: Re: Patch to add newer i386 modinfo types
References: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>
In-Reply-To: <aa7e0e75-6730-1644-1075-2eaf5f855970@metricspace.net>

--o6OqD8NqDZFoTVYu0yNIBaNnkkE0G3URm
Content-Type: multipart/mixed;
 boundary="------------9C5D6AEFF6E5857016527957"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------9C5D6AEFF6E5857016527957
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Here's a first attempt at a patch that adds the code necessary to pass
the EFI framebuffer info into the FreeBSD kernel.  I have tested this
successfully on real hardware.

On 4/4/20 6:57 PM, Eric McCorkle wrote:
> I'm working on trying to get GRUB to properly set up the EFI framebuffe=
r
> info for the freebsd kernel.
>=20
> This is a patch to one of the includes that adds updates the modinfo
> types to match the FreeBSD kernel sources.  Hopefully the EFI
> framebuffer patch will come shortly.
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

--------------9C5D6AEFF6E5857016527957
Content-Type: text/x-csrc; charset=UTF-8;
 name="patch-grub-core-loader-i386-bsd.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-grub-core-loader-i386-bsd.c"

--- grub-core/loader/i386/bsd.c.orig	2019-04-23 04:54:47.000000000 -0400
+++ grub-core/loader/i386/bsd.c	2020-04-04 21:47:56.073361000 -0400
@@ -76,6 +76,29 @@
 static struct grub_relocator *relocator =3D NULL;
 static struct grub_openbsd_ramdisk_descriptor openbsd_ramdisk;
=20
+#ifdef GRUB_MACHINE_EFI
+struct freebsd_efi_fb
+{
+  grub_uint64_t fb_addr;
+  grub_uint64_t fb_size;
+  grub_uint32_t fb_height;
+  grub_uint32_t fb_width;
+  grub_uint32_t fb_stride;
+  grub_uint32_t fb_mask_red;
+  grub_uint32_t fb_mask_green;
+  grub_uint32_t fb_mask_blue;
+  grub_uint32_t fb_mask_reserved;
+};
+
+struct freebsd_efi_map_header
+{
+  grub_uint64_t memory_size;
+  grub_uint64_t descriptor_size;
+  grub_uint32_t descriptor_version;
+  grub_uint8_t data[];
+};
+#endif
+
 struct bsd_tag
 {
   struct bsd_tag *next;
@@ -1567,7 +1590,56 @@
 				   FREEBSD_MODINFOMD_KERNEND, &data, len);
 	  if (err)
 	    return err;
+
+          /* TODO: add keys to keybuf */
+#ifdef GRUB_MACHINE_EFI
+          /* Add EFI firmware handle */
+          err =3D grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
+				   FREEBSD_MODINFOMD_FW_HANDLE,
+                                   &grub_efi_system_table,
+                                   sizeof (grub_efi_system_table));
+
+          if (err)
+            return err;
+
+          /* Add EFI frame buffer info */
+          struct freebsd_efi_fb efifb;
+          struct grub_video_mode_info mode_info;
+          void *framebuffer;
+
+          err =3D grub_video_get_info_and_fini (&mode_info, &framebuffer=
);
+
+          if (err)
+            return err;
+
+          efifb.fb_addr =3D (grub_addr_t) framebuffer;
+          efifb.fb_height =3D mode_info.height;
+          efifb.fb_width =3D mode_info.width;
+          efifb.fb_stride =3D mode_info.pitch / mode_info.bytes_per_pixe=
l;
+          efifb.fb_size =3D mode_info.height * mode_info.pitch;
+          efifb.fb_mask_red =3D
+            ((1 << mode_info.red_mask_size) - 1) <<
+            mode_info.red_field_pos;
+          efifb.fb_mask_green =3D
+            ((1 << mode_info.green_mask_size) - 1) <<
+            mode_info.green_field_pos;
+          efifb.fb_mask_blue =3D
+            ((1 << mode_info.blue_mask_size) - 1) <<
+            mode_info.blue_field_pos;
+          efifb.fb_mask_reserved =3D
+            ((1 << mode_info.reserved_mask_size) - 1) <<
+            mode_info.reserved_field_pos;
+          err =3D grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
+				   FREEBSD_MODINFOMD_EFI_FB,
+                                   &efifb, sizeof (efifb));
+
+          if (err)
+            return err;
+
+          /* TODO: add EFI map */
+#endif
 	}
+
       grub_bsd_get_device (&freebsd_biosdev, &unit, &slice, &part);
       freebsd_zfsguid =3D 0;
       if (!is_64bit)


--------------9C5D6AEFF6E5857016527957--

--o6OqD8NqDZFoTVYu0yNIBaNnkkE0G3URm--

--lTu1cznKWteisOkF28Lss1B5KyZSvQmLM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXok6UAAKCRDpjibYt+BV
snVbAQC8Gmn99+wzwcuFKp4FaNrTp19CYvYCuaiGXYmYykl4rQD/dy5b0VF0xDOG
ucCergfZ1CNF1VJAypVBreu0xn72ugs=
=QNkd
-----END PGP SIGNATURE-----

--lTu1cznKWteisOkF28Lss1B5KyZSvQmLM--

