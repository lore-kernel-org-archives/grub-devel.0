Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dHt17-00067E-V1
	for mharc-grub-devel@gnu.org; Mon, 05 Jun 2017 10:30:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43090)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dHt15-00065b-Fm
	for grub-devel@gnu.org; Mon, 05 Jun 2017 10:30:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1dHt11-00081k-Ia
	for grub-devel@gnu.org; Mon, 05 Jun 2017 10:29:59 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:27586)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1dHt11-00080I-8t
	for grub-devel@gnu.org; Mon, 05 Jun 2017 10:29:55 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v55ETpqg019565
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 5 Jun 2017 14:29:51 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v55EToCh012557
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 5 Jun 2017 14:29:51 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v55EToSO014934;
	Mon, 5 Jun 2017 14:29:50 GMT
Received: from dhcp-adc-twvpn-3-vpnpool-10-154-117-151.vpn.oracle.com
	(/10.154.117.151) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 05 Jun 2017 07:29:49 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] parser: Remove escape from the state transitions
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20170602104121.GI19333@olila.local.net-space.pl>
Date: Mon, 5 Jun 2017 08:29:47 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	alexander.burmashev@oracle.com, arvidjaar@gmail.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <EEF3A6F7-DB71-4EE2-828F-D451260C77C6@oracle.com>
References: <1496182072-146693-1-git-send-email-eric.snowberg@oracle.com>
	<20170602104121.GI19333@olila.local.net-space.pl>
To: Daniel Kiper <daniel.kiper@oracle.com>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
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
X-List-Received-Date: Mon, 05 Jun 2017 14:30:00 -0000


> On Jun 2, 2017, at 4:41 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Tue, May 30, 2017 at 04:07:52PM -0600, Eric Snowberg wrote:
>> Remove GRUB_PARSER_STATE_ESC with state GRUB_PARSER_STATE_TEXT from
>> the list of not allowed characters.
>>=20
>> This fixes a problem where a properly escaped comma is in the disk =
path.
>>=20
>> For example: /pci@306/pci@1/LSI,mrsas@0/disk@0:a
>>=20
>> During grub install, the search.fs_uuid is correctly stored in the
>> core.img.
>>=20
>> As seen here:
>>=20
>> 001e380: 7365 6172 6368 2e66 735f 7575 6964 2039  search.fs_uuid 9
>> 001e390: 6462 6137 6333 362d 6431 6432 2d34 6163  dba7c36-d1d2-4ac
>> 001e3a0: 642d 6135 3037 2d30 3634 6132 3462 3538  d-a507-064a24b58
>> 001e3b0: 3666 3420 726f 6f74 2069 6565 6531 3237  6f4 root ieee127
>> 001e3c0: 352f 2f70 6369 4033 3036 2f70 6369 4031  5//pci@306/pci@1
>> 001e3d0: 2f4c 5349 5c2c 6d72 7361 7340 302f 6469  /LSI\,mrsas@0/di
>> 001e3e0: 736b 4030 3a61 200a 7365 7420 7072 6566  sk@0:a .set pref
>> 001e3f0: 6978 3d28 2472 6f6f 7429 272f 6772 7562  ix=3D($root)'/grub
>> 001e400: 3227 0a00 0000 0000 0000 0003 0000 0010  2'..............
>> 001e410: 2f67 7275 6232 0000                      /grub2..
>>=20
>> Before this change the following args would be sent to
>> grub_cmd_do_search:
>>=20
>> key: 9dba7c36-d1d2-4acd-a507-064a24b586f4
>> var: root
>> hint: ieee1275//pci@306/pci@1/LSI,mrsas@0/disk@0:a
>>=20
>> The hint above is not correct.  It should be:
>>=20
>> hint: ieee1275//pci@306/pci@1/LSI\,mrsas@0/disk@0:a
>>=20
>> Later on, when it tries to use this disk, it incorrectly truncates
>> the device name since the comma isn=E2=80=99t escaped and tries to do =
the
>> grub_disk_open with ieee1275//pci@306/pci@1/LSI.
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> grub-core/kern/parser.c |    1 -
>> 1 files changed, 0 insertions(+), 1 deletions(-)
>>=20
>> diff --git a/grub-core/kern/parser.c b/grub-core/kern/parser.c
>> index 78175aa..be88baa 100644
>> --- a/grub-core/kern/parser.c
>> +++ b/grub-core/kern/parser.c
>> @@ -30,7 +30,6 @@ static struct grub_parser_state_transition =
state_transitions[] =3D {
>>   {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_QUOTE, '\'', 0},
>>   {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_DQUOTE, '\"', 0},
>>   {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_VAR, '$', 0},
>> -  {GRUB_PARSER_STATE_TEXT, GRUB_PARSER_STATE_ESC, '\\', 0},
>=20
> I have a feeling that this way you break parser for everybody.

Can you explain what would break on other platforms with this change?

> Could you explain why it is valid for all?

Any platform containing a device with a comma in it would have the =
problem I identified above.=

