Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fCsom-00061z-Pg
	for mharc-grub-devel@gnu.org; Sun, 29 Apr 2018 16:21:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42619)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fCsoi-00061P-P1
	for grub-devel@gnu.org; Sun, 29 Apr 2018 16:21:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fCsof-0008Kh-IP
	for grub-devel@gnu.org; Sun, 29 Apr 2018 16:21:04 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:37158)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1fCsof-0008J4-8K
	for grub-devel@gnu.org; Sun, 29 Apr 2018 16:21:01 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w3TKKwCn058026; Sun, 29 Apr 2018 20:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=ksyU8M/xbnluTihAVJA2gqu6/a+Apa2KsSuGVgHVi3o=;
	b=HPNzQPBU2IcfS2LEqhkqdy1b2vlBUMewGjaLmJgdVCGdPe6K+dAJmGIky0gPe1JiNHal
	VBDdgqXJULeNZlTRh3Bq9lexCKjXcI1DukxOqqLVnMF7qW5YyyhEHZ6AgKDUh1lwm5vW
	BHlyJY95/HOQTytwnSrE7tVaZ14sS2DynHyABJ3XEADbRszKvjGVBf3L+oYZXL1kVGLJ
	GfXkWobfefI15PGV/fYnVmfMKDLAJidX6vv35U8A0M1HwhlJ1Q/MD4auo+Z3MeyQCXFQ
	VPA7pzQTSbqUrW5JVWaKAe1MaBG5u+6MMp9JvRzJ99TAoDqXnwjuslJzNWjqUKbOhMTw
	5A== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2hmgxfj3bk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 29 Apr 2018 20:20:58 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w3TKKumf019048
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Sun, 29 Apr 2018 20:20:57 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w3TKKtMN019080;
	Sun, 29 Apr 2018 20:20:56 GMT
Received: from [172.16.177.128] (/75.166.46.4)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 29 Apr 2018 13:20:54 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180411102919.GJ26100@olila.local.net-space.pl>
Date: Sun, 29 Apr 2018 14:20:53 -0600
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4F2ADC56-C506-4B0A-A731-3559707F24BD@oracle.com>
References: <1522950835-183748-1-git-send-email-eric.snowberg@oracle.com>
	<20180411102919.GJ26100@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8878
	signatures=668698
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1804290205
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Sun, 29 Apr 2018 20:21:06 -0000


> On Apr 11, 2018, at 4:29 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Thu, Apr 05, 2018 at 10:53:55AM -0700, Eric Snowberg wrote:
>> Add a new disk driver called obdisk for IEEE1275 platforms.  =
Currently
>> the only platform using this disk driver is SPARC, however other =
IEEE1275
>> platforms could start using it if they so choose.  While the =
functionality
>> within the other IEEE1275 ofdisk driver may be suitable for PPC and =
x86, it
>=20
> s/other/current/?
>=20
>> +struct parent_dev
>> +{
>> +  struct parent_dev *next;
>> +  struct parent_dev **prev;
>> +  /* canonical parent name */
>> +  char *name;
>> +  char *type;
>> +  grub_ieee1275_ihandle_t ihandle;
>> +  grub_uint32_t address_cells;
>> +};
>=20
> Could you align all members names in one column for these structures?
>=20
>> +static struct grub_scsi_test_unit_ready tur =3D
>> +{
>> +  .opcode =3D grub_scsi_cmd_test_unit_ready,
>> +  .lun =3D 0,
>> +  .reserved1 =3D 0,
>> +  .reserved2 =3D 0,
>> +  .reserved3 =3D 0,
>> +  .control =3D 0,
>> +};
>> +
>> +static int disks_enumerated =3D 0;
>> +static struct disk_dev *disk_devs =3D NULL;
>> +static struct parent_dev *parent_devs =3D NULL;
>> +
>> +static const char *block_blacklist[] =3D {
>> +  /* Requires addition work in grub before being able to be used. */
>> +  "/iscsi-hba",
>> +  /* This block device should never be used by grub. */
>> +  "/reboot-memory@0",
>> +  0
>> +};
>=20
> I do not think that you need to set values to 0/NULL above.
> Compiler should do work for you.
>=20
>> +#define STRCMP(a, b) ((a) && (b) && (grub_strcmp (a, b) =3D=3D 0))
>> +
>> +static char *
>> +strip_ob_partition (char *path)
>> +{
>> +  char *sptr;
>> +
>> +  sptr =3D grub_strstr (path, ":");
>> +
>> +  if (sptr)
>> +    *sptr =3D '\0';
>> +
>> +  return path;
>> +}
>> +
>> +static char *
>> +remove_escaped_commas (char *src)
>=20
> s/remove/replace/?
>=20
> Hmmm... Why do not really remove them?
>=20
>> +static char *
>> +decode_grub_devname (const char *name)
>> +{
>> +  char *devpath =3D grub_malloc (grub_strlen (name) + 1);
>> +  char *p, c;
>> +
>> +  if (!devpath)
>=20
> Please be consistent. Use !devpath or devpath !=3D NULL in entire =
file.
> Same applies to comparison with 0.
>=20
>> +    return NULL;
>> +
>> +  /* Un-escape commas. */
>=20
> Is not it related to the issue which you have tried to
> fix by the patch for shell parser?

Yes. Doing it here does not impact generic GRUB2 code.

>=20
>> +static char *
>> +encode_grub_devname (const char *path)
>> +{
>> +  char *encoding, *optr;
>> +
>> +  if (path =3D=3D NULL)
>=20
> Yes, like this one please. If you like it/it is in line with other =
files of course...
>=20
>> +    return NULL;
>> +
>> +  encoding =3D grub_malloc (sizeof ("ieee1275/") + count_commas =
(path) +
>> +                          grub_strlen (path) + 1);
>> +
>> +  if (encoding =3D=3D NULL)
>=20
> Ditto.
>=20
>> +    {
>> +      grub_print_error ();
>> +      return NULL;
>> +    }
>> +
>> +  optr =3D grub_stpcpy (encoding, "ieee1275/");
>=20
> You use "ieee1275/" in various places. Please define it as a constant.
>=20
>> +static char *
>> +get_parent_devname (const char *devname)
>> +{
>> +  char *parent, *pptr;
>> +
>> +  parent =3D grub_strdup (devname);
>> +
>> +  if (parent =3D=3D NULL)
>> +    {
>> +      grub_print_error ();
>> +      return NULL;
>> +    }
>> +
>> +  pptr =3D grub_strstr (parent, "/disk@");
>=20
> A constant please...
>=20
>> +static struct parent_dev *
>> +open_parent (const char *parent)
>> +{
>> +  struct parent_dev *op;
>> +
>> +  if ((op =3D
>> +       grub_named_list_find (GRUB_AS_NAMED_LIST (parent_devs), =
parent)) =3D=3D NULL)
>=20
> Oh no, please call grub_named_list_find() in separate line and then =
check op value.
>=20
>> +  {
>> +     op =3D open_new_parent (parent);
>> +
>> +    if (op)
>> +      grub_list_push (GRUB_AS_LIST_P (&parent_devs), GRUB_AS_LIST =
(op));
>=20
> Something is wrong with alignment.
>=20
>> +static void
>> +display_parents (void)
>> +{
>> +  struct parent_dev *parent;
>> +
>> +  grub_printf ("-------------------- PARENTS =
--------------------\n");
>> +
>> +  FOR_LIST_ELEMENTS (parent, parent_devs)
>> +    {
>> +      grub_printf ("name: %s\n", parent->name);
>> +      grub_printf ("type: %s\n", parent->type);
>> +      grub_printf ("address_cells %x\n", parent->address_cells);
>=20
> Values in one column?
>=20
>> +static char *
>> +canonicalise_4cell_ua (grub_ieee1275_ihandle_t ihandle, char =
*unit_address)
>> +{
>> +  grub_uint32_t phy_lo, phy_hi, lun_lo, lun_hi;
>> +  int valid_phy =3D 0;
>> +  grub_size_t size;
>> +  char *canon =3D NULL;
>> +
>> +  valid_phy =3D grub_ieee1275_decode_unit4 (ihandle, unit_address,
>> +                                          grub_strlen =
(unit_address), &phy_lo,
>> +                                          &phy_hi, &lun_lo, =
&lun_hi);
>> +
>> +  if ((!valid_phy) && (phy_hi !=3D 0xffffffff))
>=20
> valid_phy =3D=3D 0
>=20
>> +static char *
>> +canonicalise_disk (const char *devname)
>> +{
>> +  char *canon, *parent;
>> +  struct parent_dev *op;
>> +
>> +  canon =3D grub_ieee1275_canonicalise_devname (devname);
>> +
>> +  if (canon =3D=3D NULL)
>> +    {
>> +      /* This should not happen. */
>> +      grub_error (GRUB_ERR_BAD_DEVICE, "canonicalise devname =
failed");
>> +      grub_print_error ();
>> +      return NULL;
>> +    }
>> +
>> +  /* Don't try to open the parent of a virtual device. */
>> +  if (grub_strstr (canon, "virtual-devices"))
>> +    return canon;
>> +
>> +  parent =3D get_parent_devname (canon);
>> +
>> +  if (parent =3D=3D NULL)
>> +    return NULL;
>> +
>> +  op =3D open_parent (parent);
>> +
>> +  /* Devices with 4 address cells can have many different types of =
addressing
>> +     (phy, wwn, and target lun). Use the parents encode-unit / =
decode-unit
>> +     to find the true canonical name. */
>> +  if ((op) && (op->address_cells =3D=3D 4))
>> +    {
>> +      char *unit_address, *real_unit_address, *real_canon;
>> +
>> +      unit_address =3D grub_strstr (canon, "/disk@");
>> +      unit_address +=3D grub_strlen ("/disk@");
>> +
>> +      if (unit_address =3D=3D NULL)
>> +        {
>> +          /* This should not be possible, but return the canonical =
name for
>> +             the non-disk block device. */
>> +          grub_free (parent);
>> +          return (canon);
>> +        }
>> +
>> +      real_unit_address =3D canonicalise_4cell_ua (op->ihandle, =
unit_address);
>> +
>> +      if (real_unit_address =3D=3D NULL)
>> +        {
>> +          /* This is not an error, since this function could be =
called with a devalias
>> +             containing a drive that isn't installed in the system. =
*/
>> +          grub_free (parent);
>> +          return NULL;
>> +        }
>> +
>> +      real_canon =3D grub_malloc (grub_strlen (op->name) + sizeof =
("/disk@") +
>> +                                grub_strlen (real_unit_address));
>=20
> Please calculate and assign the size in separate line and use it in
> grub_malloc() and grub_snprintf().
>=20
>> +static struct disk_dev *
>> +add_canon_disk (const char *cname)
>> +{
>> +  struct disk_dev *dev;
>> +
>> +  dev =3D grub_zalloc (sizeof (struct disk_dev));
>> +
>> +  if (!dev)
>> +    goto failed;
>> +
>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_RAW_DEVNAMES))
>> +    {
>> +    /* Append :nolabel to the end of all SPARC disks.
>> +       nolabel is mutually exclusive with all other
>> +       arguments and allows a client program to open
>> +       the entire (raw) disk. Any disk label is ignored. */
>> +
>> +      dev->raw_name =3D grub_malloc (grub_strlen (cname) + sizeof =
(":nolabel"));
>> +
>> +      if (dev->raw_name =3D=3D NULL)
>> +        goto failed;
>> +
>> +      grub_snprintf (dev->raw_name, grub_strlen (cname) + sizeof =
(":nolabel"),
>> +                     "%s:nolabel", cname);
>> +    }
>> +
>> +  /* Don't use grub_ieee1275_encode_devname here, the devpath in =
grub.cfg doesn't
>> +     understand device aliases, which the layer above sometimes =
sends us. */
>> +  dev->grub_devpath =3D encode_grub_devname(cname);
>> +
>> +  if (dev->grub_devpath =3D=3D NULL)
>> +    goto failed;
>> +
>> +  dev->name =3D grub_strdup (cname);
>> +
>> +  if (dev->name =3D=3D NULL)
>> +    goto failed;
>> +
>> +  dev->valid =3D 1;
>> +  grub_list_push (GRUB_AS_LIST_P (&disk_devs), GRUB_AS_LIST (dev));
>> +  return dev;
>> +
>> +failed:
>=20
> Use one space before each label.
>=20
>> +
>> +static grub_err_t
>> +grub_obdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
>> +		  grub_size_t size, char *dest)
>> +{
>> +  grub_err_t rval =3D GRUB_ERR_NONE;
>=20
> I would use ret instead of rval here and there.
>=20
>> +  struct disk_dev *dev;
>> +  unsigned long long pos;
>> +  grub_ssize_t result =3D 0;
>> +
>> +  if (disk->data =3D=3D NULL)
>> +    return grub_error (GRUB_ERR_BAD_DEVICE, "invalid disk data");
>> +
>> +  dev =3D (struct disk_dev *)disk->data;
>> +  pos =3D sector << disk->log_sector_size;
>> +  grub_ieee1275_seek (dev->ihandle, pos, &result);
>> +
>> +  if (result < 0)
>> +    {
>> +      dev->opened =3D 0;
>> +      return grub_error (GRUB_ERR_READ_ERROR, "seek error, can't =
seek block %llu",
>> +                         (long long) sector);
>> +    }
>> +
>> +  grub_ieee1275_read (dev->ihandle, dest, size << =
disk->log_sector_size,
>> +                      &result);
>> +
>> +  if (result !=3D (grub_ssize_t) (size  << disk->log_sector_size))
>=20
> s/  / /
>=20
>> +    {
>> +      dev->opened =3D 0;
>> +      return grub_error (GRUB_ERR_READ_ERROR, N_("failure reading =
sector 0x%llx "
>> +                                                 "from `%s'"),
>> +                         (unsigned long long) sector,
>> +                         disk->name);
>> +    }
>> +  return rval;
>> +}
>> +
>> +static void
>> +grub_obdisk_close (grub_disk_t disk)
>=20
> s/grub_obdisk_close/grub_obdisk_clear/?
>=20
>> +{
>> +  disk->data =3D NULL;
>> +  disk->id =3D 0;
>> +  disk->total_sectors =3D 0;
>> +  disk->log_sector_size =3D 0;
>=20
> grub_memset (disk, 0, sizeof (*disk));?
>=20
>> +static grub_err_t
>> +add_bootpath (void)
>> +{
>> +  struct disk_dev *ob_device;
>> +  grub_err_t rval =3D GRUB_ERR_NONE;
>> +  char *dev, *alias;
>> +  char *type;
>> +
>> +  dev =3D grub_ieee1275_get_boot_dev ();
>> +
>> +  if (dev =3D=3D NULL)
>> +    return grub_error (GRUB_ERR_OUT_OF_MEMORY, "failure adding boot =
device");
>> +
>> +  type =3D grub_ieee1275_get_device_type (dev);
>> +
>> +  if (type =3D=3D NULL)
>> +    {
>> +      grub_free (dev);
>> +      return grub_error (GRUB_ERR_OUT_OF_MEMORY, "failure adding =
boot device");
>> +    }
>> +
>> +  alias =3D NULL;
>> +
>> +  if (!(grub_strcmp (type, "network") =3D=3D 0))
>=20
> grub_strcmp (type, "network") !=3D 0
>=20
>> +static void
>> +enumerate_aliases (void)
>> +{
>> +  struct grub_ieee1275_devalias alias;
>> +
>> +  /* Some block device aliases are not in canonical form
>> +
>> +     For example:
>> +
>> +     disk3                    /pci@301/pci@1/scsi@0/disk@p3
>> +     disk2                    /pci@301/pci@1/scsi@0/disk@p2
>> +     disk1                    /pci@301/pci@1/scsi@0/disk@p1
>> +     disk                     /pci@301/pci@1/scsi@0/disk@p0
>> +     disk0                    /pci@301/pci@1/scsi@0/disk@p0
>> +
>> +     None of these devices are in canonical form.
>> +
>> +     Also, just because there is a devalias, doesn't mean there is a =
disk
>> +     at that location.  And a valid boot block device doesn't have =
to have
>> +     a devalias at all.
>> +
>> +     At this point, all valid disks have been found in the system
>> +     and devaliases that point to canonical names are stored in the
>> +     disk_devs list already. */
>=20
> I do not like comments formated in that way because it is difficult to
> differentiate code from comments at first sight. I know that coding =
style
> says something different but I am going to change it. So, please =
adhere
> to Linux kernel comments style. Here and there.

I have used the GNU GRUB2 coding style here.  Could the comment changes =
be done in a separate patch once the coding style has changed?  Possibly =
a script could be created to change them all from the old format to the =
new?

>=20
>> +  FOR_IEEE1275_DEVALIASES (alias)
>> +    {
>> +      struct disk_dev *dev;
>> +      char *canon;
>> +
>> +      if (grub_strcmp (alias.type, "block") !=3D 0)
>> +        continue;
>> +
>> +      canon =3D canonicalise_disk (alias.name);
>> +
>> +      if (canon =3D=3D NULL)
>> +        /* This is not an error, a devalias could point to a
>> +           nonexistent disk */
>> +        continue;
>> +
>> +      dev =3D grub_named_list_find (GRUB_AS_NAMED_LIST (disk_devs), =
canon);
>> +
>> +      if (dev)
>> +        {
>> +          /* If more than one alias points to the same device,
>> +             remove the previous one unless it is the boot dev,
>> +             since the upper level will use the first one. The =
reason
>> +             all the others are redone is in the case of =
hot-plugging
>> +             a disk.  If the boot disk gets hot-plugged, it will =
come
>> +             thru here with a different name without the boot_dev =
flag
>> +             set. */
>=20
> Ditto...
>=20
>> +          if ((dev->boot_dev) && (dev->grub_alias_devpath))
>> +            continue;
>> +
>> +          grub_free (dev->grub_alias_devpath);
>> +          dev->grub_alias_devpath =3D grub_ieee1275_encode_devname =
(alias.path);
>> +        }
>> +      grub_free (canon);
>> +    }
>> +}
>> +
>> +static void
>> +display_disks (void)
>> +{
>> +  struct disk_dev *dev;
>> +
>> +  grub_printf ("--------------------- DISKS =
---------------------\n");
>> +
>> +  FOR_LIST_ELEMENTS (dev, disk_devs)
>> +    {
>> +      grub_printf ("name: %s\n", dev->name);
>> +      grub_printf ("grub_devpath: %s\n", dev->grub_devpath);
>> +      grub_printf ("grub_alias_devpath: %s\n", =
dev->grub_alias_devpath);
>> +      grub_printf ("grub_decoded_devpath: %s\n", =
dev->grub_decoded_devpath);
>> +      grub_printf ("valid: %s\n", (dev->valid) ? "yes" : "no");
>> +      grub_printf ("boot_dev: %s\n", (dev->boot_dev) ? "yes" : =
"no");
>> +      grub_printf ("opened: %s\n", (dev->ihandle) ? "yes" : "no");
>> +      grub_printf ("block size: %" PRIuGRUB_UINT32_T "\n", =
dev->block_size);
>> +      grub_printf ("num blocks: %" PRIuGRUB_UINT64_T "\n", =
dev->num_blocks);
>> +      grub_printf ("log sector size: %" PRIuGRUB_UINT32_T "\n",
>> +                   dev->log_sector_size);
>> +      grub_printf ("\n");
>=20
> Could not you put all values in one column?
>=20
>> +    }
>> +
>> +  grub_printf =
("-------------------------------------------------\n");
>> +}
>> +
>> +static void
>> +display_stats (void)
>> +{
>> +  const char *debug =3D grub_env_get ("debug");
>> +
>> +  if (! debug)
>=20
> Please be consistent...
>=20
>> +
>> +
>> +static struct grub_disk_dev grub_obdisk_dev =3D
>> +  {
>> +    .name =3D "obdisk",
>> +    .id =3D GRUB_DISK_DEVICE_OBDISK_ID,
>> +    .iterate =3D grub_obdisk_iterate,
>> +    .open =3D grub_obdisk_open,
>> +    .close =3D grub_obdisk_close,
>> +    .read =3D grub_obdisk_read,
>> +    .next =3D 0
>=20
> Assignments in one column please... And drop 0 assignment.
> Compiler is your friend.
>=20

Thanks for your review, I=E2=80=99ll make all the other changes above in =
V2.



