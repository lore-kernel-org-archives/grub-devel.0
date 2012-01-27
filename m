Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rqr6A-0005uS-3D
	for mharc-grub-devel@gnu.org; Fri, 27 Jan 2012 14:04:34 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52263)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pendorbound@gmail.com>) id 1Rqr66-0005uJ-8C
	for grub-devel@gnu.org; Fri, 27 Jan 2012 14:04:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pendorbound@gmail.com>) id 1Rqr63-0003KL-Sh
	for grub-devel@gnu.org; Fri, 27 Jan 2012 14:04:30 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:54516)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pendorbound@gmail.com>) id 1Rqr63-0003KH-Oc
	for grub-devel@gnu.org; Fri, 27 Jan 2012 14:04:27 -0500
Received: by qcsg1 with SMTP id g1so1284117qcs.0
	for <grub-devel@gnu.org>; Fri, 27 Jan 2012 11:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=subject:mime-version:content-type:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to:x-mailer;
	bh=BZLXdvkMdQqmf7qXuQeleqNpiieSA/+N5TgsY+HeYX4=;
	b=us+sXPSjgtj5QTG5VBrpX/T0ps2hj1xWNvxdfBzT0ht1nPLFNkQaq5SNtwtrEAe9Ud
	uwH6QFDMHXNAw0W2IrKJIMbl7ScQZLjzYfoKPJU0MYmSBoRWmz1cIG31zl9TdWozZS1M
	VPV7lPIfo6gXWFBatTx1uso2VatYmMwTpdGR8=
Received: by 10.224.95.211 with SMTP id e19mr10258203qan.89.1327691066813;
	Fri, 27 Jan 2012 11:04:26 -0800 (PST)
Received: from [192.1.10.35] ([207.29.40.2])
	by mx.google.com with ESMTPS id m20sm16624532qaj.14.2012.01.27.11.04.24
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Jan 2012 11:04:25 -0800 (PST)
Subject: Re: [Patch] Robustly search for ZFS labels & uberblocks
Mime-Version: 1.0 (Apple Message framework v1251.1)
Content-Type: text/plain; charset=utf-8
From: Zachary Bedell <pendorbound@gmail.com>
In-Reply-To: <4F1C1ABD.1010303@gmail.com>
Date: Fri, 27 Jan 2012 14:04:24 -0500
Content-Transfer-Encoding: quoted-printable
Message-Id: <C2AFC8B8-54EC-4D2C-824D-C01B2070DBF6@gmail.com>
References: <A304D3F4-D71E-4B50-AF4C-3008327FE7A9@gmail.com>
	<4E838F85.6060001@gmail.com>
	<1326973014.6387.224.camel@watermelon.coderich.net>
	<4F1C1ABD.1010303@gmail.com>
To: =?utf-8?Q?Vladimir_=27=CF=86-coder/phcoder=27_Serbinenko?=
	<phcoder@gmail.com>
X-Mailer: Apple Mail (2.1251.1)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
Cc: grub-devel@gnu.org, Richard Laager <rlaager@wiktel.com>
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
X-List-Received-Date: Fri, 27 Jan 2012 19:04:32 -0000

Thanks for plodding through my mess.  It looks like the changes are =
committed to trunk at this point, right?  I'm trying to get a test =
together, but I've had to forward port the other changes necessary to =
support build on Linux.  I think I have those changes done in a such a =
way as they won't conflict with other platforms.  I'll try submitting =
those changes again once I'm sure everything is working. =20

I think I still have access to one of the pools that caused issues.  In =
any case, I have a pretty good memory of what the actual on-disk issues =
were, and I'm pretty sure I can take a hex editor to a disk image and =
break them appropriately.  Assuming I'm successful with that, I'll try =
to make minimal image files that can be posted somewhere for testing.

The pools in question were originally subject to an almost contrived =
level of abuse.  I was testing running swap on a ZVOL, and running into =
repeated kernel panics in the ZFSonLinux code when the pool was under =
heavy I/O.  Not a recipe for good data integrity...  In any case, the =
pools were always such that ZFS driver could import them.  In the =
majority of cases, they silently self-healed, in a few (especially where =
the good label was at the end of the device), a `zpool scrub` was =
necessary.  My metric for this stuff has been if the ZFS tools report =
errors, I'm not as worried if Grub can read the pool, but if ZFS says =
okay & Grub breaks, that worries me.

Few comments below...

On Jan 22, 2012, at 9:18 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:
> I've cleaned this patch up (attached). Can you test it on these 4K =
FSes or tell me how to create one w/o really having such a disk?
> On 19.01.2012 12:36, Richard Laager wrote:
>>  static grub_err_t
>> -uberblock_verify (uberblock_phys_t * ub, int offset)
>> +uberblock_verify (uberblock_t * uber, int offset, struct =
grub_zfs_data *data)
>>  {
>> -  uberblock_t *uber =3D&ub->ubp_uberblock;
>>    grub_err_t err;
>>    grub_zfs_endian_t endian =3D UNKNOWN_ENDIAN;
>>    zio_cksum_t zc;
>> +  void *osp =3D NULL;
>> +  grub_size_t ospsize;
>> +
>> +  if (uber->ub_txg<  data->label_txg)
>> +    return grub_error (GRUB_ERR_BAD_FS,
>> +	"ignoring partially written label: uber_txg<  label_txg");
>> =20
> I've left this part out since outside loop already looks for the =
newest txg.

Gotta double check this, but I think you're right.  Was a duplicate =
check.

>>    if (grub_zfs_to_cpu64 (uber->ub_magic, LITTLE_ENDIAN) =3D=3D =
UBERBLOCK_MAGIC
>>        &&  grub_zfs_to_cpu64 (uber->ub_version, LITTLE_ENDIAN)>  0
>> @@ -361,7 +390,19 @@
>>=20
>>    zc.zc_word[0] =3D grub_cpu_to_zfs64 (offset, endian);
>>    err =3D zio_checksum_verify (zc, ZIO_CHECKSUM_LABEL, endian,
>> -			     (char *) ub, UBERBLOCK_SIZE);
>> +			     (char *) uber, =
UBERBLOCK_SIZE(data->vdev_ashift));
>> +
>> +  if (!err)
>> +    {
>> +      /* Check that the data pointed by the rootbp is usable. */
>> +      void *osp =3D NULL;
>> +      grub_size_t ospsize;
>> +      err =3D zio_read (&uber->ub_rootbp, endian,&osp,&ospsize, =
data);
>> +      grub_free (osp);
>> +
>> +      if (!err&&  ospsize<  OBJSET_PHYS_SIZE_V14)
>> +	return grub_error (GRUB_ERR_BAD_FS, "uberblock rootbp points to =
invalid data");
>> +    }
>> =20
> Left this one out: why would it happen that uberblock checksum is =
valid but the other data in it isn't?

This one I'm a little worried about.  Had a case where the pool had a =
technically valid UB (and it was the "best" one according to what I =
understand to be the proper logic).  The DVA in the UB was right, but =
the data that DVA pointed to was junk.  Best I could tell, the original =
Grub checking mechanism would drop to alt-DVA's if the physical read =
failed, but it wouldn't if the checksum of data pointed by the DVA (but =
not the UB itself's checksum) was bad.  At that point, Grub would toss =
the entire UB, and unless it happened to get lucky and find another one =
that was good enough, it would lose the pool.

I'm going to try to get my head back into this over the weekend.  I got =
pulled away from ZFS/Linux/Gentoo/Grub stuff for a while, and have been =
spending this week bringing all the Gentoo overlay stuff I built up to =
date with latest of everything.  I've got Grub building & detecting ZFS =
at this point, so I just need to figure out why Dracut broke, and I =
think I'm fully back in business for testing.

Thanks again,
Zac

-- end of comments --

>>    return err;
>>  }
>> @@ -372,32 +413,40 @@
>>   *    Success - Pointer to the best uberblock.
>>   *    Failure - NULL
>>   */
>> -static uberblock_phys_t *
>> -find_bestub (uberblock_phys_t * ub_array, grub_disk_addr_t sector)
>> +static uberblock_t *
>> +find_bestub (char *ub_array, struct grub_zfs_data *data)
>>  {
>> -  uberblock_phys_t *ubbest =3D NULL;
>> -  int i;
>> -  grub_disk_addr_t offset;
>> +  const grub_disk_addr_t sector =3D data->vdev_phys_sector;
>> +  uberblock_t *ubbest =3D NULL;
>> +  uberblock_t *ubnext;
>> +  unsigned int i, offset, pickedub =3D 0;
>>    grub_err_t err =3D GRUB_ERR_NONE;
>>=20
>> -  for (i =3D 0; i<  (VDEV_UBERBLOCK_RING>>  VDEV_UBERBLOCK_SHIFT); =
i++)
>> +  const unsigned int UBCOUNT =3D UBERBLOCK_COUNT =
(data->vdev_ashift);
>> +  const grub_uint64_t UBBYTES =3D UBERBLOCK_SIZE =
(data->vdev_ashift);
>> +
>> +  for (i =3D 0; i<  UBCOUNT; i++)
>>      {
>> -      offset =3D (sector<<  SPA_MINBLOCKSHIFT) + VDEV_PHYS_SIZE
>> -	+ (i<<  VDEV_UBERBLOCK_SHIFT);
>> +      ubnext =3D (uberblock_t *) (i * UBBYTES + ub_array);
>> +      offset =3D (sector<<  SPA_MINBLOCKSHIFT) + VDEV_PHYS_SIZE + (i =
* UBBYTES);
>> =20
> This is wrong with respect to alignment invariants.
>> -      err =3D uberblock_verify (&ub_array[i], offset);
>> +      err =3D uberblock_verify (ubnext, offset, data);
>>        if (err)
>>  	{
>>  	  grub_errno =3D GRUB_ERR_NONE;
>>  	  continue;
>>  	}
>> -      if (ubbest =3D=3D NULL
>> -	  || vdev_uberblock_compare (&(ub_array[i].ubp_uberblock),
>> -				&(ubbest->ubp_uberblock))>  0)
>> -	ubbest =3D&ub_array[i];
>> +      if (ubbest =3D=3D NULL || vdev_uberblock_compare (ubnext, =
ubbest)>  0)
>> +	{
>> +	  ubbest =3D ubnext;
>> +	  pickedub =3D i;
>> +	}
> Skipped, it sets the variable but never uses it.
>>      }
>>    if (!ubbest)
>>      grub_errno =3D err;
>> +  else
>> +    grub_dprintf ("zfs", "Found best uberblock at idx %d, txg =
%llu\n",
>> +		  pickedub, (unsigned long long) ubbest->ub_txg);
>> =20
> Skipped, not needed.
>>    return (ubbest);
>>  }
>> @@ -515,8 +564,18 @@
>>  	  sector =3D DVA_OFFSET_TO_PHYS_SECTOR (offset);
>>  	  err =3D grub_disk_read (data->disk, sector, 0, psize, buf);
>>  	}
>> +
>>        if (!err)
>> -	return GRUB_ERR_NONE;
>> +	{
>> +	  /* Check the underlying checksum before we rule this DVA as =
"good" */
>> +	  grub_uint32_t checkalgo =3D (grub_zfs_to_cpu64 =
((bp)->blk_prop, endian)>>  40)&  0xff;
>> +	  err =3D zio_checksum_verify (bp->blk_cksum, checkalgo, endian, =
buf, psize);
>> +	  if (!err)
>> +	    return GRUB_ERR_NONE;
>> +	}
>> +
>> +      /* If read failed or checksum bad, reset the error.  Hopefully =
we've got
>> +       * some more DVA's to try. */
> Skipped, already commented on this one.
>>        grub_errno =3D GRUB_ERR_NONE;
>>      }
>>=20
>> @@ -539,12 +598,9 @@
>>    unsigned int comp;
>>    char *compbuf =3D NULL;
>>    grub_err_t err;
>> -  zio_cksum_t zc =3D bp->blk_cksum;
>> -  grub_uint32_t checksum;
>>=20
>>    *buf =3D NULL;
>>=20
>> -  checksum =3D (grub_zfs_to_cpu64((bp)->blk_prop, endian)>>  40)&  =
0xff;
>>    comp =3D (grub_zfs_to_cpu64((bp)->blk_prop, endian)>>32)&  0xff;
>>    lsize =3D (BP_IS_HOLE(bp) ? 0 :
>>  	   (((grub_zfs_to_cpu64 ((bp)->blk_prop, endian)&  0xffff) + 1)
>> @@ -580,15 +636,6 @@
>>        return err;
>>      }
>>=20
>> -  err =3D zio_checksum_verify (zc, checksum, endian, compbuf, =
psize);
>> -  if (err)
>> -    {
>> -      grub_dprintf ("zfs", "incorrect checksum\n");
>> -      grub_free (compbuf);
>> -      *buf =3D NULL;
>> -      return err;
>> -    }
>> -
>>    if (comp !=3D ZIO_COMPRESS_OFF)
>>      {
>>        *buf =3D grub_malloc (lsize);
>> @@ -1864,11 +1911,9 @@
>>  static grub_err_t
>>  check_pool_label (struct grub_zfs_data *data)
>>  {
>> -  grub_uint64_t pool_state, txg =3D 0;
>> -  char *nvlist;
>> -#if 0
>> -  char *nv;
>> -#endif
>> +  grub_uint64_t pool_state;
>> +  char *nvlist;			/* for the pool */
>> +  char *vdevnvlist;		/* for the vdev */
>>    grub_uint64_t diskguid;
>>    grub_uint64_t version;
>>    int found;
>> @@ -1898,7 +1943,9 @@
>>      }
>>    grub_dprintf ("zfs", "check 4 passed\n");
>>=20
>> -  found =3D grub_zfs_nvlist_lookup_uint64 (nvlist, =
ZPOOL_CONFIG_POOL_TXG,&txg);
>> +  data->label_txg =3D 0;
>> +  found =3D grub_zfs_nvlist_lookup_uint64 (nvlist, =
ZPOOL_CONFIG_POOL_TXG,
>> +					&data->label_txg);
> Not needed. Skipped.
>>    if (!found)
>>      {
>>        grub_free (nvlist);
>> @@ -1909,7 +1956,7 @@
>>    grub_dprintf ("zfs", "check 6 passed\n");
>>=20
>>    /* not an active device */
>> -  if (txg =3D=3D 0)
>> +  if (data->label_txg =3D=3D 0)
>>      {
>>        grub_free (nvlist);
>>        return grub_error (GRUB_ERR_BAD_FS, "zpool isn't active");
>> @@ -1931,20 +1978,32 @@
>>      {
>>        grub_free (nvlist);
>>        return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>> -			 "too new version %llu>  %llu",
>> +			 "SPA version too new %llu>  %llu",
>>  			 (unsigned long long) version,
>>  			 (unsigned long long) SPA_VERSION);
>>      }
>>    grub_dprintf ("zfs", "check 9 passed\n");
>> -#if 0
>> -  if (nvlist_lookup_value (nvlist, ZPOOL_CONFIG_VDEV_TREE,&nv,
>> -			   DATA_TYPE_NVLIST, NULL))
>> +
>> +  vdevnvlist =3D grub_zfs_nvlist_lookup_nvlist (nvlist, =
ZPOOL_CONFIG_VDEV_TREE);
>> +  if (!vdevnvlist)
>>      {
>> -      grub_free (vdev);
>> -      return (GRUB_ERR_BAD_FS);
>> +      grub_free (nvlist);
>> +      if (!grub_errno)
>> +	grub_error (GRUB_ERR_BAD_FS, ZPOOL_CONFIG_VDEV_TREE " not =
found");
>> +      return grub_errno;
>>      }
>>    grub_dprintf ("zfs", "check 10 passed\n");
>> -#endif
>> +
>> +  found =3D grub_zfs_nvlist_lookup_uint64 (vdevnvlist, =
ZPOOL_CONFIG_ASHIFT,
>> +					&data->vdev_ashift);
>> +  grub_free (vdevnvlist);
>> +  if (!found)
>> +    {
>> +      grub_free (nvlist);
>> +      if (!grub_errno)
>> +	grub_error (GRUB_ERR_BAD_FS, ZPOOL_CONFIG_ASHIFT " not found");
>> +      return grub_errno;
>> +    }
>>=20
>>    found =3D grub_zfs_nvlist_lookup_uint64 (nvlist, =
ZPOOL_CONFIG_GUID,&diskguid);
>>    if (! found)
>> @@ -1956,11 +2015,42 @@
>>      }
>>    grub_dprintf ("zfs", "check 11 passed\n");
>>=20
>> +  found =3D grub_zfs_nvlist_lookup_uint64 (nvlist, =
ZPOOL_CONFIG_POOL_GUID,&data->pool_guid);
>> +  if (! found)
>> +    {
>> +      grub_free (nvlist);
>> +      if (! grub_errno)
>> +        grub_error (GRUB_ERR_BAD_FS, ZPOOL_CONFIG_POOL_GUID " not =
found");
>> +      return grub_errno;
>> +    }
>> +   grub_dprintf ("zfs", "check 12 passed\n");
>> +
>> +
> This check is already in. Skipped.
>>    grub_free (nvlist);
>>=20
>> +  grub_dprintf ("zfs", "ZFS Pool GUID: %llu (%016llx) Label: GUID: =
%llu (%016llx), txg: %llu, SPA v%llu, ashift: %llu\n",
>> +    (unsigned long long) data->pool_guid,
>> +    (unsigned long long) data->pool_guid,
>> +    (unsigned long long) diskguid,
>> +    (unsigned long long) diskguid,
>> +    (unsigned long long) data->label_txg,
>> +    (unsigned long long) version,
>> +    (unsigned long long) data->vdev_ashift);
>> +
> Useless. Skipped.
>>    return GRUB_ERR_NONE;
>>  }
>>=20
>> +/*
>> + * vdev_label_start returns the physical disk offset (in bytes) of
>> + * label "l".
>> + */
>> +static grub_uint64_t vdev_label_start (grub_uint64_t psize, int l)
>> +{
>> +  return (l * sizeof (vdev_label_t) + (l<  VDEV_LABELS / 2 ?
>> +				       0 : psize -
>> +				       VDEV_LABELS * sizeof =
(vdev_label_t)));
>> +}
>> +
>>  static void
>>  zfs_unmount (struct grub_zfs_data *data)
>>  {
>> @@ -1979,13 +2069,13 @@
>>  zfs_mount (grub_device_t dev)
>>  {
>>    struct grub_zfs_data *data =3D 0;
>> -  int label =3D 0;
>> -  uberblock_phys_t *ub_array, *ubbest =3D NULL;
>> -  vdev_boot_header_t *bh;
>> +  int label =3D 0, bestlabel =3D -1;
>> +  char *ub_array;
>> +  uberblock_t *ubbest;
>> +  uberblock_t *ubcur =3D NULL;
>>    void *osp =3D 0;
>>    grub_size_t ospsize;
>>    grub_err_t err;
>> -  int vdevnum;
>>=20
>>    if (! dev->disk)
>>      {
>> @@ -1997,11 +2087,6 @@
>>    if (!data)
>>      return 0;
>>    grub_memset (data, 0, sizeof (*data));
>> -#if 0
>> -  /* if it's our first time here, zero the best uberblock out */
>> -  if (data->best_drive =3D=3D 0&&  data->best_part =3D=3D 0&&  =
find_best_root)
>> -    grub_memset (&current_uberblock, 0, sizeof (uberblock_t));
>> -#endif
>>=20
>>    data->disk =3D dev->disk;
>>=20
>> @@ -2012,100 +2097,129 @@
>>        return 0;
>>      }
>>=20
>> -  bh =3D grub_malloc (VDEV_BOOT_HEADER_SIZE);
>> -  if (!bh)
>> +  ubbest =3D grub_malloc (sizeof (*ubbest));
>> +  if (!ubbest)
>>      {
>>        zfs_unmount (data);
>> -      grub_free (ub_array);
>>        return 0;
>>      }
>> -
>> -  vdevnum =3D VDEV_LABELS;
>> -
>> -  /* Don't check back labels on CDROM.  */
>> -  if (grub_disk_get_size (dev->disk) =3D=3D GRUB_DISK_SIZE_UNKNOWN)
>> -    vdevnum =3D VDEV_LABELS / 2;
>> -
>> -  for (label =3D 0; ubbest =3D=3D NULL&&  label<  vdevnum; label++)
>> +  grub_memset (ubbest, 0, sizeof (*ubbest));
>> +
>> +  /* Establish some constants for where things are on the device: */
>> +
>> +  /*
>> +   *  Some eltorito stacks don't give us a size and we end up =
setting the
>> +   * size to MAXUINT, further some of these devices stop working =
once a single
>> +   * read past the end has been issued. Checking for a maximum =
part_length and
>> +   * skipping the backup labels at the end of the =
slice/partition/device
>> +   * avoids breaking down on such devices.
>> +   */
>> +  const int vdevnum =3D
>> +    grub_disk_get_size (dev->disk) =3D=3D GRUB_DISK_SIZE_UNKNOWN ?
>> +    VDEV_LABELS / 2 : VDEV_LABELS;
>> +
>> +  /* Size in bytes of the device (disk or partition) aligned to =
label size */
>> +  grub_uint64_t device_size =3D
>> +	grub_disk_get_size (dev->disk)<<  GRUB_DISK_SECTOR_BITS;
>> +  const grub_uint64_t alignedbytes =3D
>> +    P2ALIGN (device_size, (grub_uint64_t) sizeof (vdev_label_t));
>> +
>> +  for (label =3D 0; label<  vdevnum; label++)
>>      {
>> -      grub_zfs_endian_t ub_endian =3D UNKNOWN_ENDIAN;
>> -      grub_dprintf ("zfs", "label %d\n", label);
>> -
>> -      data->vdev_phys_sector
>> -	=3D label * (sizeof (vdev_label_t)>>  SPA_MINBLOCKSHIFT)
>> -	+ ((VDEV_SKIP_SIZE + VDEV_BOOT_HEADER_SIZE)>>  =
SPA_MINBLOCKSHIFT)
>> -	+ (label<  VDEV_LABELS / 2 ? 0 : grub_disk_get_size (dev->disk)
>> -	   - VDEV_LABELS * (sizeof (vdev_label_t)>>  =
SPA_MINBLOCKSHIFT));
>> +      grub_uint64_t labelstartbytes =3D vdev_label_start =
(alignedbytes, label);
>> +      grub_uint64_t labelstart =3D labelstartbytes>>  =
GRUB_DISK_SECTOR_BITS;
>> +
>> +      grub_dprintf ("zfs", "reading label %d at sector %llu (byte =
%llu)\n",
>> +		    label, (unsigned long long) labelstart,
>> +		    (unsigned long long) labelstartbytes);
>> +
>> +      data->vdev_phys_sector =3D labelstart +
>> +		((VDEV_SKIP_SIZE + VDEV_BOOT_HEADER_SIZE)>>  =
GRUB_DISK_SECTOR_BITS);
>> +
>> +      err =3D check_pool_label (data);
>> +      if (err)
>> +	{
>> +	  grub_dprintf ("zfs", "error checking label %d\n", label);
>> +	  grub_errno =3D GRUB_ERR_NONE;
>> +	  continue;
>> +	}
>> =20
> This seems like a lot of moving around but I don't see any real change =
other than aligning the size down.
>>        /* Read in the uberblock ring (128K). */
>> -      err =3D grub_disk_read (data->disk, data->vdev_phys_sector
>> -			    + (VDEV_PHYS_SIZE>>  SPA_MINBLOCKSHIFT),
>> -			    0, VDEV_UBERBLOCK_RING, (char *) ub_array);
>> -      if (err)
>> -	{
>> -	  grub_errno =3D GRUB_ERR_NONE;
>> -	  continue;
>> -	}
>> -      grub_dprintf ("zfs", "label ok %d\n", label);
>> -
>> -      ubbest =3D find_bestub (ub_array, data->vdev_phys_sector);
>> -      if (!ubbest)
>> -	{
>> -	  grub_dprintf ("zfs", "No uberblock found\n");
>> -	  grub_errno =3D GRUB_ERR_NONE;
>> -	  continue;
>> -	}
>> -      ub_endian =3D (grub_zfs_to_cpu64 =
(ubbest->ubp_uberblock.ub_magic,
>> -				     LITTLE_ENDIAN) =3D=3D =
UBERBLOCK_MAGIC
>> -		   ? LITTLE_ENDIAN : BIG_ENDIAN);
>> -      err =3D zio_read (&ubbest->ubp_uberblock.ub_rootbp,
>> -		      ub_endian,
>> -		&osp,&ospsize, data);
>> -      if (err)
>> -	{
>> -	  grub_dprintf ("zfs", "couldn't zio_read\n");
>> -	  grub_errno =3D GRUB_ERR_NONE;
>> -	  continue;
>> -	}
>> -
>> -      if (ospsize<  OBJSET_PHYS_SIZE_V14)
>> -	{
>> -	  grub_dprintf ("zfs", "osp too small\n");
>> -	  grub_free (osp);
>> -	  continue;
>> -	}
>> -      grub_dprintf ("zfs", "ubbest %p\n", ubbest);
>> -
>> -      err =3D check_pool_label (data);
>> -      if (err)
>> -	{
>> -	  grub_errno =3D GRUB_ERR_NONE;
>> -	  continue;
>> -	}
>> -#if 0
>> -      if (find_best_root&&
>> -	  vdev_uberblock_compare (&ubbest->ubp_uberblock,
>> -				&(current_uberblock))<=3D 0)
>> -	continue;
>> -#endif
>> -      /* Got the MOS. Save it at the memory addr MOS. */
>> -      grub_memmove (&(data->mos.dn),&((objset_phys_t *) =
osp)->os_meta_dnode,
>> -		    DNODE_SIZE);
>> -      data->mos.endian =3D (grub_zfs_to_cpu64 =
(ubbest->ubp_uberblock.ub_rootbp.blk_prop, ub_endian)>>  63)&  1;
>> -      grub_memmove (&(data->current_uberblock),
>> -		&ubbest->ubp_uberblock, sizeof (uberblock_t));
>> -      grub_free (ub_array);
>> -      grub_free (bh);
>> -      grub_free (osp);
>> -      return data;
>> +      err =3D grub_disk_read (data->disk,
>> +			    data->vdev_phys_sector +
>> +			    (VDEV_PHYS_SIZE>>  GRUB_DISK_SECTOR_BITS),
>> +			    0, VDEV_UBERBLOCK_RING, ub_array);
>> +      if (err)
>> +	{
>> +	  grub_dprintf ("zfs", "error reading uberblock ring for label =
%d\n", label);
>> +	  grub_errno =3D GRUB_ERR_NONE;
>> +	  continue;
>> +	}
>> +
>> +      ubcur =3D find_bestub (ub_array, data);
>> +      if (!ubcur)
>> +	{
>> +	  grub_dprintf ("zfs", "No good uberblocks found in label %d\n", =
label);
>> +	  grub_errno =3D GRUB_ERR_NONE;
>> +	  continue;
>> +	}
>> +
>> +      if (vdev_uberblock_compare (ubcur, ubbest)>  0)
>> +	{
>> +	  /* Looks like the block is good, so use it. */
>> +	  grub_memcpy (ubbest, ubcur, sizeof (*ubbest));
>> +	  bestlabel =3D label;
>> +	  grub_dprintf ("zfs", "Current best uberblock found in label =
%d\n", label);
>> +	}
>>      }
>> -  grub_error (GRUB_ERR_BAD_FS, "couldn't find a valid label");
>> -  zfs_unmount (data);
>>    grub_free (ub_array);
>> -  grub_free (bh);
>> +
>> +  /*
>> +   * We zero'd the structure to begin with.  If we never assigned to =
it,
>> +   * magic will still be zero.
>> +   */
>> +  if (!ubbest->ub_magic)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_FS, "couldn't find a valid ZFS =
label");
>> +      zfs_unmount (data);
>> +      grub_free (ubbest);
>> +      return 0;
>> +    }
>> +
>> +  grub_dprintf ("zfs", "ubbest %p in label %d\n", ubbest, =
bestlabel);
>> +
>> +  grub_zfs_endian_t ub_endian =3D
>> +    grub_zfs_to_cpu64 (ubbest->ub_magic, LITTLE_ENDIAN) =3D=3D =
UBERBLOCK_MAGIC
>> +    ? LITTLE_ENDIAN : BIG_ENDIAN;
>> +  err =3D zio_read (&ubbest->ub_rootbp, ub_endian,&osp,&ospsize, =
data);
>> +
>> +  if (err)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_FS, "couldn't zio_read object =
directory");
>> +      zfs_unmount (data);
>> +      grub_free (ubbest);
>> +      return 0;
>> +    }
>> +
>> +  if (ospsize<  OBJSET_PHYS_SIZE_V14)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_FS, "osp too small");
>> +      zfs_unmount (data);
>> +      grub_free (osp);
>> +      grub_free (ubbest);
>> +      return 0;
>> +    }
>> +
>> +  /* Got the MOS. Save it at the memory addr MOS. */
>> +  grub_memmove (&(data->mos.dn),&((objset_phys_t *) =
osp)->os_meta_dnode, DNODE_SIZE);
>> +  data->mos.endian =3D
>> +		(grub_zfs_to_cpu64 (ubbest->ub_rootbp.blk_prop, =
ub_endian)>>  63)&  1;
>> +  grub_memmove (&(data->current_uberblock), ubbest, sizeof =
(uberblock_t));
>> +
>>    grub_free (osp);
>> +  grub_free (ubbest);
>>=20
>> -  return 0;
>> +  return (data);
>>  }
>>=20
>>  grub_err_t
>> @@ -2149,33 +2263,18 @@
>>  static grub_err_t
>>  zfs_uuid (grub_device_t device, char **uuid)
>>  {
>> -  char *nvlist;
>> -  int found;
>>    struct grub_zfs_data *data;
>> -  grub_uint64_t guid;
>> -  grub_err_t err;
>> -
>> -  *uuid =3D 0;
>>=20
>>    data =3D zfs_mount (device);
>>    if (! data)
>>      return grub_errno;
>>=20
>> -  err =3D zfs_fetch_nvlist (data,&nvlist);
>> -  if (err)
>> -    {
>> -      zfs_unmount (data);
>> -      return err;
>> -    }
>> -
>> -  found =3D grub_zfs_nvlist_lookup_uint64 (nvlist, =
ZPOOL_CONFIG_POOL_GUID,&guid);
>> -  if (! found)
>> -    return grub_errno;
>> -  grub_free (nvlist);
>> -  *uuid =3D grub_xasprintf ("%016llx", (long long unsigned) guid);
>> +  *uuid =3D grub_xasprintf ("%016llx", (long long unsigned) =
data->pool_guid);
>>    zfs_unmount (data);
>> +
>>    if (! *uuid)
>>      return grub_errno;
>> +
>>    return GRUB_ERR_NONE;
>>  }
>>=20
>>=20
>> =3D=3D=3D modified file 'include/grub/zfs/uberblock_impl.h'
>> --- include/grub/zfs/uberblock_impl.h	2010-12-01 21:55:26 =
+0000
>> +++ include/grub/zfs/uberblock_impl.h	2012-01-19 11:28:09 =
+0000
>> @@ -23,6 +23,8 @@
>>  #ifndef _SYS_UBERBLOCK_IMPL_H
>>  #define	_SYS_UBERBLOCK_IMPL_H
>>=20
>> +#define UBMAX(a,b) ((a)>  (b) ? (a) : (b))
>> +
>>  /*
>>   * The uberblock version is incremented whenever an incompatible =
on-disk
>>   * format change is made to the SPA, DMU, or ZAP.
>> @@ -45,16 +47,10 @@
>>  	blkptr_t	ub_rootbp;	/* MOS objset_phys_t		=
*/
>>  } uberblock_t;
>>=20
>> -#define	UBERBLOCK_SIZE		(1ULL<<  UBERBLOCK_SHIFT)
>> -#define	VDEV_UBERBLOCK_SHIFT	UBERBLOCK_SHIFT
>> -
>> -/* XXX Uberblock_phys_t is no longer in the kernel zfs */
>> -typedef struct uberblock_phys {
>> -	uberblock_t	ubp_uberblock;
>> -	char		ubp_pad[UBERBLOCK_SIZE - sizeof (uberblock_t) -
>> -				sizeof (zio_eck_t)];
>> -	zio_eck_t	ubp_zec;
>> -} uberblock_phys_t;
>> -
>> +#define	VDEV_UBERBLOCK_SHIFT(as)	UBMAX(as, =
UBERBLOCK_SHIFT)
>> +#define	UBERBLOCK_SIZE(as)		(1ULL<<  =
VDEV_UBERBLOCK_SHIFT(as))
>> +
>> +/* Number of uberblocks that can fit in the ring at a given ashift =
*/
>> +#define UBERBLOCK_COUNT(as) (VDEV_UBERBLOCK_RING>>  =
VDEV_UBERBLOCK_SHIFT(as))
>>=20
>>  #endif	/* _SYS_UBERBLOCK_IMPL_H */
>>=20
>=20
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
> <zfs.diff>


