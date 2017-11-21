Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eHGyM-0005ed-E0
	for mharc-grub-devel@gnu.org; Tue, 21 Nov 2017 17:24:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45479)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eHGyJ-0005d7-Q4
	for grub-devel@gnu.org; Tue, 21 Nov 2017 17:24:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eHGyE-000875-LN
	for grub-devel@gnu.org; Tue, 21 Nov 2017 17:24:51 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:37895)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1eHGyE-00084n-Dc
	for grub-devel@gnu.org; Tue, 21 Nov 2017 17:24:46 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vALMOh70005635
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 21 Nov 2017 22:24:43 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vALMOgkX019612
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Tue, 21 Nov 2017 22:24:42 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vALMOeOA010599
	for <grub-devel@gnu.org>; Tue, 21 Nov 2017 22:24:42 GMT
Received: from [10.39.247.51] (/10.39.247.51)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 21 Nov 2017 14:24:40 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH v2] ls: prevent double open
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171121132012.GI12877@olila.local.net-space.pl>
Date: Tue, 21 Nov 2017 15:24:38 -0700
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0B217BB5-37E9-4C16-BDA0-4CEDD3D90E53@oracle.com>
References: <1510590448-182206-1-git-send-email-eric.snowberg@oracle.com>
	<20171121132012.GI12877@olila.local.net-space.pl>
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
X-List-Received-Date: Tue, 21 Nov 2017 22:24:53 -0000


> On Nov 21, 2017, at 6:20 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Mon, Nov 13, 2017 at 08:27:28AM -0800, Eric Snowberg wrote:
>> Prevent a double open.  This can cause problems with some ieee1275
>> devices, causing the system to hang.  The double open can occur
>> as follows:
>>=20
>> grub_ls_list_files (char *dirname, int longlist, int all, int human)
>>       dev =3D grub_device_open (device_name);
>>       dev remains open while:
>>       grub_normal_print_device_info (device_name);
>>                dev =3D grub_device_open (name);
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> changes from v1:
>> - Added comment
>> ---
>> grub-core/commands/ls.c |    4 ++++
>> 1 files changed, 4 insertions(+), 0 deletions(-)
>>=20
>> diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
>> index 0eaf836..fcbb3da 100644
>> --- a/grub-core/commands/ls.c
>> +++ b/grub-core/commands/ls.c
>> @@ -201,6 +201,10 @@ grub_ls_list_files (char *dirname, int longlist, =
int all, int human)
>>       if (grub_errno =3D=3D GRUB_ERR_UNKNOWN_FS)
>> 	grub_errno =3D GRUB_ERR_NONE;
>>=20
>> +      /* Close device to prevent a double open in
>> +         grub_normal_print_device_info. */
>> +      grub_device_close (dev);
>> +      dev =3D NULL;
>=20
> Are you OK if I put above between "#ifdef GRUB_MACHINE_IEEE1275" and =
"#endif=E2=80=9D?

I suppose you could add that. Is this patch causing problems on a =
different platform?



