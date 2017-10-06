Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e0Taa-0002YD-Ct
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2017 10:26:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54680)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e0TaX-0002Wi-BL
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:26:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e0TaT-0002tY-CW
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:26:53 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:25892)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e0TaT-0002oG-3J
	for grub-devel@gnu.org; Fri, 06 Oct 2017 10:26:49 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v96EQgWT030588
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 6 Oct 2017 14:26:42 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v96EQfnd009816
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Oct 2017 14:26:41 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v96EQfkd028802;
	Fri, 6 Oct 2017 14:26:41 GMT
Received: from dhcp-amer-vpn-adc-anyconnect-10-154-145-151.vpn.oracle.com
	(/10.154.145.151) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Oct 2017 07:26:41 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH v2] sparc64: Add blocklist GPT support for SPARC
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171006140421.GA2075@router-fw-old.local.net-space.pl>
Date: Fri, 6 Oct 2017 08:26:40 -0600
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	Daniel Kiper <dkiper@net-space.pl>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A4258DAC-7AAD-4E5E-936F-248899334E39@oracle.com>
References: <1494552324-191766-1-git-send-email-eric.snowberg@oracle.com>
	<20171006140421.GA2075@router-fw-old.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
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
X-List-Received-Date: Fri, 06 Oct 2017 14:26:54 -0000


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
>=20

I think that is left over from V1, I=E2=80=99ll remove it and send out a =
new patch.



