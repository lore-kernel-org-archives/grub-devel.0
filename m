Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4rF6-0006QN-FF
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2017 12:30:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4rF1-0006NF-T1
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:30:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1e4rEy-00062h-Gx
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:30:47 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:16845)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1e4rEy-000626-7Q
	for grub-devel@gnu.org; Wed, 18 Oct 2017 12:30:44 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v9IGUe6F027642
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 18 Oct 2017 16:30:40 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v9IGUeCt021079
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 18 Oct 2017 16:30:40 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v9IGUekO032264;
	Wed, 18 Oct 2017 16:30:40 GMT
Received: from dhcp-adc-twvpn-3-vpnpool-10-154-116-84.vpn.oracle.com
	(/10.154.116.84) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 18 Oct 2017 09:30:39 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 9.3 \(3124\))
Subject: Re: [PATCH] ls: prevent double open
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20171017132224.GU7593@olila.local.net-space.pl>
Date: Wed, 18 Oct 2017 10:30:37 -0600
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <D7488F39-7B24-4D25-A8EE-D6B381FA9E2B@oracle.com>
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<20171017132224.GU7593@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3124)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Wed, 18 Oct 2017 16:30:51 -0000


> On Oct 17, 2017, at 7:22 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Mon, Oct 16, 2017 at 01:11:12PM -0700, Eric Snowberg wrote:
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
>=20
> In general LGTM. One nitpick...
>=20
>> ---
>> grub-core/commands/ls.c |    2 ++
>> 1 files changed, 2 insertions(+), 0 deletions(-)
>>=20
>> diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
>> index 0eaf836..a7318ab 100644
>> --- a/grub-core/commands/ls.c
>> +++ b/grub-core/commands/ls.c
>> @@ -201,6 +201,8 @@ grub_ls_list_files (char *dirname, int longlist, =
int all, int human)
>>       if (grub_errno =3D=3D GRUB_ERR_UNKNOWN_FS)
>> 	grub_errno =3D GRUB_ERR_NONE;
>>=20
>> +      grub_device_close (dev);
>> +      dev =3D NULL;
>=20
> I would put a comment before why it is needed.
>=20

Ok, I=E2=80=99ll add a comment and submit a V2.


