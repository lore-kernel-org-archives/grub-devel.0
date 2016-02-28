Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZzJ4-0001ah-Bq
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 06:14:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52384)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZzJ2-0001aY-5g
	for grub-devel@gnu.org; Sun, 28 Feb 2016 06:14:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZzJ0-0000qD-TT
	for grub-devel@gnu.org; Sun, 28 Feb 2016 06:14:32 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:32932)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aZzJ0-0000pg-JF
	for grub-devel@gnu.org; Sun, 28 Feb 2016 06:14:30 -0500
Received: by mail-wm0-x22e.google.com with SMTP id l68so3232730wml.0
	for <grub-devel@gnu.org>; Sun, 28 Feb 2016 03:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to; bh=pVU9vMciBGyh6uH2diMPmQW074gCAN5BP8gYxfxuVDc=;
	b=HzHsmZqXRg9gRDeZJ4EQa2yEQbHmbIodUgVGJNo8/aGK6aDokMDmZkAXKUn+bjrbtp
	Us1HKqURWfEkygfiPWV9AbF/soV33ljaxDDcyEbW5SlMCo8E3Mf9IL4v6HIuckDLlf00
	1Piy2+IlFInAFdWzK79FnN+1RnV1r+2Xhrn/jHNZ2bGVqa5P2ft/hSTDDbrxTtSo7Kfx
	FL2Ly1RuJWMp40UaqsurJEZF91DGQjKsh2D/I4nChlQ+r6oJmtimWe4RLI/DtkuDIYAh
	eBAplP2qPptjnINBv3ooWOpDdvuHZS1+CzEtANWC6oMdHQkcZ9PnDmvK/zdI/6fcICe8
	+IJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=pVU9vMciBGyh6uH2diMPmQW074gCAN5BP8gYxfxuVDc=;
	b=Dk2iFgut1N9+0wTYaXgSf1lg86GqvPNm+8VA6GyWwJ132SAbTAQ6A0IgcCRSR3S/rK
	Li+VgkxdWboenwSHmCZtG0euzKgekRdtbia/T9gLYj8mpxTV3lXn8LRu4OeSwWcrY9Bd
	EK154dyvM6GTDfYSEkjXi+QRRiGU2RVtN90oMGRcvIOUQDx2QGl6L4nITTbHDkAykvHs
	uk0v/Hwu0EEUTzJ8pzOvacs/TNJzQcsFJlqUk+zR0PtWwBudHHzJ04+Pgnx0tTWVBqvZ
	xP8UnZWdf0/oMfw0qXPsER/kmcQEVSs/BcZScu4eW1rnTD+umk7gF1zjF9Z38edVlUnO
	A/Vw==
X-Gm-Message-State: AD7BkJKh65XToGpm2d/QJ0JhDDU+LuSCNDpoTj/uLdsppgjlLE9ROF+piKdGmP7l7zXODw==
X-Received: by 10.28.53.4 with SMTP id c4mr6687975wma.34.1456658069685;
	Sun, 28 Feb 2016 03:14:29 -0800 (PST)
Received: from ?IPv6:2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5?
	([2a02:120b:2c41:63f0:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	gg7sm20727261wjd.10.2016.02.28.03.14.28 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 28 Feb 2016 03:14:28 -0800 (PST)
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
To: grub-devel@gnu.org
References: <1455818722-21670-1-git-send-email-leif.lindholm@linaro.org>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56D2D68D.2090007@gmail.com>
Date: Sun, 28 Feb 2016 12:14:21 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
In-Reply-To: <1455818722-21670-1-git-send-email-leif.lindholm@linaro.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="SQV2rWvI9ww2vusX6NFUSRlcQGdc3i8ss"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Sun, 28 Feb 2016 11:14:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--SQV2rWvI9ww2vusX6NFUSRlcQGdc3i8ss
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 18.02.2016 19:05, Leif Lindholm wrote:
> Returned from the OpenProtocol operation, the grub_efi_block_io_media
> structure contains the io_align field, specifying the minimum alignment=

> required for buffers used in any data transfers with the device.
>=20
> Make grub_efidisk_readwrite() allocate a temporary buffer, aligned to
> this boundary, if the buffer passed to it does not already meet the
> requirements.
>=20
> Also sanity check the io_align field in grub_efidisk_open() for
> power-of-two-ness and bail if invalid.
>=20
I have committed this variant to make tests pass, so that I can release
beta3. Optimisations can go in separately after this
> Reported-by: Jeremy Linton <jeremy.linton@arm.com>
> ---
>=20
> v4 - Improved alignment checking as suggested by Vladimir, and moved
>      the error exit as requested by Andrei.
>=20
>  grub-core/disk/efi/efidisk.c | 48 ++++++++++++++++++++++++++++++++++++=
+-------
>  1 file changed, 41 insertions(+), 7 deletions(-)
>=20
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.=
c
> index 1c00e3e..e4f4c25 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -493,8 +493,15 @@ grub_efidisk_open (const char *name, struct grub_d=
isk *disk)
>    m =3D d->block_io->media;
>    /* FIXME: Probably it is better to store the block size in the disk,=

>       and total sectors should be replaced with total blocks.  */
> -  grub_dprintf ("efidisk", "m =3D %p, last block =3D %llx, block size =
=3D %x\n",
> -		m, (unsigned long long) m->last_block, m->block_size);
> +  grub_dprintf ("efidisk",
> +		"m =3D %p, last block =3D %llx, block size =3D %x, io align =3D %x\n=
",
> +		m, (unsigned long long) m->last_block, m->block_size,
> +		m->io_align);
> +
> +  /* Ensure required buffer alignment is a power of two (or is zero). =
*/
> +  if (m->io_align & (m->io_align - 1))
> +    return grub_error (GRUB_ERR_IO, "invalid buffer alignment %d", m->=
io_align);
> +
>    disk->total_sectors =3D m->last_block + 1;
>    /* Don't increase this value due to bug in some EFI.  */
>    disk->max_agglomerate =3D 0xa0000 >> (GRUB_DISK_CACHE_BITS + GRUB_DI=
SK_SECTOR_BITS);
> @@ -524,15 +531,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, g=
rub_disk_addr_t sector,
>  {
>    struct grub_efidisk_data *d;
>    grub_efi_block_io_t *bio;
> +  grub_efi_status_t status;
> +  grub_size_t io_align, num_bytes;
> +  char *aligned_buf;
> =20
>    d =3D disk->data;
>    bio =3D d->block_io;
> =20
> -  return efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,=

> -		     bio->media->media_id,
> -		     (grub_efi_uint64_t) sector,
> -		     (grub_efi_uintn_t) size << disk->log_sector_size,
> -		     buf);
> +  /* Set alignment to 1 if 0 specified */
> +  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
> +  num_bytes =3D size << disk->log_sector_size;
> +
> +  if ((grub_addr_t) buf & (io_align - 1))
> +    {
> +      aligned_buf =3D grub_memalign (io_align, num_bytes);
> +      if (! aligned_buf)
> +	return GRUB_EFI_OUT_OF_RESOURCES;
> +      if (wr)
> +	grub_memcpy (aligned_buf, buf, num_bytes);
> +    }
> +  else
> +    {
> +      aligned_buf =3D buf;
> +    }
> +
> +  status =3D  efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks),=
 bio,
> +			bio->media->media_id, (grub_efi_uint64_t) sector,
> +			(grub_efi_uintn_t) num_bytes, aligned_buf);
> +
> +  if ((grub_addr_t) buf & (io_align - 1))
> +    {
> +      if (!wr)
> +	grub_memcpy (buf, aligned_buf, num_bytes);
> +      grub_free (aligned_buf);
> +    }
> +
> +  return status;
>  }
> =20
>  static grub_err_t
>=20



--SQV2rWvI9ww2vusX6NFUSRlcQGdc3i8ss
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlbS1pMACgkQmBXlbbo5nOtWKQD9F2z7ytzJ2cMWKsRiSVxy9VCy
DRRJCOX7pL5t9w5zyvwBAJRLBuKBgNf0KIety5bUBLyVkH21MgQuD0634tQRBWa3
=pY69
-----END PGP SIGNATURE-----

--SQV2rWvI9ww2vusX6NFUSRlcQGdc3i8ss--

