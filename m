Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTr88-0006pW-Q0
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 11:59:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33062)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fTr80-0006k8-Nq
	for grub-devel@gnu.org; Fri, 15 Jun 2018 11:59:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fTr7x-0003HI-JC
	for grub-devel@gnu.org; Fri, 15 Jun 2018 11:59:08 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:46796)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1fTr7x-0003F1-4V
	for grub-devel@gnu.org; Fri, 15 Jun 2018 11:59:05 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w5FFrekV158282; Fri, 15 Jun 2018 15:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=STsBgP7zmTiakq3oPZ8nSB750LG/WzVEfanHg17egjI=;
	b=Cnj0jeGKFDggAjss0aSwFrrWm/NvoEyyHRm/Rv4FJAsE1uKwP/LpNAjv0Z0ujj1tpoiR
	m4+u/DAoWyKTR9Wi1hnO1ah1f5lBFmDLScuPNZ0XIblYvCTVstzgi0I7IrqxVCET9CVp
	5Lfxq6RRsk1hBOvsOqRa6h1H3fenB15Ec3Wog6Az9SnKGZtFTR1aTSuHjyexwjS6pfSE
	zAtT2QEG0CaEJAK6CrD7JohwVEYE8ldZD9vi8/xj962/RsqQmGZIg8FEX9kjIyNiGp4J
	gbm9vlOkQ+wVpOHw3khZ2wm3vdeZm4jK1cdbHexrhKsvS7GDq4xcIZf05zFN0V8ZSKw/
	iw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2jk0xrhm7b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 15 Jun 2018 15:59:01 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w5FFx08B025115
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 15 Jun 2018 15:59:00 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w5FFwxkW012040;
	Fri, 15 Jun 2018 15:59:00 GMT
Received: from [10.39.248.6] (/10.39.248.6)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 15 Jun 2018 08:58:59 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH v2] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180615120218.GO20016@olila.local.net-space.pl>
Date: Fri, 15 Jun 2018 09:58:56 -0600
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <3C2AB209-D05C-4C0C-B2D9-FF3C0AD7B2E7@oracle.com>
References: <1527724522-32305-1-git-send-email-eric.snowberg@oracle.com>
	<20180615120218.GO20016@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8924
	signatures=668702
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1805220000 definitions=main-1806150171
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 15 Jun 2018 15:59:12 -0000


> On Jun 15, 2018, at 6:02 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Wed, May 30, 2018 at 04:55:22PM -0700, Eric Snowberg wrote:
>> Add a new disk driver called obdisk for IEEE1275 platforms.  =
Currently
>> the only platform using this disk driver is SPARC, however other =
IEEE1275
>> platforms could start using it if they so choose.  While the =
functionality
>> within the current IEEE1275 ofdisk driver may be suitable for PPC and =
x86, it
>> presented too many problems on SPARC hardware.
>>=20
>> Within the old ofdisk, there is not a way to determine the true =
canonical
>> name for the disk.  Within Open Boot, the same disk can have multiple =
names
>> but all reference the same disk.  For example the same disk can be =
referenced
>> by its SAS WWN, using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@w5000cca02f037d6d,0
>>=20
>> It can also be referenced by its PHY identifier using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@p0
>>=20
>> It can also be referenced by its Target identifier using this form:
>>=20
>> /pci@302/pci@2/pci@0/pci@17/LSI,sas@0/disk@0
>>=20
>> Also, when the LUN=3D0, it is legal to omit the ,0 from the device =
name.  So with
>> the disk above, before taking into account the device aliases, there =
are 6 ways
>> to reference the same disk.
>>=20
>> Then it is possible to have 0 .. n device aliases all representing =
the same disk.
>> Within this new driver the true canonical name is determined using =
the the
>> IEEE1275 encode-unit and decode-unit commands when address_cells =3D=3D=
 4.  This
>> will determine the true single canonical name for the device so =
multiple ihandles
>> are not opened for the same device.  This is what frequently happens =
with the old
>> ofdisk driver.  With some devices when they are opened multiple times =
it causes
>> the entire system to hang.
>>=20
>> Another problem solved with this driver is devices that do not have a =
device
>> alias can be booted and used within GRUB. Within the old ofdisk, this =
was not
>> possible, unless it was the original boot device.  All devices behind =
a SAS
>> or SCSI parent can be found.   Within the old ofdisk, finding these =
disks
>> relied on there being an alias defined.  The alias requirement is not
>> necessary with this new driver.  It can also find devices behind a =
parent
>> after they have been hot-plugged.  This is something that is not =
possible
>> with the old ofdisk driver.
>>=20
>> The old ofdisk driver also incorrectly assumes that the device =
pointing to by a
>> device alias is in its true canonical form. This assumption is never =
made with
>> this new driver.
>>=20
>> Another issue solved with this driver is that it properly caches the =
ihandle
>> for all open devices.  The old ofdisk tries to do this by caching the =
last
>> opened ihandle.  However this does not work properly because the =
layer above
>> does not use a consistent device name for the same disk when calling =
into the
>> driver.  This is because the upper layer uses the bootpath value =
returned within
>> /chosen, other times it uses the device alias, and other times it =
uses the
>> value within grub.cfg.  It does not have a way to figure out that =
these devices
>> are the same disk.  This is not a problem with this new driver.
>>=20
>> Due to the way GRUB repeatedly opens and closes the same disk. =
Caching the
>> ihandle is important on SPARC.  Without caching, some SAS devices can =
take
>> 15 - 20 minutes to get to the GRUB menu. This ihandle caching is not =
possible
>> without correctly having the canonical disk name.
>>=20
>> When available, this driver also tries to use the deblocker #blocks =
and
>> a way of determining the disk size.
>>=20
>> Finally and probably most importantly, this new driver is also =
capable of
>> seeing all partitions on a GPT disk.  With the old driver, the GPT
>> partition table can not be read and only the first partition on the =
disk
>> can be seen.
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> Changes from v1:
>> - Addressed various coding style changes requested by Daniel Kipper
>> ---
>> grub-core/Makefile.core.def      |    1 +
>> grub-core/commands/nativedisk.c  |    1 +
>> grub-core/disk/ieee1275/obdisk.c | 1106 =
++++++++++++++++++++++++++++++++++++++
>> grub-core/kern/ieee1275/cmain.c  |    3 +
>> grub-core/kern/ieee1275/init.c   |   12 +-
>> include/grub/disk.h              |    1 +
>> include/grub/ieee1275/ieee1275.h |    2 +
>> include/grub/ieee1275/obdisk.h   |   25 +
>> 8 files changed, 1150 insertions(+), 1 deletions(-)
>> create mode 100644 grub-core/disk/ieee1275/obdisk.c
>> create mode 100644 include/grub/ieee1275/obdisk.h
>>=20
>> diff --git a/grub-core/Makefile.core.def =
b/grub-core/Makefile.core.def
>> index fc4767f..ab84aa4 100644
>> --- a/grub-core/Makefile.core.def
>> +++ b/grub-core/Makefile.core.def
>> @@ -292,6 +292,7 @@ kernel =3D {
>>   sparc64_ieee1275 =3D kern/sparc64/cache.S;
>>   sparc64_ieee1275 =3D kern/sparc64/dl.c;
>>   sparc64_ieee1275 =3D kern/sparc64/ieee1275/ieee1275.c;
>> +  sparc64_ieee1275 =3D disk/ieee1275/obdisk.c;
>>=20
>>   arm =3D kern/arm/dl.c;
>>   arm =3D kern/arm/dl_helper.c;
>> diff --git a/grub-core/commands/nativedisk.c =
b/grub-core/commands/nativedisk.c
>> index 2f56a87..2f2315d 100644
>> --- a/grub-core/commands/nativedisk.c
>> +++ b/grub-core/commands/nativedisk.c
>> @@ -66,6 +66,7 @@ get_uuid (const char *name, char **uuid, int =
getnative)
>>       /* Firmware disks.  */
>>     case GRUB_DISK_DEVICE_BIOSDISK_ID:
>>     case GRUB_DISK_DEVICE_OFDISK_ID:
>> +    case GRUB_DISK_DEVICE_OBDISK_ID:
>>     case GRUB_DISK_DEVICE_EFIDISK_ID:
>>     case GRUB_DISK_DEVICE_NAND_ID:
>>     case GRUB_DISK_DEVICE_ARCDISK_ID:
>> diff --git a/grub-core/disk/ieee1275/obdisk.c =
b/grub-core/disk/ieee1275/obdisk.c
>> new file mode 100644
>> index 0000000..0bc37e6
>> --- /dev/null
>> +++ b/grub-core/disk/ieee1275/obdisk.c
>> @@ -0,0 +1,1106 @@
>> +/* obdisk.c - Open Boot disk access.  */
>> +/*
>> + *  GRUB  --  GRand Unified Bootloader
>> + *  Copyright (C) 2018 Free Software Foundation, Inc.
>> + *
>> + *  GRUB is free software: you can redistribute it and/or modify
>> + *  it under the terms of the GNU General Public License as =
published by
>> + *  the Free Software Foundation, either version 3 of the License, =
or
>> + *  (at your option) any later version.
>> + *
>> + *  GRUB is distributed in the hope that it will be useful,
>> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
>> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
>> + *  GNU General Public License for more details.
>> + *
>> + *  You should have received a copy of the GNU General Public =
License
>> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>> + */
>> +
>> +#include <grub/disk.h>
>> +#include <grub/env.h>
>> +#include <grub/i18n.h>
>> +#include <grub/kernel.h>
>> +#include <grub/list.h>
>> +#include <grub/misc.h>
>> +#include <grub/mm.h>
>> +#include <grub/scsicmd.h>
>> +#include <grub/time.h>
>> +#include <grub/ieee1275/ieee1275.h>
>> +#include <grub/ieee1275/obdisk.h>
>> +
>> +#define IEEE1275_DEV        "ieee1275/"
>> +#define IEEE1275_DISK_ALIAS "/disk@"
>> +
>> +struct disk_dev
>> +{
>> +  struct disk_dev         *next;
>> +  struct disk_dev         **prev;
>> +  char                    *name;
>> +  char                    *raw_name;
>> +  char                    *grub_devpath;
>> +  char                    *grub_alias_devpath;
>> +  char                    *grub_decoded_devpath;
>> +  grub_ieee1275_ihandle_t ihandle;
>> +  grub_uint32_t           block_size;
>> +  grub_uint64_t           num_blocks;
>> +  unsigned int            log_sector_size;
>> +  grub_uint32_t           opened;
>> +  grub_uint32_t           valid;
>> +  grub_uint32_t           boot_dev;
>> +};
>> +
>> +struct parent_dev
>> +{
>> +  struct parent_dev       *next;
>> +  struct parent_dev       **prev;
>> +  char                    *name;
>> +  char                    *type;
>> +  grub_ieee1275_ihandle_t ihandle;
>> +  grub_uint32_t           address_cells;
>> +};
>> +
>> +static struct grub_scsi_test_unit_ready tur =3D
>> +{
>> +  .opcode    =3D grub_scsi_cmd_test_unit_ready,
>> +  .lun       =3D 0,
>> +  .reserved1 =3D 0,
>> +  .reserved2 =3D 0,
>> +  .reserved3 =3D 0,
>> +  .control   =3D 0,
>> +};
>> +
>> +static int disks_enumerated =3D 0;
>> +static struct disk_dev *disk_devs =3D NULL;
>> +static struct parent_dev *parent_devs =3D NULL;
>=20
> I would drop all these 0/NULL initializations.
> Compiler will do work for you. I asked about
> that in earlier comments.

I thought I changed everything I could without getting the warning =
Adrian found.  I=E2=80=99ll try to drop these.

>=20
>> +static const char *block_blacklist[] =3D {
>> +  /* Requires addition work in grub before being able to be used. */
>=20
> s/addition/additional/?

ok

>=20
>> +  "/iscsi-hba",
>> +  /* This block device should never be used by grub. */
>> +  "/reboot-memory@0",
>> +  0
>> +};
>> +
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
>=20
> I saw that you have decided to use "src =3D=3D NULL". Great! So, I =
would
> expect that in cases like that you use "sptr !=3D NULL". Could you fix
> that here and below. Same applies to 0 comparison.

I missed that one, I=E2=80=99ll change it.

>=20
>> +    *sptr =3D '\0';
>> +
>> +  return path;
>> +}
>> +
>> +static char *
>> +replace_escaped_commas (char *src)
>> +{
>> +  char *iptr;
>> +
>> +  if (src =3D=3D NULL)
>> +    return NULL;
>> +  for (iptr =3D src; *iptr; )
>> +    {
>> +      if ((*iptr =3D=3D '\\') && (*(iptr + 1) =3D=3D ','))
>> +        {
>> +          *iptr++ =3D '_';
>> +          *iptr++ =3D '_';
>> +        }
>> +      iptr++;
>> +    }
>> +
>> +  return src;
>> +}
>> +
>> +static int
>> +count_commas (const char *src)
>> +{
>> +  int count =3D 0;
>> +
>> +  for ( ; *src; src++)
>> +    if (*src =3D=3D ',')
>> +      count++;
>> +
>> +  return count;
>> +}
>> +
>> +static void
>> +escape_commas (const char *src, char *dest)
>=20
> I am confused by this play with commas. Could explain somewhere
> where this commas are needed unescaped, escaped, replaced, etc.
> Could not we simplify this somehow?

I=E2=80=99m open for recommendations.

>=20
> If all of this functions are really needed I would put them in
> that order in the file: escape_commas(), replace_escaped_commas(),
> and finally count_commas().

Ok, I=E2=80=99ll change the order in the file.


>=20
>> +{
>> +  const char *iptr;
>> +
>> +  for (iptr =3D src; *iptr; )
>> +    {
>> +      if (*iptr =3D=3D ',')
>> +	*dest++ =3D'\\';
>> +
>> +      *dest++ =3D *iptr++;
>> +    }
>> +
>> +  *dest =3D '\0';
>> +}
>> +
>> +static char *
>> +decode_grub_devname (const char *name)
>> +{
>> +  char *devpath =3D grub_malloc (grub_strlen (name) + 1);
>> +  char *p, c;
>> +
>> +  if (devpath =3D=3D NULL)
>> +    return NULL;
>> +
>> +  /* Un-escape commas. */
>=20
> Ugh... Another play with commas...
>=20
>> +  p =3D devpath;
>> +  while ((c =3D *name++) !=3D '\0')
>> +    {
>> +      if (c =3D=3D '\\' && *name =3D=3D ',')
>> +	{
>> +	  *p++ =3D ',';
>> +	  name++;
>> +	}
>> +      else
>> +	*p++ =3D c;
>> +    }
>> +
>> +  *p++ =3D '\0';
>> +
>> +  return devpath;
>> +}
>> +
>> +static char *
>> +encode_grub_devname (const char *path)
>> +{
>> +  char *encoding, *optr;
>> +
>> +  if (path =3D=3D NULL)
>> +    return NULL;
>> +
>> +  encoding =3D grub_malloc (sizeof (IEEE1275_DEV) + count_commas =
(path) +
>> +                          grub_strlen (path) + 1);
>> +
>> +  if (encoding =3D=3D NULL)
>> +    {
>> +      grub_print_error ();
>> +      return NULL;
>> +    }
>> +
>> +  optr =3D grub_stpcpy (encoding, IEEE1275_DEV);
>> +  escape_commas (path, optr);
>> +  return encoding;
>> +}
>> +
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
>> +  pptr =3D grub_strstr (parent, IEEE1275_DISK_ALIAS);
>> +
>> +  if (pptr)
>> +    *pptr =3D '\0';
>> +
>> +  return parent;
>> +}
>> +
>> +static void
>> +free_parent_dev (struct parent_dev *parent)
>> +{
>> +  if (parent)
>> +    {
>> +      grub_free (parent->name);
>> +      grub_free (parent->type);
>> +      grub_free (parent);
>> +    }
>> +}
>> +
>> +static struct parent_dev *
>> +init_parent (const char *parent)
>> +{
>> +  struct parent_dev *op;
>> +
>> +  op =3D grub_zalloc (sizeof (struct parent_dev));
>> +
>> +  if (op =3D=3D NULL)
>> +    {
>> +      grub_print_error ();
>> +      return NULL;
>> +    }
>> +
>> +  op->name =3D grub_strdup (parent);
>> +  op->type =3D grub_malloc (IEEE1275_MAX_PROP_LEN);
>> +
>> +  if ((op->name =3D=3D NULL) || (op->type =3D=3D NULL))
>> +    {
>> +      grub_print_error ();
>> +      free_parent_dev (op);
>> +      return NULL;
>> +    }
>> +
>> +  return op;
>> +}
>> +
>> +static struct parent_dev *
>> +open_new_parent (const char *parent)
>> +{
>> +  struct parent_dev *op =3D init_parent(parent);
>> +  grub_ieee1275_ihandle_t ihandle;
>> +  grub_ieee1275_phandle_t phandle;
>> +  grub_uint32_t address_cells =3D 2;
>> +  grub_ssize_t actual =3D 0;
>> +
>> +  if (op =3D=3D NULL)
>> +    return NULL;
>> +
>> +  grub_ieee1275_open (parent, &ihandle);
>> +
>> +  if (ihandle =3D=3D 0)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_DEVICE, "unable to open %s", parent);
>> +      grub_print_error ();
>> +      free_parent_dev (op);
>> +      return NULL;
>> +    }
>> +
>> +  if (grub_ieee1275_instance_to_package (ihandle, &phandle))
>> +    {
>> +      grub_error (GRUB_ERR_BAD_DEVICE, "unable to get parent %s", =
parent);
>> +      grub_print_error ();
>> +      free_parent_dev (op);
>> +      return NULL;
>> +    }
>> +
>> +  /*
>> +   *  IEEE Std 1275-1994 page 110: A missing "address-cells" =
property
>> +   *  signifies that the number of address cells is two. So ignore =
on error.
>> +   */
>> +  grub_ieee1275_get_integer_property (phandle, "#address-cells", =
&address_cells,
>> +                                      sizeof (address_cells), 0);
>=20
> I have a feeling that you assume that =
grub_ieee1275_get_integer_property()
> does not touch address_cells if it fails. I think that it is =
dangerous. Hence,
> I would check for error and if it happens then assign 2 to =
address_cells.

Ok, I=E2=80=99ll change this.

>=20
>> +  grub_ieee1275_get_property (phandle, "device_type", op->type,
>> +                              IEEE1275_MAX_PROP_LEN, &actual);
>=20
> s/&actual/NULL/?

ok

>=20
>> +  op->ihandle =3D ihandle;
>> +  op->address_cells =3D address_cells;
>> +  return op;
>> +}
>> +
>> +static struct parent_dev *
>> +open_parent (const char *parent)
>> +{
>> +  struct parent_dev *op;
>> +
>> +  op =3D grub_named_list_find (GRUB_AS_NAMED_LIST (parent_devs), =
parent);
>> +
>> +  if (op =3D=3D NULL)
>> +    {
>> +      op =3D open_new_parent (parent);
>> +
>> +      if (op)
>> +        grub_list_push (GRUB_AS_LIST_P (&parent_devs), GRUB_AS_LIST =
(op));
>> +    }
>> +
>> +  return op;
>> +}
>> +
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
>> +      grub_printf ("name:         %s\n", parent->name);
>> +      grub_printf ("type:         %s\n", parent->type);
>> +      grub_printf ("address_cells %x\n", parent->address_cells);
>> +    }
>> +
>> +  grub_printf =
("-------------------------------------------------\n");
>> +}
>> +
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
>> +  if ((valid_phy =3D=3D 0) && (phy_hi !=3D 0xffffffff))
>> +    canon =3D grub_ieee1275_encode_uint4 (ihandle, phy_lo, phy_hi,
>> +                                        lun_lo, lun_hi, &size);
>> +
>> +  return canon;
>> +}
>> +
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
>> +  /*
>> +   *  Devices with 4 address cells can have many different types of =
addressing
>> +   *  (phy, wwn, and target lun). Use the parents encode-unit / =
decode-unit
>> +   *  to find the true canonical name.
>> +   */
>> +  if ((op) && (op->address_cells =3D=3D 4))
>> +    {
>> +      char *unit_address, *real_unit_address, *real_canon;
>> +      grub_size_t real_unit_str_len;
>> +
>> +      unit_address =3D grub_strstr (canon, IEEE1275_DISK_ALIAS);
>> +      unit_address +=3D grub_strlen (IEEE1275_DISK_ALIAS);
>> +
>> +      if (unit_address =3D=3D NULL)
>> +        {
>> +          /*
>> +           *  This should not be possible, but return the canonical =
name for
>> +           *  the non-disk block device.
>> +           */
>> +          grub_free (parent);
>> +          return (canon);
>> +        }
>> +
>> +      real_unit_address =3D canonicalise_4cell_ua (op->ihandle, =
unit_address);
>> +
>> +      if (real_unit_address =3D=3D NULL)
>> +        {
>> +          /*
>> +           *  This is not an error, since this function could be =
called with a devalias
>> +           *  containing a drive that isn't installed in the system.
>> +           */
>> +          grub_free (parent);
>> +          return NULL;
>> +        }
>> +
>> +      real_unit_str_len =3D grub_strlen (op->name) + sizeof =
(IEEE1275_DISK_ALIAS)
>> +                          + grub_strlen (real_unit_address);
>> +
>> +      real_canon =3D grub_malloc (real_unit_str_len);
>> +
>> +      grub_snprintf (real_canon, real_unit_str_len, "%s/disk@%s",
>> +                     op->name, real_unit_address);
>> +
>> +      grub_free (canon);
>> +      canon =3D real_canon;
>> +    }
>> +
>> +  grub_free (parent);
>> +  return (canon);
>> +}
>> +
>> +static struct disk_dev *
>> +add_canon_disk (const char *cname)
>> +{
>> +  struct disk_dev *dev;
>> +
>> +  dev =3D grub_zalloc (sizeof (struct disk_dev));
>> +
>> +  if (dev =3D=3D NULL)
>> +    goto failed;
>> +
>> +  if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_RAW_DEVNAMES))
>> +    {
>> +    /*
>> +     *  Append :nolabel to the end of all SPARC disks.
>> +     *  nolabel is mutually exclusive with all other
>> +     *  arguments and allows a client program to open
>> +     *  the entire (raw) disk. Any disk label is ignored.
>> +     */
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
>> +  /*
>> +   *  Don't use grub_ieee1275_encode_devname here, the devpath in =
grub.cfg doesn't
>> +   *  understand device aliases, which the layer above sometimes =
sends us.
>> +   */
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
>> + failed:
>> +  grub_print_error ();
>> +
>> +  if (dev)
>> +    {
>> +      grub_free (dev->name);
>> +      grub_free (dev->grub_devpath);
>> +      grub_free (dev->raw_name);
>> +    }
>> +
>> +  grub_free (dev);
>> +  return NULL;
>> +}
>> +
>> +static grub_err_t
>> +add_disk (const char *path)
>> +{
>> +  grub_err_t ret =3D GRUB_ERR_NONE;
>> +  struct disk_dev *dev;
>> +  char *canon;
>> +
>> +  canon =3D canonicalise_disk (path);
>> +  dev =3D grub_named_list_find (GRUB_AS_NAMED_LIST (disk_devs), =
canon);
>> +
>> +  if ((canon !=3D NULL) && (dev =3D=3D NULL))
>> +    {
>> +      struct disk_dev *ob_device;
>> +
>> +      ob_device =3D add_canon_disk (canon);
>> +
>> +      if (ob_device =3D=3D NULL)
>> +        ret =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, "failure to add =
disk");
>> +    }
>> +  else if (dev)
>> +    dev->valid =3D 1;
>=20
> What will happen if canon =3D=3D NULL?

dev will always be equal to NULL in that case so nothing would happen =
other than the error being printed.  But I supposed it would be better =
to have a final =E2=80=9Celse" after the "else if" and set ret =3D =
grub_error with GRUB_ERR_BAD_DEVICE.=20

>=20
>> +  grub_free (canon);
>> +  return (ret);
>> +}
>> +
>> +static grub_err_t
>> +grub_obdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
>> +		  grub_size_t size, char *dest)
>> +{
>> +  grub_err_t ret =3D GRUB_ERR_NONE;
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
>> +  if (result !=3D (grub_ssize_t) (size << disk->log_sector_size))
>> +    {
>> +      dev->opened =3D 0;
>> +      return grub_error (GRUB_ERR_READ_ERROR, N_("failure reading =
sector 0x%llx "
>> +                                                 "from `%s'"),
>> +                         (unsigned long long) sector,
>> +                         disk->name);
>> +    }
>> +  return ret;
>> +}
>> +
>> +static void
>> +grub_obdisk_close (grub_disk_t disk)
>=20
> s/grub_obdisk_close/grub_obdisk_clear/?

It really is a close as far as the grub driver is concerned =
(grub_disk_dev). If you insist I=E2=80=99ll change it, but naming it =
clear doesn't make sense to me.=20

>=20
>> +{
>> +  grub_memset (disk, 0, sizeof (*disk));
>> +}
>> +
>> +static void
>> +scan_usb_disk (const char *parent)
>> +{
>> +  struct parent_dev *op;
>> +  grub_ssize_t result;
>> +
>> +  op =3D open_parent (parent);
>> +
>> +  if (op =3D=3D NULL)
>> +    {
>> +      grub_error (GRUB_ERR_BAD_DEVICE, "unable to open %s", parent);
>> +      grub_print_error ();
>> +      return;
>> +    }
>> +
>> +  if ((grub_ieee1275_set_address (op->ihandle, 0, 0) =3D=3D 0) &&
>> +      (grub_ieee1275_no_data_command (op->ihandle, &tur, &result) =3D=3D=
 0) &&
>> +      (result =3D=3D 0))
>> +    {
>> +      char *buf;
>> +
>> +      buf =3D grub_malloc (IEEE1275_MAX_PATH_LEN);
>> +
>> +      if (buf =3D=3D NULL)
>> +        {
>> +          grub_error (GRUB_ERR_OUT_OF_MEMORY, "disk scan failure");
>> +          grub_print_error ();
>> +          return;
>> +        }
>> +
>> +      grub_snprintf (buf, IEEE1275_MAX_PATH_LEN, "%s/disk@0", =
parent);
>> +      add_disk (buf);
>> +      grub_free (buf);
>> +    }
>> +}
>> +
>> +static void
>> +scan_nvme_disk (const char *path)
>> +{
>> +  char *buf;
>> +
>> +  buf =3D grub_malloc (IEEE1275_MAX_PATH_LEN);
>> +
>> +  if (buf =3D=3D NULL)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "disk scan failure");
>> +      grub_print_error ();
>> +      return;
>> +    }
>> +
>> +  grub_snprintf (buf, IEEE1275_MAX_PATH_LEN, "%s/disk@1", path);
>> +  add_disk (buf);
>> +  grub_free (buf);
>> +}
>> +
>> +static void
>> +scan_sparc_sas_2cell (struct parent_dev *op)
>> +{
>> +  grub_ssize_t result;
>> +  grub_uint8_t tgt;
>> +  char *buf;
>> +
>> +  buf =3D grub_malloc (IEEE1275_MAX_PATH_LEN);
>> +
>> +  if (buf =3D=3D NULL)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "disk scan failure");
>> +      grub_print_error ();
>> +      return;
>> +    }
>> +
>> +  for (tgt =3D 0; tgt < 0xf; tgt++)
>> +    {
>> +
>> +      if ((grub_ieee1275_set_address(op->ihandle, tgt, 0) =3D=3D 0) =
&&
>> +          (grub_ieee1275_no_data_command (op->ihandle, &tur, =
&result) =3D=3D 0) &&
>> +          (result =3D=3D 0))
>> +        {
>> +
>> +          grub_snprintf (buf, IEEE1275_MAX_PATH_LEN, "%s/disk@%"
>> +                         PRIxGRUB_UINT32_T, op->name, tgt);
>> +
>> +          add_disk (buf);
>> +        }
>> +    }
>> +}
>> +
>> +static void
>> +scan_sparc_sas_4cell (struct parent_dev *op)
>> +{
>> +  grub_uint16_t exp;
>> +  grub_uint8_t phy;
>> +  char *buf;
>> +
>> +  buf =3D grub_malloc (IEEE1275_MAX_PATH_LEN);
>> +
>> +  if (buf =3D=3D NULL)
>> +    {
>> +      grub_error (GRUB_ERR_OUT_OF_MEMORY, "disk scan failure");
>> +      grub_print_error ();
>> +      return;
>> +    }
>> +
>> +  for (exp =3D 0; exp <=3D 0x100; exp+=3D0x100)
>=20
> What is exp?

SAS expander

> And why exp <=3D 0x100; exp+=3D0x100? Could you add
> a comment here or use constants?

It is for dual port SAS disks.  I=E2=80=99ll add a comment.

>=20
>> +
>=20
> Could you drop this empty line?

ok

>=20
>> +    for (phy =3D 0; phy < 0x20; phy++)
>=20
> Why 0x20? Constant? Or comment at least?

I=E2=80=99ll make this a constant since I suppose the max number of SAS =
phys could change in the future.

>=20
>> +      {
>> +        char *canon =3D NULL;
>> +
>> +        grub_snprintf (buf, IEEE1275_MAX_PATH_LEN, "p%" =
PRIxGRUB_UINT32_T ",0",
>> +                       exp | phy);
>> +
>> +        canon =3D canonicalise_4cell_ua (op->ihandle, buf);
>> +
>> +        if (canon)
>> +          {
>> +            grub_snprintf (buf, IEEE1275_MAX_PATH_LEN, "%s/disk@%s",
>> +                           op->name, canon);
>> +
>> +            add_disk (buf);
>> +            grub_free (canon);
>> +          }
>> +      }
>> +
>> +  grub_free (buf);
>> +}
>> +
>> +static void
>> +scan_sparc_sas_disk (const char *parent)
>> +{
>> +  struct parent_dev *op;
>> +
>> +  op =3D open_parent (parent);
>> +
>> +  if ((op) && (op->address_cells =3D=3D 4))
>> +    scan_sparc_sas_4cell (op);
>> +  else if ((op) && (op->address_cells =3D=3D 2))
>> +    scan_sparc_sas_2cell (op);
>> +}
>> +
>> +static void
>> +iterate_devtree (const struct grub_ieee1275_devalias *alias)
>> +{
>> +  struct grub_ieee1275_devalias child;
>> +
>> +  if ((grub_strcmp (alias->type, "scsi-2") =3D=3D 0) ||
>> +      (grub_strcmp (alias->type, "scsi-sas") =3D=3D 0))
>> +    return scan_sparc_sas_disk (alias->path);
>> +
>> +  else if (grub_strcmp (alias->type, "nvme") =3D=3D 0)
>> +    return scan_nvme_disk (alias->path);
>> +
>> +  else if (grub_strcmp (alias->type, "scsi-usb") =3D=3D 0)
>> +    return scan_usb_disk (alias->path);
>> +
>> +  else if (grub_strcmp (alias->type, "block") =3D=3D 0)
>> +    {
>> +      const char **bl =3D block_blacklist;
>> +
>> +      while (*bl !=3D NULL)
>> +        {
>> +          if (grub_strstr (alias->path, *bl))
>> +            return;
>> +          bl++;
>> +        }
>> +
>> +      add_disk (alias->path);
>> +      return;
>> +    }
>> +
>> +  FOR_IEEE1275_DEVCHILDREN (alias->path, child)
>> +    iterate_devtree (&child);
>> +}
>> +
>> +static void
>> +unescape_devices (void)
>=20
> Why?

Many SPARC disks contain a comma within the name.  Code from various =
layers above this driver handle the comma differently.  At times they =
will strip everything to the right of the comma.  The solution I came up =
with here is self contained and will not impact generic grub2 code. So =
far it seems to work from all reports I've seen.

>=20
> In general I am happy with the changes. However, some
> my comments for earlier version are still not addressed.
> Please take a look at it and incorporate them. If you do
> not agree with something just drop me a line.
>=20
> Daniel


