Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e0Zhk-000219-Rd
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2017 16:58:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57133)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e0Zhh-00020h-P5
	for grub-devel@gnu.org; Fri, 06 Oct 2017 16:58:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e0Zhd-0003LS-Qh
	for grub-devel@gnu.org; Fri, 06 Oct 2017 16:58:41 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:50344)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e0Zhd-0003Kr-H6
	for grub-devel@gnu.org; Fri, 06 Oct 2017 16:58:37 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v96KwXt3029287
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 6 Oct 2017 20:58:34 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v96KwWfp007842
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Oct 2017 20:58:33 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v96KwVV4032162;
	Fri, 6 Oct 2017 20:58:31 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-148-163.vpn.oracle.com
	(/10.154.148.163) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Oct 2017 13:58:31 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH v2] sparc64: Add blocklist GPT support for SPARC
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171006140421.GA2075@router-fw-old.local.net-space.pl>
Date: Fri, 6 Oct 2017 14:58:30 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <D294366A-E686-44C1-9BAB-C36E18EE6245@oracle.com>
References: <1494552324-191766-1-git-send-email-eric.snowberg@oracle.com>
	<20171006140421.GA2075@router-fw-old.local.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Fri, 06 Oct 2017 20:58:43 -0000


> On Oct 6, 2017, at 8:04 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Thu, May 11, 2017 at 06:25:24PM -0700, Eric Snowberg wrote:
>> Add block-list GPT support for SPARC.  The OBP "load" and "boot" =
methods
>> are partition aware and neither command can see the partition table. =
Also
>> neither command can address the entire physical disk. When the =
install
>> happens, grub generates the block-list entries based on the beginning =
of the
>> physical disk, not the beginning of the parition. This patch fixes =
the
>> block-list entries so they match what OBP expects during boot for a =
GPT
>> disk.
>>=20
>> T5 and above now supports GPT as well as VTOC.
>>=20
>> This patch has been tested on T5-2 and newer SPARC systems.
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> Changes in v2:
>>  Do all GPT offset calculations in setup
>> ---
>> util/setup.c |   26 +++++++++++++++++++++++---
>> 1 files changed, 23 insertions(+), 3 deletions(-)
>>=20
>> diff --git a/util/setup.c b/util/setup.c
>> index 8aa5a39..8036307 100644
>> --- a/util/setup.c
>> +++ b/util/setup.c
>> @@ -138,6 +138,9 @@ struct blocklists
>> #ifdef GRUB_SETUP_BIOS
>>   grub_uint16_t current_segment;
>> #endif
>> +#ifdef GRUB_SETUP_SPARC64
>> +  grub_uint64_t gpt_offset;
>> +#endif
>=20
> This does not seem to be used below=E2=80=A6

After looking into this further, I don=E2=80=99t see a problem...

>=20
>>   grub_uint16_t last_length;
>>   grub_disk_addr_t first_sector;
>> };
>> @@ -151,6 +154,10 @@ save_blocklists (grub_disk_addr_t sector, =
unsigned offset, unsigned length,
>>   struct grub_boot_blocklist *prev =3D bl->block + 1;
>>   grub_uint64_t seclen;
>>=20
>> +#ifdef GRUB_SETUP_SPARC64
>> +  sector -=3D bl->gpt_offset;

It is used here

>> +#endif
>> +
>>   grub_util_info ("saving <%"  GRUB_HOST_PRIuLONG_LONG ",%u,%u>",
>> 		  (unsigned long long) sector, offset, length);
>>=20
>> @@ -662,6 +669,16 @@ unable_to_embed:
>>=20
>>   bl.block =3D bl.first_block;
>>=20
>> +#ifdef GRUB_SETUP_SPARC64
>> +  {
>> +    grub_partition_t container =3D root_dev->disk->partition;
>> +    bl.gpt_offset =3D 0;

here

>> +
>> +    if (grub_strstr (container->partmap->name, "gpt"))
>> +      bl.gpt_offset =3D grub_partition_get_start (container);

here

>> +  }
>> +#endif
>> +
>>   grub_install_get_blocklist (root_dev, core_path, core_img, =
core_size,
>> 			      save_blocklists, &bl);
>>=20
>> @@ -721,15 +738,18 @@ unable_to_embed:
>>   {
>>     char *buf, *ptr =3D core_img;
>>     size_t len =3D core_size;
>> -    grub_uint64_t blk;
>> +    grub_uint64_t blk, offset =3D 0;
>>     grub_partition_t container =3D core_dev->disk->partition;
>>     grub_err_t err;
>>=20
>>     core_dev->disk->partition =3D 0;
>> +#ifdef GRUB_SETUP_SPARC64
>> +    offset =3D bl.gpt_offset;

and here.

>> +#endif
>>=20
>>     buf =3D xmalloc (core_size);
>>     blk =3D bl.first_sector;
>> -    err =3D grub_disk_read (core_dev->disk, blk, 0, =
GRUB_DISK_SECTOR_SIZE, buf);
>> +    err =3D grub_disk_read (core_dev->disk, blk + offset, 0, =
GRUB_DISK_SECTOR_SIZE, buf);
>>     if (err)
>>       grub_util_error (_("cannot read `%s': %s"), =
core_dev->disk->name,
>> 		       grub_errmsg);
>> @@ -748,7 +768,7 @@ unable_to_embed:
>> 	if (cur > len)
>> 	  cur =3D len;
>>=20
>> -	err =3D grub_disk_read (core_dev->disk, blk, 0, cur, buf);
>> +	err =3D grub_disk_read (core_dev->disk, blk + offset, 0, cur, =
buf);
>> 	if (err)
>> 	  grub_util_error (_("cannot read `%s': %s"), =
core_dev->disk->name,
>> 			   grub_errmsg);
>> --
>> 1.7.1
>>=20
>>=20
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel


