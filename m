Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e1ZGV-0006P9-1i
	for mharc-grub-devel@gnu.org; Mon, 09 Oct 2017 10:42:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60307)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e1ZGS-0006P0-UO
	for grub-devel@gnu.org; Mon, 09 Oct 2017 10:42:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e1ZGQ-0000WU-A8
	for grub-devel@gnu.org; Mon, 09 Oct 2017 10:42:40 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:44551)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e1ZGQ-00006p-0F
	for grub-devel@gnu.org; Mon, 09 Oct 2017 10:42:38 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v99Eg7H7017025
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 9 Oct 2017 14:42:08 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v99Eg7H7021711
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 9 Oct 2017 14:42:07 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v99Eg51c015453;
	Mon, 9 Oct 2017 14:42:06 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-140-81.vpn.oracle.com
	(/10.154.140.81) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 09 Oct 2017 07:42:05 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH v2] sparc64: Add blocklist GPT support for SPARC
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171009115742.GA1111@router-fw-old.local.net-space.pl>
Date: Mon, 9 Oct 2017 08:42:04 -0600
Cc: Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <EDBF8C77-00EF-4F3D-B142-A6E976B7DB53@oracle.com>
References: <1494552324-191766-1-git-send-email-eric.snowberg@oracle.com>
	<20171006140421.GA2075@router-fw-old.local.net-space.pl>
	<D294366A-E686-44C1-9BAB-C36E18EE6245@oracle.com>
	<20171009115742.GA1111@router-fw-old.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Mon, 09 Oct 2017 14:42:42 -0000


> On Oct 9, 2017, at 5:57 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
>=20
> On Fri, Oct 06, 2017 at 02:58:30PM -0600, Eric Snowberg wrote:
>>> On Oct 6, 2017, at 8:04 AM, Daniel Kiper <dkiper@net-space.pl> =
wrote:
>>> On Thu, May 11, 2017 at 06:25:24PM -0700, Eric Snowberg wrote:
>>>> Add block-list GPT support for SPARC.  The OBP "load" and "boot" =
methods
>>>> are partition aware and neither command can see the partition =
table. Also
>>>> neither command can address the entire physical disk. When the =
install
>>>> happens, grub generates the block-list entries based on the =
beginning of the
>>>> physical disk, not the beginning of the parition. This patch fixes =
the
>>>> block-list entries so they match what OBP expects during boot for a =
GPT
>>>> disk.
>>>>=20
>>>> T5 and above now supports GPT as well as VTOC.
>>>>=20
>>>> This patch has been tested on T5-2 and newer SPARC systems.
>>>>=20
>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>>> ---
>>>> Changes in v2:
>>>> Do all GPT offset calculations in setup
>>>> ---
>>>> util/setup.c |   26 +++++++++++++++++++++++---
>>>> 1 files changed, 23 insertions(+), 3 deletions(-)
>>>>=20
>>>> diff --git a/util/setup.c b/util/setup.c
>>>> index 8aa5a39..8036307 100644
>>>> --- a/util/setup.c
>>>> +++ b/util/setup.c
>>>> @@ -138,6 +138,9 @@ struct blocklists
>>>> #ifdef GRUB_SETUP_BIOS
>>>>  grub_uint16_t current_segment;
>>>> #endif
>>>> +#ifdef GRUB_SETUP_SPARC64
>>>> +  grub_uint64_t gpt_offset;
>>>> +#endif
>>>=20
>>> This does not seem to be used below???
>>=20
>> After looking into this further, I don???t see a problem...
>=20
> Sorry, it is a problem. It declares the gpt_offset variable here=E2=80=A6=


No, it is not declaring a variable here.  It is adding a member to a =
structure, the same way x86 does with current_segment.


>=20
>>>>  grub_uint16_t last_length;
>>>>  grub_disk_addr_t first_sector;
>>>> };
>>>> @@ -151,6 +154,10 @@ save_blocklists (grub_disk_addr_t sector, =
unsigned offset, unsigned length,
>>>>  struct grub_boot_blocklist *prev =3D bl->block + 1;
>>>>  grub_uint64_t seclen;
>>>>=20
>>>> +#ifdef GRUB_SETUP_SPARC64
>>>> +  sector -=3D bl->gpt_offset;
>>=20
>> It is used here
>=20
> ...and you reference here and below struct member using the same name.
> So, it is different thing. Hence, we do not need declaration above.
>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


