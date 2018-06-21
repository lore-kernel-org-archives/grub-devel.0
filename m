Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fW5Xs-0003TR-RV
	for mharc-grub-devel@gnu.org; Thu, 21 Jun 2018 15:47:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54269)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fW5Xq-0003TB-Ch
	for grub-devel@gnu.org; Thu, 21 Jun 2018 15:47:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1fW5Xn-0000nv-5p
	for grub-devel@gnu.org; Thu, 21 Jun 2018 15:47:02 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:46578)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1fW5Xm-0000kW-RX
	for grub-devel@gnu.org; Thu, 21 Jun 2018 15:46:59 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w5LJhxTG073838; Thu, 21 Jun 2018 19:46:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=RfNevwkQ84AMRBaAH2p5cXplGeg4kBoQDvhmcG73bUU=;
	b=qif/trMwlzTxPGFA3kEfIE/SeqegOShk+PXjsquYUzgRblkrDrsaZnyfYxFJ9fN6XrBB
	l9//QOpNVNg2jJpJ73QBfLpb7PyM3tDtgsQ6W9URgldzCmU/HPwmX4sQxooa1Am974M8
	nzlpFtI1Nrwdo5dRArGb1ax76i29pjr0YzndRvVPBlCmsEAvXGzjsbo6ONwuNYfAeZ0E
	t+QBI9zZzSRJjNy2kz6ltQWaECibROBbY+nQEkTZcnJv6BtDlJx/q2CsEEeWcqcFjomz
	euuYiis5xKBH8NBSBrTBOLFwcmSbXpk41nh2BgNOElthdAJwBZnmJFupV9pLsbDaOOxu
	CQ== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2jmtgx3f1a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Jun 2018 19:46:54 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w5LJksXg009549
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Jun 2018 19:46:54 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w5LJkse9009887;
	Thu, 21 Jun 2018 19:46:54 GMT
Received: from [10.39.212.211] (/10.39.212.211)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Jun 2018 12:46:53 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH v2] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180621165822.GA20016@olila.local.net-space.pl>
Date: Thu, 21 Jun 2018 13:46:46 -0600
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <DAFA4C7F-FA35-476A-A670-D4B3CFC869BE@oracle.com>
References: <1527724522-32305-1-git-send-email-eric.snowberg@oracle.com>
	<20180615120218.GO20016@olila.local.net-space.pl>
	<3C2AB209-D05C-4C0C-B2D9-FF3C0AD7B2E7@oracle.com>
	<20180621165822.GA20016@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8931
	signatures=668703
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1805220000 definitions=main-1806210212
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
X-List-Received-Date: Thu, 21 Jun 2018 19:47:03 -0000


> On Jun 21, 2018, at 10:58 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Fri, Jun 15, 2018 at 09:58:56AM -0600, Eric Snowberg wrote:
>>> On Jun 15, 2018, at 6:02 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>>> On Wed, May 30, 2018 at 04:55:22PM -0700, Eric Snowberg wrote:
>=20
> [...]
>=20
>>>> +static struct grub_scsi_test_unit_ready tur =3D
>>>> +{
>>>> +  .opcode    =3D grub_scsi_cmd_test_unit_ready,
>>>> +  .lun       =3D 0,
>>>> +  .reserved1 =3D 0,
>>>> +  .reserved2 =3D 0,
>>>> +  .reserved3 =3D 0,
>>>> +  .control   =3D 0,
>>>> +};
>>>> +
>>>> +static int disks_enumerated =3D 0;
>>>> +static struct disk_dev *disk_devs =3D NULL;
>>>> +static struct parent_dev *parent_devs =3D NULL;
>>>=20
>>> I would drop all these 0/NULL initializations.
>>> Compiler will do work for you. I asked about
>>> that in earlier comments.
>>=20
>> I thought I changed everything I could without getting the warning
>> Adrian found.  I=E2=80=99ll try to drop these.
>=20
> Thanks.
>=20
> [...]
>=20
>>>> +static char *
>>>> +replace_escaped_commas (char *src)
>>>> +{
>>>> +  char *iptr;
>>>> +
>>>> +  if (src =3D=3D NULL)
>>>> +    return NULL;
>>>> +  for (iptr =3D src; *iptr; )
>>>> +    {
>>>> +      if ((*iptr =3D=3D '\\') && (*(iptr + 1) =3D=3D ','))
>>>> +        {
>>>> +          *iptr++ =3D '_';
>>>> +          *iptr++ =3D '_';
>>>> +        }
>>>> +      iptr++;
>>>> +    }
>>>> +
>>>> +  return src;
>>>> +}
>>>> +
>>>> +static int
>>>> +count_commas (const char *src)
>>>> +{
>>>> +  int count =3D 0;
>>>> +
>>>> +  for ( ; *src; src++)
>>>> +    if (*src =3D=3D ',')
>>>> +      count++;
>>>> +
>>>> +  return count;
>>>> +}
>>>> +
>>>> +static void
>>>> +escape_commas (const char *src, char *dest)
>>>=20
>>> I am confused by this play with commas. Could explain somewhere
>>> where this commas are needed unescaped, escaped, replaced, etc.
>>> Could not we simplify this somehow?
>>=20
>> I=E2=80=99m open for recommendations.
>=20
> Great! However, I need more info which layer need what WRT ",=E2=80=9D,

AFAIK all layers above expect it:
https://www.gnu.org/software/grub/manual/grub/grub.html#Device-syntax

Everything above this driver expects it to be escaped.  Obviously when =
the driver talks to the actual hardware these devices can not have the =
escaped names.


> how often this conversions must be done, why you have chosen that
> solution, etc. Then I will try to optimize solution a bit.

Under normal circumstances it only takes place once per disk as they are =
enumerated.   All disks are cached within this driver so it should not =
happen often.  That is why I store both versions so I don=E2=80=99t have =
to go back and forth.  Look at the current driver ofdisk.  It has a =
function called compute_dev_path which does this conversion on every =
single open (grub_ofdisk_open).  That does not happen with this new =
driver.  IMHO this is a much more optimized solution than the current =
driver.


>=20
> [...]
>=20
>>>> +static grub_err_t
>>>> +add_disk (const char *path)
>>>> +{
>>>> +  grub_err_t ret =3D GRUB_ERR_NONE;
>>>> +  struct disk_dev *dev;
>>>> +  char *canon;
>>>> +
>>>> +  canon =3D canonicalise_disk (path);
>>>> +  dev =3D grub_named_list_find (GRUB_AS_NAMED_LIST (disk_devs), =
canon);
>>>> +
>>>> +  if ((canon !=3D NULL) && (dev =3D=3D NULL))
>>>> +    {
>>>> +      struct disk_dev *ob_device;
>>>> +
>>>> +      ob_device =3D add_canon_disk (canon);
>>>> +
>>>> +      if (ob_device =3D=3D NULL)
>>>> +        ret =3D grub_error (GRUB_ERR_OUT_OF_MEMORY, "failure to =
add disk");
>>>> +    }
>>>> +  else if (dev)
>>>> +    dev->valid =3D 1;
>>>=20
>>> What will happen if canon =3D=3D NULL?
>>=20
>> dev will always be equal to NULL in that case so nothing would happen
>> other than the error being printed.  But I supposed it would be =
better
>> to have a final =E2=80=9Celse" after the "else if" and set ret =3D =
grub_error
>> with GRUB_ERR_BAD_DEVICE.
>=20
> Please do if you can.

I=E2=80=99ll take care of this.

>=20
> [...]
>=20
>>>> +  grub_free (canon);
>>>> +  return (ret);
>>>> +}
>>>> +
>>>> +static grub_err_t
>>>> +grub_obdisk_read (grub_disk_t disk, grub_disk_addr_t sector,
>>>> +		  grub_size_t size, char *dest)
>>>> +{
>>>> +  grub_err_t ret =3D GRUB_ERR_NONE;
>>>> +  struct disk_dev *dev;
>>>> +  unsigned long long pos;
>>>> +  grub_ssize_t result =3D 0;
>>>> +
>>>> +  if (disk->data =3D=3D NULL)
>>>> +    return grub_error (GRUB_ERR_BAD_DEVICE, "invalid disk data");
>>>> +
>>>> +  dev =3D (struct disk_dev *)disk->data;
>>>> +  pos =3D sector << disk->log_sector_size;
>>>> +  grub_ieee1275_seek (dev->ihandle, pos, &result);
>>>> +
>>>> +  if (result < 0)
>>>> +    {
>>>> +      dev->opened =3D 0;
>>>> +      return grub_error (GRUB_ERR_READ_ERROR, "seek error, can't =
seek block %llu",
>>>> +                         (long long) sector);
>>>> +    }
>>>> +
>>>> +  grub_ieee1275_read (dev->ihandle, dest, size << =
disk->log_sector_size,
>>>> +                      &result);
>>>> +
>>>> +  if (result !=3D (grub_ssize_t) (size << disk->log_sector_size))
>>>> +    {
>>>> +      dev->opened =3D 0;
>>>> +      return grub_error (GRUB_ERR_READ_ERROR, N_("failure reading =
sector 0x%llx "
>>>> +                                                 "from `%s'"),
>>>> +                         (unsigned long long) sector,
>>>> +                         disk->name);
>>>> +    }
>>>> +  return ret;
>>>> +}
>>>> +
>>>> +static void
>>>> +grub_obdisk_close (grub_disk_t disk)
>>>=20
>>> s/grub_obdisk_close/grub_obdisk_clear/?
>>=20
>=20
>> It really is a close as far as the grub driver is concerned
>> (grub_disk_dev). If you insist I=E2=80=99ll change it, but naming it =
clear
>> doesn't make sense to me.
>=20
> If similar functions in other drivers do just memset() or so and they
> are named *close* then I am not going to insist. If it is not true =
then
> I will ask you to do that change.

=46rom what I can see _close seems like the standard name here.  Some =
drivers such as efidisk just do a grub_dprintf and nothing more within =
its close.



