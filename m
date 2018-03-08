Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1etxgX-0001ir-Fm
	for mharc-grub-devel@gnu.org; Thu, 08 Mar 2018 10:42:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56677)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1etxgU-0001gr-Bx
	for grub-devel@gnu.org; Thu, 08 Mar 2018 10:42:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1etxgR-0005v7-7h
	for grub-devel@gnu.org; Thu, 08 Mar 2018 10:42:22 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:34428)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1etxgQ-0005tu-TH
	for grub-devel@gnu.org; Thu, 08 Mar 2018 10:42:19 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w28FfvGb069545 for <grub-devel@gnu.org>; Thu, 8 Mar 2018 15:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2017-10-26; bh=LplRBydrGJVU1Qc43CPy/jYQIga4Y8BUwBalfXbfAm4=;
	b=BcLnsiB5qDFv7tvSLrDFh5EWSUk51QfvVN9+JQMd55ZFVPM8mbgrRYzPolBYGtPdfoMi
	FIJN1ec9J6z3e5ne0Lck8C+Fbjqo5ZS1/ljZB/0dHJYyMqjIl1QDlfJzz/LNUOOxRjj2
	6ylOF7VhClGdQFI2sWo/sQJ6ggp+xrKYXiaMvRqC86EjKzgQ+W2IwjRJezmxJv4k5FAd
	y98ZmzyOYVW1dopwkmudMFz368nK3uFVzE0B5lodPN2A/PHOxGbiWpdlVVheWyE28iLQ
	5mPCZc6ZTpB0/gNQ583hCzFsjGlSMKztmn8eSfNSsifRysq5qS2YVZoZwVCBPqqfbyWN
	Rw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2gk7r80454-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 08 Mar 2018 15:42:17 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w28FgGKl029409
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 8 Mar 2018 15:42:16 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w28FgGDK021428
	for <grub-devel@gnu.org>; Thu, 8 Mar 2018 15:42:16 GMT
Received: from [10.39.197.166] (/10.39.197.166)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 08 Mar 2018 07:42:16 -0800
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] ieee1275: split up grub_machine_get_bootlocation
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20180308111925.GW20614@olila.local.net-space.pl>
Date: Thu, 8 Mar 2018 08:42:14 -0700
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <7D132172-B7DA-4072-961A-D46760AE1604@oracle.com>
References: <1520459290-145494-1-git-send-email-eric.snowberg@oracle.com>
	<20180308111925.GW20614@olila.local.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8826
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803080181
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
X-List-Received-Date: Thu, 08 Mar 2018 15:42:23 -0000


> On Mar 8, 2018, at 4:19 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Wed, Mar 07, 2018 at 01:48:10PM -0800, Eric Snowberg wrote:
>> Split up some of the functionality in grub_machine_get_bootlocation =
into
>> grub_ieee1275_get_boot_dev.  This will allow for code reuse in a =
follow on
>> patch.
>=20
> I would like to see follow up patches in such cases like that one.

Here is the follow up patch I=E2=80=99m preparing to send that will use =
it (look at the add_bootpath function):

=
https://github.com/esnowberg/grub2-sparc/commit/94e4e64c98bce8f43ced440928=
b3d1e83b36ed11.patch

This patch also uses the other additions I=E2=80=99ve sent recently.

>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>> ---
>> grub-core/kern/ieee1275/init.c   |   24 ++++--------------------
>> grub-core/kern/ieee1275/openfw.c |   27 +++++++++++++++++++++++++++
>> include/grub/ieee1275/ieee1275.h |    1 +
>> 3 files changed, 32 insertions(+), 20 deletions(-)
>>=20
>> diff --git a/grub-core/kern/ieee1275/init.c =
b/grub-core/kern/ieee1275/init.c
>> index 1259022..dff2184 100644
>> --- a/grub-core/kern/ieee1275/init.c
>> +++ b/grub-core/kern/ieee1275/init.c
>> @@ -93,29 +93,13 @@ void (*grub_ieee1275_net_config) (const char =
*dev, char **device, char **path,
>> void
>> grub_machine_get_bootlocation (char **device, char **path)
>> {
>> -  char *bootpath;
>> -  grub_ssize_t bootpath_size;
>> +  char *bootpath =3D NULL;
>=20
> I do not think that you need initialize this if=E2=80=A6

I thought the compiler complained about that, but I=E2=80=99ll try to =
remove it.

>=20
>>   char *filename;
>>   char *type;
>>=20
>> -  if (grub_ieee1275_get_property_length (grub_ieee1275_chosen, =
"bootpath",
>> -					 &bootpath_size)
>> -      || bootpath_size <=3D 0)
>> -    {
>> -      /* Should never happen.  */
>> -      grub_printf ("/chosen/bootpath property missing!\n");
>> -      return;
>> -    }
>> -
>> -  bootpath =3D (char *) grub_malloc ((grub_size_t) bootpath_size + =
64);
>> -  if (! bootpath)
>> -    {
>> -      grub_print_error ();
>> -      return;
>> -    }
>> -  grub_ieee1275_get_property (grub_ieee1275_chosen, "bootpath", =
bootpath,
>> -                              (grub_size_t) bootpath_size + 1, 0);
>> -  bootpath[bootpath_size] =3D '\0';
>> +  grub_ieee1275_get_boot_dev (&bootpath);
>> +  if (bootpath =3D=3D NULL)
>=20
>     if (! bootpath)

I=E2=80=99ll make this change.

>=20
>> +    return;
>>=20
>>   /* Transform an OF device path to a GRUB path.  */
>>=20
>> diff --git a/grub-core/kern/ieee1275/openfw.c =
b/grub-core/kern/ieee1275/openfw.c
>> index ddb7783..81c03cf 100644
>> --- a/grub-core/kern/ieee1275/openfw.c
>> +++ b/grub-core/kern/ieee1275/openfw.c
>> @@ -561,3 +561,30 @@ grub_ieee1275_canonicalise_devname (const char =
*path)
>>   return NULL;
>> }
>>=20
>> +void
>> +grub_ieee1275_get_boot_dev (char **boot_dev)
>=20
> ...you return char * here=E2=80=A6

The returned value is in the boot_dev.  Just to clarify, you want me to =
change the function prototype to return char * too?




