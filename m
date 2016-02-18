Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWQV3-0008AW-GM
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 10:28:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46726)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aWQV0-00089X-HT
	for grub-devel@gnu.org; Thu, 18 Feb 2016 10:28:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aWQUz-00045n-CI
	for grub-devel@gnu.org; Thu, 18 Feb 2016 10:28:10 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:34424)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aWQUz-00045N-1y
	for grub-devel@gnu.org; Thu, 18 Feb 2016 10:28:09 -0500
Received: by mail-wm0-x236.google.com with SMTP id b205so30148478wmb.1
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 07:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=Ek4VX0K0GbIJjRlUZce6BWztW4c0YBddgZ1e//LXbIY=;
	b=owaYS8+8giI+9N9RnsG30Whas0tC+6v+04enNfNg8CZHY8w9OOcXJxsMyOAcs3CmTD
	cJ8FSaN4dmoF9ygllYJ/Lzw8T3sFWTvZbL/OA1aV5w1EgGWpIG1YqSXxZmoC57KUo5z3
	AF/7DSNgvCPthaplKsjQNzUVawY8+E5UJYcoNZUng7MFt4S088d7jE9UaYo16ZSpUWex
	MsRgvuId/2gjQcgqSUBB79/UzifUcUttDPp2TEi0XViUSYrz3xHv9EEXh95Fz9MooTTV
	wjPGSoElqodkuE3zAZUo1jYDnNkP1mbyoAv2dTYt0/1FpOz98gZcBSrs84ck5g2FDl6I
	gSOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type;
	bh=Ek4VX0K0GbIJjRlUZce6BWztW4c0YBddgZ1e//LXbIY=;
	b=aHZ+ouLWoRYLuOyrjAqfaVWFb8IsLPNhJpM1j//vL9jeQ/HHzggOTiCIQ0NIFTT9v0
	eiytVw713/GlsDLmxCQK20rmGWCTS7rw9IN6cX1FcN9O/rRUrh5x4KzmsX93/R47jh1N
	Yq+x0pNMnvzMksatSz0LZ4IMW2Oxkr3YjdBgJJFNN13WPpdTk0SCsbWwWSV598tm3PYb
	7sFBFb3YuHvyVBmvuOCibi4oS4nLhYVon08tGhk1uUHJ23vQGRlna8EtodQ6aIdynRQl
	83vTSmtGQE/pVyfJ3reAZbf2n3ccMx2WspOXwIXc+QY1J43UXeAnjix6YBnmEmDo3+TC
	O5kQ==
X-Gm-Message-State: AG10YORVPywqR2vF/g3KJ8clJSf0U0RVUmNUyePYahHzYqFXfd7MYtdC4giUSeOKFtDgBw==
X-Received: by 10.194.92.226 with SMTP id cp2mr7997554wjb.180.1455809288400;
	Thu, 18 Feb 2016 07:28:08 -0800 (PST)
Received: from ?IPv6:2620:0:105f:fd00:a2a8:cdff:fe64:b3b5?
	([2620:0:105f:fd00:a2a8:cdff:fe64:b3b5])
	by smtp.gmail.com with ESMTPSA id
	bg1sm7066814wjc.27.2016.02.18.07.28.06 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 18 Feb 2016 07:28:06 -0800 (PST)
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <1455807659-21474-1-git-send-email-leif.lindholm@linaro.org>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <56C5E2FE.7080806@gmail.com>
Date: Thu, 18 Feb 2016 16:27:58 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.6.0
MIME-Version: 1.0
In-Reply-To: <1455807659-21474-1-git-send-email-leif.lindholm@linaro.org>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="989BA5ORRxofaV9qoGVvQKTxS3J4NHoxP"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Thu, 18 Feb 2016 15:28:11 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--989BA5ORRxofaV9qoGVvQKTxS3J4NHoxP
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 18.02.2016 16:00, Leif Lindholm wrote:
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
> Reported-by: Jeremy Linton <jeremy.linton@arm.com>
> ---
>=20
> v3 - Fixed up types and added a check on the io_align field, as per
>      Andrei's comments.
>=20
>  grub-core/disk/efi/efidisk.c | 53 ++++++++++++++++++++++++++++++++++++=
++------
>  1 file changed, 46 insertions(+), 7 deletions(-)
>=20
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.=
c
> index 1c00e3e..c1afbe4 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -463,6 +463,7 @@ grub_efidisk_open (const char *name, struct grub_di=
sk *disk)
>    int num;
>    struct grub_efidisk_data *d =3D 0;
>    grub_efi_block_io_media_t *m;
> +  unsigned long i =3D 0;
> =20
>    grub_dprintf ("efidisk", "opening %s\n", name);
> =20
> @@ -491,10 +492,21 @@ grub_efidisk_open (const char *name, struct grub_=
disk *disk)
> =20
>    disk->id =3D ((num << GRUB_CHAR_BIT) | name[0]);
>    m =3D d->block_io->media;
> +  /* Ensure required buffer alignment is a power of two (or is zero). =
*/
> +  do
> +    {
> +      if ((m->io_align & (1UL << i)) && (m->io_align & ~(1UL << i)))
> +	return grub_error (GRUB_ERR_IO, "invalid buffer alignment %d",
> +			   m->io_align);
> +    }
> +  while (++i < (sizeof (grub_addr_t) * 8));
> +
if (m->io_align & (m->io_align - 1)) { ...error handling... }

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
>    disk->total_sectors =3D m->last_block + 1;
>    /* Don't increase this value due to bug in some EFI.  */
>    disk->max_agglomerate =3D 0xa0000 >> (GRUB_DISK_CACHE_BITS + GRUB_DI=
SK_SECTOR_BITS);
> @@ -524,15 +536,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, g=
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
Rather than constantly allocating and deallocating perhaps we should
allocate maximum size and then always use the same buffer? See
max_agglomerate. We already limit to at most 640KiB per read on EFI due
to EFI bugs.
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



--989BA5ORRxofaV9qoGVvQKTxS3J4NHoxP
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlbF4wYACgkQmBXlbbo5nOvxgQEAjg5st/oxGcflEJlJgj/otkAr
dKi84K1tsBHLDApDy/QA/09tzPVjOOD8UDG0K67p6F22VP5Uz2RN67QpQSVT28Xy
=2jeB
-----END PGP SIGNATURE-----

--989BA5ORRxofaV9qoGVvQKTxS3J4NHoxP--

