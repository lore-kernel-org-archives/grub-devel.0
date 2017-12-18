Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eR306-0003HC-J9
	for mharc-grub-devel@gnu.org; Mon, 18 Dec 2017 16:31:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38691)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eR304-0003Fj-4T
	for grub-devel@gnu.org; Mon, 18 Dec 2017 16:31:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eR301-0001qn-4O
	for grub-devel@gnu.org; Mon, 18 Dec 2017 16:31:04 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:41551)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1eR300-0001oQ-R4
	for grub-devel@gnu.org; Mon, 18 Dec 2017 16:31:01 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.21/8.16.0.21) with SMTP id
	vBILR0mf053647
	for <grub-devel@gnu.org>; Mon, 18 Dec 2017 21:30:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=H6E1PJ7jO+3EMMdPf1WqBdh4l0b5iDeE1Aq+03/loec=;
	b=gNDACGY/v41yuTUAHnGDhW3JkITrFKfI0ktWIgS+82vpb87Jlm10Zpf/W4D6Dv4hDzpd
	x+YoRU7qJkq9K1wJ8EEr0HySQ8ORXsdHkm0PyuPlYBJbTufWUqF5QJr+bTo59o5JW4h3
	R78yoPLgxXNU4wNYhPAkdb9G9T0/hE0JXXCquM58/udjX2u6cuYAvbBYvYT4N9PB7FxY
	WGws4Ryc1xKD0y8L9GFG0ZMxK7bWSQ0TEu+9+jr4voXINznpM+xht/0cV3uKTVqAHrxL
	scJykNnMfCezCiCuMbgcZerLT8M9TNLYr/BF1VeQmRSH/YQFywtkJcBhfdMIIfV5WLYt
	bg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2exn4vg9ne-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 18 Dec 2017 21:30:54 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vBILUsxY012387
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL) for <grub-devel@gnu.org>; Mon, 18 Dec 2017 21:30:54 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vBILUr1e008553
	for <grub-devel@gnu.org>; Mon, 18 Dec 2017 21:30:53 GMT
Received: from [10.39.255.77] (/10.39.255.77)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 18 Dec 2017 13:30:53 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171218152225.GY4531@olila.local.net-space.pl>
Date: Mon, 18 Dec 2017 14:30:51 -0700
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <66985316-E572-4572-AB22-5DB1617D7B3E@oracle.com>
References: <1512604410-69771-1-git-send-email-eric.snowberg@oracle.com>
	<20171218152225.GY4531@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8749
	signatures=668649
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1712180285
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Mon, 18 Dec 2017 21:31:05 -0000


> On Dec 18, 2017, at 8:22 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Wed, Dec 06, 2017 at 03:53:30PM -0800, Eric Snowberg wrote:
>> Fix the Open Firmware (OF) path property for sun4v SPARC systems.
>> These platforms do not have a /sas/ within their path.  Over time
>> different OF addressing schemes have been supported. There
>> is no generic addressing scheme that works across every HBA.
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> grub-core/osdep/linux/ofpath.c | 147 =
++++++++++++++++++++++++++++++++++++++++-
>> 1 file changed, 144 insertions(+), 3 deletions(-)
>>=20
>> diff --git a/grub-core/osdep/linux/ofpath.c =
b/grub-core/osdep/linux/ofpath.c
>> index 3a8bc95a9..525a42ae6 100644
>> --- a/grub-core/osdep/linux/ofpath.c
>> +++ b/grub-core/osdep/linux/ofpath.c
>> @@ -38,6 +38,44 @@
>> #include <errno.h>
>> #include <ctype.h>
>>=20
>> +#ifdef __sparc__
>=20
> This is not good. It will not work if you cross compile.

What error do you see on a cross compile?  I see __sparc__ used =
throughout the code.

>=20
>> +typedef enum
>> +  {
>> +    GRUB_OFPATH_SPARC_WWN_ADDR =3D 1,
>> +    GRUB_OFPATH_SPARC_TGT_LUN,
>> +  } ofpath_sparc_addressing;
>> +
>> +struct ofpath_sparc_hba
>> +{
>> +  grub_uint32_t device_id;
>> +  ofpath_sparc_addressing addressing;
>> +};
>> +
>> +static struct ofpath_sparc_hba sparc_lsi_hba[] =3D {
>> +  /* Rhea, Jasper 320, LSI53C1020/1030.  */
>=20
> Extra space after ".=E2=80=9D.

I=E2=80=99ll take care of all the extra space changes in V2.

>=20
>> +  {0x30, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* SAS-1068E.  */
>=20
> Ditto and below...
>=20
>> +  {0x50, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* SAS-1064E.  */
>> +  {0x56, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* Pandora SAS-1068E.  */
>> +  {0x58, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* Aspen, Invader, LSI SAS-3108.  */
>> +  {0x5d, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* Niwot, SAS 2108.  */
>> +  {0x79, GRUB_OFPATH_SPARC_TGT_LUN},
>> +  /* Erie, Falcon, LSI SAS 2008.  */
>> +  {0x72, GRUB_OFPATH_SPARC_WWN_ADDR},
>> +  /* LSI WarpDrive 6203.  */
>> +  {0x7e, GRUB_OFPATH_SPARC_WWN_ADDR},
>> +  /* LSI SAS 2308.  */
>> +  {0x87, GRUB_OFPATH_SPARC_WWN_ADDR},
>> +  /* LSI SAS 3008.  */
>> +  {0x97, GRUB_OFPATH_SPARC_WWN_ADDR},
>> +  {0, 0}
>> +};
>> +#endif
>> +
>> #ifdef OFPATH_STANDALONE
>> #define xmalloc malloc
>> void
>> @@ -337,6 +375,66 @@ vendor_is_ATA(const char *path)
>>   return (memcmp(bufcont, "ATA", 3) =3D=3D 0);
>> }
>>=20
>> +#ifdef __sparc__
>=20
> Ditto.
>=20
>> +static void
>> +check_hba_identifiers (const char *sysfs_path, int *vendor, int =
*device_id)
>> +{
>> +  char *ed =3D strstr (sysfs_path, "host");
>> +  size_t path_size;
>> +  char *p =3D NULL, *path =3D NULL;
>=20
> I think that you do not need to initialize *p here.

I=E2=80=99ll remove the initialization.=20

>=20
>> +  char buf[8];
>> +  int fd;
>> +
>> +  if (!ed)
>> +    return;
>> +
>> +  p =3D xstrdup (sysfs_path);
>=20
> Why do you need to duplicate sysfs_path?
> I do not think it is needed. Just p =3D sysfs_path?

This is duplicated since the result of p is modified ...

>=20
>> +  ed =3D strstr (p, "host");
>> +
>> +  if (!ed)
>> +    goto out;
>> +
>> +  *ed =3D '\0=E2=80=99;

right here.  If I didn=E2=80=99t duplicate the string, it would corrupt =
the sysfs_path. Also, sysfs_path is defined as const char *.

>> +
>> +  path_size =3D (strlen (p) + sizeof ("vendor"));
>> +  path =3D xmalloc (path_size);
>> +
>> +  if (!path)
>> +    goto out;
>> +
>> +  snprintf (path, path_size, "%svendor", p);
>> +  fd =3D open (path, O_RDONLY);
>> +
>> +  if (fd < 0)
>> +    goto out;
>> +
>> +  memset (buf, 0, sizeof (buf));
>> +
>> +  if (read (fd, buf, sizeof (buf) - 1) < 0)
>> +    goto out;
>> +
>> +  close (fd);
>> +  sscanf (buf, "%x", vendor);
>=20
> Please add empty line here.
>=20
>> +  snprintf (path, path_size, "%sdevice", p);
>=20
> I have a feeling that p should be changed somehow here
> or to be precise a bit earlier... Should not it?

It is being changed above?  *ed is a pointer within it.

>=20
>> +  fd =3D open (path, O_RDONLY);
>> +
>> +  if (fd < 0)
>> +    goto out;
>> +
>> +  memset (buf, 0, sizeof (buf));
>> +
>> +  if (read (fd, buf, sizeof (buf) - 1) < 0)
>> +    goto out;
>> +
>> +  close (fd);
>> +  sscanf (buf, "%x", device_id);
>> +
>> +out:
>=20
> err:? And please add one extra space before the label.
>=20
>> +  free (path);
>> +  free (p);
>> +}
>> +#endif
>> +
>> static void
>> check_sas (const char *sysfs_path, int *tgt, unsigned long int =
*sas_address)
>> {
>> @@ -398,7 +496,7 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
>> {
>>   const char *p, *digit_string, *disk_name;
>>   int host, bus, tgt, lun;
>> -  unsigned long int sas_address;
>> +  unsigned long int sas_address =3D 0;
>>   char *sysfs_path, disk[MAX_DISK_CAT - sizeof ("/fp@0,0")];
>>   char *of_path;
>>=20
>> @@ -415,9 +513,11 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
>>     }
>>=20
>>   of_path =3D find_obppath(sysfs_path);
>> -  free (sysfs_path);
>>   if (!of_path)
>> -    return NULL;
>=20
> goto err:
>=20
>> +    {
>> +      free (sysfs_path);
>> +      return NULL;
>> +    }
>=20
> Drop this change.
>=20
>>=20
>>   if (strstr (of_path, "qlc"))
>>     strcat (of_path, "/fp@0,0");
>> @@ -446,6 +546,45 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
>>     }
>>   else
>>     {
>> +#ifdef __sparc__
>=20
> Ditto.
>=20
>> +      ofpath_sparc_addressing addressing =3D =
GRUB_OFPATH_SPARC_TGT_LUN;
>> +      int vendor =3D 0, device_id =3D 0;
>> +      char *optr =3D disk;
>> +
>> +      check_hba_identifiers (sysfs_path, &vendor, &device_id);
>> +
>> +      /* LSI Logic Vendor ID */
>> +      if (vendor =3D=3D 0x1000)
>=20
> Could you define a constant?
>=20
>> +        {
>> +          struct ofpath_sparc_hba *lsi_hba;
>> +
>> +          /* Over time different OF addressing schemes have been =
supported.
>> +             There is no generic addressing scheme that works across
>> +             every HBA. */
>> +          for (lsi_hba =3D sparc_lsi_hba; lsi_hba->device_id; =
lsi_hba++)
>> +            if (lsi_hba->device_id =3D=3D device_id)
>> +              {
>> +                addressing =3D lsi_hba->addressing;
>> +                break;
>> +              }
>> +        }
>> +
>> +      if (addressing =3D=3D GRUB_OFPATH_SPARC_WWN_ADDR)
>> +        optr +=3D snprintf (disk, sizeof (disk), "/%s@w%lx,%x", =
disk_name,
>> +                          sas_address, lun);
>> +      else
>> +        optr +=3D snprintf (disk, sizeof (disk), "/%s@%x,%x", =
disk_name, tgt,
>> +                          lun);
>> +
>> +      if (*digit_string !=3D '\0')
>> +        {
>> +          int part;
>> +
>> +          sscanf (digit_string, "%d", &part);
>> +          snprintf (optr, sizeof (disk) - (optr - disk - 1), ":%c", =
'a'
>> +                    + (part - 1));
>> +        }
>> +#else
>>       if (lun =3D=3D 0)
>>         {
>>           int sas_id =3D 0;
>> @@ -493,7 +632,9 @@ of_path_of_scsi(const char *sys_devname =
__attribute__((unused)), const char *dev
>>             }
>> 	  free (lunstr);
>>         }
>> +#endif
>>     }
>> +  free (sysfs_path);
>=20
> Drop this change.
>=20
>>   strcat(of_path, disk);
>=20
> err:
>  free (sysfs_path);

I=E2=80=99ll make these goto changes.

>=20
>>   return of_path;
>> }
>=20
> In general I am not happy with sscanf() usage as a string to number
> converter. Especially without any error checking. However, as I can
> see, it is common here. So, I will accept fixed patch with sscanf()
> eventually but I would be happy if you replace it everywhere with
> something more robust in separate patch.
>=20

I could look at doing that in the future. I always try to follow the =
coding style within the file.



