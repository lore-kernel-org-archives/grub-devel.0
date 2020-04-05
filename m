Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jLCgs-0006vc-4f
	for mharc-grub-devel@gnu.org; Sun, 05 Apr 2020 17:20:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54538)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric@metricspace.net>) id 1jLCgp-0006sw-Hf
 for grub-devel@gnu.org; Sun, 05 Apr 2020 17:20:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jLCgn-00066M-6Y
 for grub-devel@gnu.org; Sun, 05 Apr 2020 17:20:23 -0400
Received: from static-108-31-38-18.washdc.fios.verizon.net
 ([108.31.38.18]:47272 helo=mail.metricspace.net)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jLCgm-00065o-PO
 for grub-devel@gnu.org; Sun, 05 Apr 2020 17:20:21 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (Client did not present a certificate)
 (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 025845462
 for <grub-devel@gnu.org>; Sun,  5 Apr 2020 21:20:19 +0000 (UTC)
To: grub-devel@gnu.org
References: <20200405211005.28385-1-eric@metricspace.net>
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
Subject: Re: [PATCH] Add functionality for passing information to FreeBSD
 kernel
Message-ID: <4b9932fb-eac9-2da4-6db8-41b9ad4901e1@metricspace.net>
Date: Sun, 5 Apr 2020 17:20:16 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200405211005.28385-1-eric@metricspace.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="RELTFCIkANXO9f1nCD5m8SU57c0B5PLdV"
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
X-List-Received-Date: Sun, 05 Apr 2020 21:20:25 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--RELTFCIkANXO9f1nCD5m8SU57c0B5PLdV
Content-Type: multipart/mixed; boundary="BrPb80UcRFgdmx96ry2WD3VT8cPP0Gkci";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <4b9932fb-eac9-2da4-6db8-41b9ad4901e1@metricspace.net>
Subject: Re: [PATCH] Add functionality for passing information to FreeBSD
 kernel
References: <20200405211005.28385-1-eric@metricspace.net>
In-Reply-To: <20200405211005.28385-1-eric@metricspace.net>

--BrPb80UcRFgdmx96ry2WD3VT8cPP0Gkci
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

A couple of things...

First, these calls are in grub_cmd_freebsd, not grub_freebsd_boot.  They
seem to get dropped on the floor when placed in the latter, and I'm not
sure why.  This is going to cause some problems, because the EFI memory
map (which is produced by exit_boot_services) needs to get written out
as another metadata item, or else FreeBSD won't be able to use EFI
runtime services.  From the looks of things, this is a larger
restructuring than what I've done here.

Also, the GELI keys need to get passed into the kernel via keybuf
metadata.  I think I want to pull GELI code in from the FreeBSD loader,
as it's structured to do that (the current implementation has some
issues as well: it leaves key material on the stack).


On 4/5/20 5:10 PM, eric@metricspace.net wrote:
> From: Eric McCorkle <eric@metricspace.net>
>=20
> Fixes GRUB with FreeBSD to pass EFI frame buffer info into the kernel a=
t boot.
>=20
> ---
>  grub-core/loader/i386/bsd.c        | 81 ++++++++++++++++++++++++++++++=

>  include/grub/i386/freebsd_linker.h |  9 ++++
>  2 files changed, 90 insertions(+)
>=20
> diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
> index eb82391db..d3dc1d27f 100644
> --- a/grub-core/loader/i386/bsd.c
> +++ b/grub-core/loader/i386/bsd.c
> @@ -76,6 +76,21 @@ static grub_uint32_t openbsd_root;
>  static struct grub_relocator *relocator =3D NULL;
>  static struct grub_openbsd_ramdisk_descriptor openbsd_ramdisk;
> =20
> +#ifdef GRUB_MACHINE_EFI
> +struct freebsd_efi_fb
> +{
> +  grub_uint64_t fb_addr;
> +  grub_uint64_t fb_size;
> +  grub_uint32_t fb_height;
> +  grub_uint32_t fb_width;
> +  grub_uint32_t fb_stride;
> +  grub_uint32_t fb_mask_red;
> +  grub_uint32_t fb_mask_green;
> +  grub_uint32_t fb_mask_blue;
> +  grub_uint32_t fb_mask_reserved;
> +};
> +#endif
> +
>  struct bsd_tag
>  {
>    struct bsd_tag *next;
> @@ -591,6 +606,63 @@ freebsd_get_zfs (void)
>    grub_free (uuid);
>  }
> =20
> +static grub_err_t
> +grub_freebsd_setup_fw_handle (void)
> +{
> +  grub_err_t err =3D GRUB_ERR_NONE;
> +#ifdef GRUB_MACHINE_EFI
> +
> +  /* Add EFI firmware handle */
> +  err =3D grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
> +                           FREEBSD_MODINFOMD_FW_HANDLE,
> +                           &grub_efi_system_table,
> +                           sizeof (grub_efi_system_table));
> +#endif
> +  return err;
> +}
> +
> +static grub_err_t
> +grub_freebsd_setup_video (void)
> +{
> +  grub_err_t err =3D GRUB_ERR_NONE;
> +
> +#ifdef GRUB_MACHINE_EFI
> +
> +  /* Add EFI frame buffer info */
> +  struct freebsd_efi_fb efifb;
> +  struct grub_video_mode_info mode_info;
> +  void *framebuffer;
> +
> +  err =3D grub_video_get_info_and_fini (&mode_info, &framebuffer);
> +
> +  if (err)
> +    return err;
> +
> +  efifb.fb_addr =3D (grub_addr_t) framebuffer;
> +  efifb.fb_height =3D mode_info.height;
> +  efifb.fb_width =3D mode_info.width;
> +  efifb.fb_stride =3D mode_info.pitch / mode_info.bytes_per_pixel;
> +  efifb.fb_size =3D mode_info.height * mode_info.pitch;
> +  efifb.fb_mask_red =3D
> +    ((1 << mode_info.red_mask_size) - 1) <<
> +    mode_info.red_field_pos;
> +  efifb.fb_mask_green =3D
> +    ((1 << mode_info.green_mask_size) - 1) <<
> +    mode_info.green_field_pos;
> +  efifb.fb_mask_blue =3D
> +    ((1 << mode_info.blue_mask_size) - 1) <<
> +    mode_info.blue_field_pos;
> +  efifb.fb_mask_reserved =3D
> +    ((1 << mode_info.reserved_mask_size) - 1) <<
> +    mode_info.reserved_field_pos;
> +  err =3D grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
> +                           FREEBSD_MODINFOMD_EFI_FB,
> +                           &efifb, sizeof (efifb));
> +#endif
> +
> +  return err;
> +}
> +
>  static grub_err_t
>  grub_freebsd_boot (void)
>  {
> @@ -1563,11 +1635,20 @@ grub_cmd_freebsd (grub_extcmd_context_t ctxt, i=
nt argc, char *argv[])
>  	  if (err)
>  	    return err;
> =20
> +          err =3D grub_freebsd_setup_fw_handle ();
> +          if (err)
> +            return err;
> +
> +          err =3D grub_freebsd_setup_video ();
> +          if (err)
> +            return err;
> +
>  	  err =3D grub_bsd_add_meta (FREEBSD_MODINFO_METADATA |
>  				   FREEBSD_MODINFOMD_KERNEND, &data, len);
>  	  if (err)
>  	    return err;
>  	}
> +
>        grub_bsd_get_device (&freebsd_biosdev, &unit, &slice, &part);
>        freebsd_zfsguid =3D 0;
>        if (!is_64bit)
> diff --git a/include/grub/i386/freebsd_linker.h b/include/grub/i386/fre=
ebsd_linker.h
> index 3c1eb64b6..2dab21678 100644
> --- a/include/grub/i386/freebsd_linker.h
> +++ b/include/grub/i386/freebsd_linker.h
> @@ -65,9 +65,18 @@
>  #define FREEBSD_MODINFOMD_HOWTO		0x0007	/* boothowto */
>  #define FREEBSD_MODINFOMD_KERNEND	0x0008	/* kernend */
>  #define FREEBSD_MODINFOMD_SHDR		0x0009	/* section header table */
> +#define FREEBSD_MODINFOMD_CTORS_ADDR    0x000a  /* address of .ctors *=
/
> +#define FREEBSD_MODINFOMD_CTORS_SIZE    0x000b  /* size of .ctors */
> +#define FREEBSD_MODINFOMD_FW_HANDLE     0x000c  /* firmware dependent =
handle */
> +#define FREEBSD_MODINFOMD_KEYBUF        0x000d  /* crypto key intake b=
uffer */
>  #define FREEBSD_MODINFOMD_NOCOPY	0x8000	/* don't copy this metadata to=
 the kernel */
> =20
>  #define FREEBSD_MODINFOMD_SMAP		0x1001
> +#define FREEBSD_MODINFOMD_SMAP_XATTR    0x1002
> +#define FREEBSD_MODINFOMD_DTBP          0x1003
> +#define FREEBSD_MODINFOMD_EFI_MAP       0x1004
> +#define FREEBSD_MODINFOMD_EFI_FB        0x1005
> +#define FREEBSD_MODINFOMD_EFI_MODULEP   0x1006
> =20
>  #define FREEBSD_MODINFOMD_DEPLIST	(0x4001 | FREEBSD_MODINFOMD_NOCOPY) =
 /* depends on */
> =20
>=20


--BrPb80UcRFgdmx96ry2WD3VT8cPP0Gkci--

--RELTFCIkANXO9f1nCD5m8SU57c0B5PLdV
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXopLkwAKCRDpjibYt+BV
sjOwAQCCaYAW6h7C+jbUg5OzD3ZK+djLb0GWKQkEaCAY9suVFwD/fua6GsajtpFS
PPwt/wVI+KjIYPZN3EyfB18RCLEsBgE=
=6adF
-----END PGP SIGNATURE-----

--RELTFCIkANXO9f1nCD5m8SU57c0B5PLdV--

