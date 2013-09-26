Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VP7KI-0003Lp-Kl
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 04:53:34 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43933)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VP7KB-0003La-LN
	for grub-devel@gnu.org; Thu, 26 Sep 2013 04:53:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VP7K6-0003VH-5v
	for grub-devel@gnu.org; Thu, 26 Sep 2013 04:53:27 -0400
Received: from mail-ee0-x236.google.com ([2a00:1450:4013:c00::236]:42498)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VP7K5-0003V4-Pw
	for grub-devel@gnu.org; Thu, 26 Sep 2013 04:53:22 -0400
Received: by mail-ee0-f54.google.com with SMTP id e53so379800eek.27
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 01:53:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=rwO4FGxP1jtX6dWmuhHd1JG5K3HGaqRJ2W/umdRc0u0=;
	b=hkJoIL+0YOIRWotnIeajxAIOa0FuJq551qgGekfuwFtubyyk0IGAsz/tB66q3joVHn
	58F4W338oJh2n+USpvpT0d4mMPsiP38Om7S7plPzwPJzQC0kQkG51ilAu/j3aH/tiTT8
	bZvSy3H7LAehkb4taz2LVZ9kHuTzmo3nNplX29ZMTmACNAUtMDlzmaL0u/Xr8MZPypZP
	2gXpalb9rnrPS9NTCincVe7NGWn3FF1/Ya96YmSQSTnDmB7zBSuTRyqv3lHgBrbNa+PI
	Pf9JJ1TItbjCJh/3N765mF5kmVQ3EdM17tx7Rv5RqIzqqa4L2SRzV8018n0WsuGFVfdI
	bEWQ==
X-Received: by 10.14.1.196 with SMTP id 44mr1517150eed.61.1380185600748;
	Thu, 26 Sep 2013 01:53:20 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id d8sm1404816eeh.8.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 26 Sep 2013 01:53:20 -0700 (PDT)
Message-ID: <5243F5FF.4000804@gmail.com>
Date: Thu, 26 Sep 2013 10:53:19 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Install to LVM PVs
References: <l1ulib$iun$1@ger.gmane.org>
In-Reply-To: <l1ulib$iun$1@ger.gmane.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2GXJEOJBURPGQPWUJGSFQ"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::236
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
X-List-Received-Date: Thu, 26 Sep 2013 08:53:33 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2GXJEOJBURPGQPWUJGSFQ
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.09.2013 14:39, Gabriel de Perthuis wrote:
> Hello,
> This patch lets grub install to a reserved area in LVM physical volumes=
=2E
> These bootloader areas can be created with LVM 2.02.99 and the
> --bootloaderareasize argument to pvcreate and vgconvert.
> I tested it in QEMU, installing to and booting a disk that contains a P=
V
> and no partition table.
>=20
This is not how the use of this area was imagined. There are couple of
subtleties which your patch didn't take in account.
Currently there is joint developpement with LVM guys but it wasn't
published yet.
>=20
> =3D=3D=3D modified file 'grub-core/disk/lvm.c'
> --- grub-core/disk/lvm.c	2012-06-25 15:52:20 +0000
> +++ grub-core/disk/lvm.c	2013-09-25 11:03:21 +0000
> @@ -95,6 +95,38 @@
>      }
>  }
> =20
> +static struct grub_lvm_pv_header *
> +grub_lvm_get_pvh(grub_disk_t disk, char buf[static GRUB_LVM_LABEL_SIZE=
])
> +{
> +  struct grub_lvm_label_header *lh =3D (struct grub_lvm_label_header *=
) buf;
> +  unsigned int i;
> +
> +  /* Search for label. */
> +  for (i =3D 0; i < GRUB_LVM_LABEL_SCAN_SECTORS; i++)
> +    {
> +      if (grub_disk_read (disk, i, 0, GRUB_LVM_LABEL_SIZE, buf))
> +	return NULL;
> +
> +      if ((! grub_strncmp ((char *)lh->id, GRUB_LVM_LABEL_ID,
> +			   sizeof (lh->id)))
> +	  && (! grub_strncmp ((char *)lh->type, GRUB_LVM_LVM2_LABEL,
> +			      sizeof (lh->type))))
> +	break;
> +    }
> +
> +  /* Return if we didn't find a label. */
> +  if (i =3D=3D GRUB_LVM_LABEL_SCAN_SECTORS)
> +    {
> +#ifdef GRUB_UTIL
> +      grub_util_info ("no LVM signature found");
> +#endif
> +      return NULL;
> +    }
> +
> +  return (struct grub_lvm_pv_header *) (buf + grub_le_to_cpu32(lh->off=
set_xl));
> +}
> +
> +
>  static struct grub_diskfilter_vg *=20
>  grub_lvm_detect (grub_disk_t disk,
>  		 struct grub_diskfilter_pv_id *id,
> @@ -102,11 +134,10 @@
>  {
>    grub_err_t err;
>    grub_uint64_t mda_offset, mda_size;
> -  char buf[GRUB_LVM_LABEL_SIZE];
>    char vg_id[GRUB_LVM_ID_STRLEN+1];
>    char pv_id[GRUB_LVM_ID_STRLEN+1];
> +  char buf[GRUB_LVM_LABEL_SIZE];
>    char *metadatabuf, *p, *q, *vgname;
> -  struct grub_lvm_label_header *lh =3D (struct grub_lvm_label_header *=
) buf;
>    struct grub_lvm_pv_header *pvh;
>    struct grub_lvm_disk_locn *dlocn;
>    struct grub_lvm_mda_header *mdah;
> @@ -115,30 +146,9 @@
>    struct grub_diskfilter_vg *vg;
>    struct grub_diskfilter_pv *pv;
> =20
> -  /* Search for label. */
> -  for (i =3D 0; i < GRUB_LVM_LABEL_SCAN_SECTORS; i++)
> -    {
> -      err =3D grub_disk_read (disk, i, 0, sizeof(buf), buf);
> -      if (err)
> -	goto fail;
> -
> -      if ((! grub_strncmp ((char *)lh->id, GRUB_LVM_LABEL_ID,
> -			   sizeof (lh->id)))
> -	  && (! grub_strncmp ((char *)lh->type, GRUB_LVM_LVM2_LABEL,
> -			      sizeof (lh->type))))
> -	break;
> -    }
> -
> -  /* Return if we didn't find a label. */
> -  if (i =3D=3D GRUB_LVM_LABEL_SCAN_SECTORS)
> -    {
> -#ifdef GRUB_UTIL
> -      grub_util_info ("no LVM signature found");
> -#endif
> -      goto fail;
> -    }
> -
> -  pvh =3D (struct grub_lvm_pv_header *) (buf + grub_le_to_cpu32(lh->of=
fset_xl));
> +  pvh =3D grub_lvm_get_pvh(disk, buf);
> +  if (! pvh)
> +    goto fail;
> =20
>    for (i =3D 0, j =3D 0; i < GRUB_LVM_ID_LEN; i++)
>      {
> @@ -151,7 +161,7 @@
>    dlocn =3D pvh->disk_areas_xl;
> =20
>    dlocn++;
> -  /* Is it possible to have multiple data/metadata areas? I haven't
> +  /* Is it possible to have multiple data areas? I haven't
>       seen devices that have it. */
>    if (dlocn->offset)
>      {
> @@ -746,6 +756,88 @@
>    return NULL;
>  }
> =20
> +#ifdef GRUB_UTIL
> +int
> +grub_util_is_lvm(grub_disk_t disk)
> +{
> +  struct grub_diskfilter_pv_id id;
> +  struct grub_diskfilter_vg *vg;
> +  grub_disk_addr_t start_sector;
> +  vg =3D grub_lvm_detect(disk, &id, &start_sector);
> +  if (! vg)
> +    return 0;
> +  /* don't free the vg, it's held by grub_diskfilter_vg_register */
> +  grub_free(id.uuid);
> +  return 1;
> +}
> +
> +grub_err_t
> +grub_util_lvm_embed (struct grub_disk *disk, unsigned int *nsectors,
> +		     unsigned int max_nsectors,
> +		     grub_embed_type_t embed_type,
> +		     grub_disk_addr_t **sectors)
> +{
> +  char buf[GRUB_LVM_LABEL_SIZE];
> +  struct grub_lvm_pv_header *pvh;
> +  struct grub_lvm_pv_header_ext *pvh_ext;
> +  struct grub_diskfilter_pv *pv =3D NULL;
> +  struct grub_diskfilter_vg *vg =3D NULL;
> +  struct grub_lvm_disk_locn *dlocn;
> +  grub_uint64_t ba_offset, ba_size, ba_start_sector;
> +  unsigned int i;
> +
> +  if (embed_type !=3D GRUB_EMBED_PCBIOS)
> +    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> +		       "LVM curently supports only PC-BIOS embedding");
> +  if (disk->partition)
> +    return grub_error (GRUB_ERR_BUG, "disk isn't LVM");
> +  pv =3D grub_diskfilter_get_pv_from_disk (disk, &vg);
> +  if (! pv)
> +    return grub_error (GRUB_ERR_BUG, "disk isn't LVM");
> +
> +  pvh =3D grub_lvm_get_pvh(disk, buf);
> +  if (! pvh)
> +    return grub_error (GRUB_ERR_BUG, "disk isn't LVM");
> +
> +  dlocn =3D pvh->disk_areas_xl;
> +
> +  /* skip past the data area list */
> +  while (dlocn->offset)
> +    dlocn++;
> +  dlocn++;
> +  /* and the metadata area list */
> +  while (dlocn->offset)
> +    dlocn++;
> +  dlocn++;
> +
> +  pvh_ext =3D (struct grub_lvm_pv_header_ext*)dlocn;
> +  if (! pvh_ext->version_xl)
> +    return grub_error (GRUB_ERR_BUG, "LVM PV doesn't have a bootloader=
 area");
> +
> +  dlocn =3D pvh_ext->disk_areas_xl;
> +  ba_offset =3D grub_le_to_cpu64 (dlocn->offset);
> +  ba_size =3D grub_le_to_cpu64 (dlocn->size);
> +  if (! (ba_offset && ba_size))
> +    return grub_error (GRUB_ERR_BUG, "LVM PV doesn't have a bootloader=
 area");
> +  /* could be worked around with extra arithmetic if this actually hap=
pens */
> +  if (ba_offset % GRUB_DISK_SECTOR_SIZE)
> +    return grub_error (
> +      GRUB_ERR_BUG, "LVM bootloader area is improperly aligned");
> +  ba_start_sector =3D ba_offset / GRUB_DISK_SECTOR_SIZE;
> +
> +  *nsectors =3D ba_size / GRUB_DISK_SECTOR_SIZE;
> +  if (*nsectors > max_nsectors)
> +    *nsectors =3D max_nsectors;
> +
> +  *sectors =3D grub_malloc (*nsectors * sizeof (**sectors));
> +  if (!*sectors)
> +    return grub_errno;
> +  for (i =3D 0; i < *nsectors; i++)
> +    (*sectors)[i] =3D ba_start_sector + i;
> +
> +  return GRUB_ERR_NONE;
> +}
> +#endif
>  =0C
> =20
>  static struct grub_diskfilter grub_lvm_dev =3D {
>=20
> =3D=3D=3D modified file 'include/grub/diskfilter.h'
> --- include/grub/diskfilter.h	2012-06-25 15:36:50 +0000
> +++ include/grub/diskfilter.h	2013-09-25 08:59:05 +0000
> @@ -75,6 +75,9 @@
>  #ifdef GRUB_UTIL
>    char **partmaps;
>  #endif
> +  /* Optional bootloader embedding area */
> +  grub_uint64_t ba_offset;
> +  grub_uint64_t ba_size;
>  };
> =20
>  struct grub_diskfilter_lv {
>=20
> =3D=3D=3D modified file 'include/grub/emu/hostdisk.h'
> --- include/grub/emu/hostdisk.h	2013-08-22 14:50:12 +0000
> +++ include/grub/emu/hostdisk.h	2013-09-25 07:59:06 +0000
> @@ -44,9 +44,16 @@
>  char *
>  grub_util_get_ldm (grub_disk_t disk, grub_disk_addr_t start);
>  int
> +grub_util_is_lvm (grub_disk_t disk);
> +int
>  grub_util_is_ldm (grub_disk_t disk);
>  #ifdef GRUB_UTIL
>  grub_err_t
> +grub_util_lvm_embed (struct grub_disk *disk, unsigned int *nsectors,
> +		     unsigned int max_nsectors,
> +		     grub_embed_type_t embed_type,
> +		     grub_disk_addr_t **sectors);
> +grub_err_t
>  grub_util_ldm_embed (struct grub_disk *disk, unsigned int *nsectors,
>  		     unsigned int max_nsectors,
>  		     grub_embed_type_t embed_type,
>=20
> =3D=3D=3D modified file 'include/grub/lvm.h'
> --- include/grub/lvm.h	2012-01-29 13:28:01 +0000
> +++ include/grub/lvm.h	2013-09-25 08:32:31 +0000
> @@ -62,6 +62,13 @@
>    struct grub_lvm_disk_locn disk_areas_xl[0];	/* Two lists */
>  } __attribute__ ((packed));
> =20
> +struct grub_lvm_pv_header_ext {
> +  grub_uint32_t version_xl;
> +  grub_uint32_t flags_xl;
> +  /* NULL-terminated list of bootloader embedding areas */
> +  struct grub_lvm_disk_locn disk_areas_xl[0];
> +} __attribute__ ((packed));
> +
>  #define GRUB_LVM_FMTT_MAGIC "\040\114\126\115\062\040\170\133\065\101\=
045\162\060\116\052\076"
>  #define GRUB_LVM_FMTT_VERSION 1
>  #define GRUB_LVM_MDA_HEADER_SIZE 512
>=20
> =3D=3D=3D modified file 'util/grub-setup.c'
> --- util/grub-setup.c	2013-04-04 06:55:06 +0000
> +++ util/grub-setup.c	2013-09-25 11:31:47 +0000
> @@ -387,7 +387,7 @@
>        .container =3D dest_dev->disk->partition,
>        .multiple_partmaps =3D 0
>      };
> -    int is_ldm;
> +    int is_ldm, is_lvm;
>      grub_err_t err;
>      grub_disk_addr_t *sectors;
>      int i;
> @@ -411,8 +411,9 @@
>        grub_errno =3D GRUB_ERR_NONE;
> =20
>      is_ldm =3D grub_util_is_ldm (dest_dev->disk);
> +    is_lvm =3D grub_util_is_lvm (dest_dev->disk);
> =20
> -    if (fs_probe)
> +    if (!is_lvm && fs_probe)
>        {
>  	if (!fs && !ctx.dest_partmap)
>  	  grub_util_error (_("unable to identify a filesystem in %s; safety c=
heck can't be performed"),
> @@ -459,7 +460,7 @@
> =20
>      free (tmp_img);
>     =20
> -    if (! ctx.dest_partmap && ! fs && !is_ldm)
> +    if (! ctx.dest_partmap && ! fs && !is_ldm && !is_lvm)
>        {
>  	grub_util_warn ("%s", _("Attempting to install GRUB to a partitionles=
s disk or to a partition.  This is a BAD idea."));
>  	goto unable_to_embed;
> @@ -492,7 +493,10 @@
>        maxsec =3D ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)
>  		>> GRUB_DISK_SECTOR_BITS);
> =20
> -    if (is_ldm)
> +    if (is_lvm)
> +      err =3D grub_util_lvm_embed (dest_dev->disk, &nsec, maxsec,
> +				 GRUB_EMBED_PCBIOS, &sectors);
> +    else if (is_ldm)
>        err =3D grub_util_ldm_embed (dest_dev->disk, &nsec, maxsec,
>  				 GRUB_EMBED_PCBIOS, &sectors);
>      else if (ctx.dest_partmap)
> @@ -588,7 +592,7 @@
> =20
>    if (dest_dev->disk->dev->id !=3D root_dev->disk->dev->id)
>      grub_util_error ("%s", _("embedding is not possible, but this is r=
equired for "
> -			     "RAID and LVM install"));
> +			     "RAID install"));
> =20
>    {
>      grub_fs_t fs;
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2GXJEOJBURPGQPWUJGSFQ
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJD9f8ACgkQNak7dOguQgkUwQD/UIy0IDuYXhZsM1lPLl0pWOAY
OFUykArq5VIXNXq5aA0A/0Cr+Y8H0X8i4K1n8e1w+0wZASABCCHasJ0FUCfFRSDz
=nLeA
-----END PGP SIGNATURE-----

------enig2GXJEOJBURPGQPWUJGSFQ--

