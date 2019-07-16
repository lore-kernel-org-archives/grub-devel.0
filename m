Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hnQJR-0008Dc-PK
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2019 12:28:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51973)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <eric.snowberg@oracle.com>) id 1hnQJO-00086F-3n
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:28:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric.snowberg@oracle.com>) id 1hnQJM-0000Xo-Ve
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:28:17 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:37732)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
 id 1hnQJM-0000Mv-MH
 for grub-devel@gnu.org; Tue, 16 Jul 2019 12:28:16 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x6GGNntF018167;
 Tue, 16 Jul 2019 16:27:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=content-type :
 mime-version : subject : from : in-reply-to : date : cc :
 content-transfer-encoding : message-id : references : to;
 s=corp-2018-07-02; bh=1Y2WlSFc0yX4mi8lCumR2e1zdhH1xjrSQIQoi6YAJKg=;
 b=LPlnUggwDj2GIXXcFVl3OKnQRJJq552e1YJSzosnwQ6xdNe206k8wf7u2TLREPTh92+2
 T6xqX2AIGcJ3I+O+1zTsoiwDCldX1A5FcSeYETuJDMYD6mlQwSu7WnHxKdF2NPREg3ud
 IKaVEchNd9cSof6VOxhOxx00b2d6poLJs/mrc6wxdzlIKdJ+BkP48MHfrvN8LiRx616m
 qJ9i0prAHaoE/tDJS/gh3uN9JdWcrPPYXNCwPCFzXIlM0V+Ksp2ynYY3salLJma4U6Vc
 utBPoUSAZ41QrJ9aH07MSBK+an0I8cxcGARRu5EVMaokn/8ml3y2xpHH4DphCqgb1RPi 0w== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2tq6qtnq7x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Jul 2019 16:27:59 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x6GGICqp077614;
 Tue, 16 Jul 2019 16:27:58 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 2tq5bcgv52-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 16 Jul 2019 16:27:58 +0000
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x6GGRuNH023652;
 Tue, 16 Jul 2019 16:27:57 GMT
Received: from dhcp-10-65-146-197.vpn.oracle.com (/10.65.146.197)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Tue, 16 Jul 2019 16:27:56 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] sparc64: Fix BIOS Boot Partition support
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <6b75a193-b4a2-3efe-83be-2dfe80540fbb@physik.fu-berlin.de>
Date: Tue, 16 Jul 2019 10:27:54 -0600
Cc: James Clarke <jrtc27@jrtc27.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Content-Transfer-Encoding: quoted-printable
Message-Id: <3110C64F-B96D-4AF6-A107-64A3EA785218@oracle.com>
References: <20190714224025.22959-1-jrtc27@jrtc27.com>
 <6b75a193-b4a2-3efe-83be-2dfe80540fbb@physik.fu-berlin.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9320
 signatures=668688
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=3
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1810050000 definitions=main-1907160201
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9320
 signatures=668688
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=3 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
 definitions=main-1907160202
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Jul 2019 16:28:20 -0000


> On Jul 16, 2019, at 5:35 AM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> On 7/15/19 12:40 AM, James Clarke wrote:
>> Currently, gpt_offset is uninitialised when using a BIOS Boot =
Partition
>> but is used unconditionally inside save_blocklists. Instead, ensure =
it
>> is always initialised to 0 (note that there is already separate code =
to
>> do the equivalent adjustment after we call save_blocklists on this =
code
>> path).
>>=20
>> This patch has been tested on a T5-2 LDOM.
>>=20
>> Signed-off-by: James Clarke <jrtc27@jrtc27.com>
>> ---
>> util/setup.c | 4 +++-
>> 1 file changed, 3 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/util/setup.c b/util/setup.c
>> index 6f88f3cc4..3be88aae1 100644
>> --- a/util/setup.c
>> +++ b/util/setup.c
>> @@ -270,6 +270,9 @@ SETUP (const char *dir,
>> #ifdef GRUB_SETUP_BIOS
>>   bl.current_segment =3D
>>     GRUB_BOOT_I386_PC_KERNEL_SEG + (GRUB_DISK_SECTOR_SIZE >> 4);
>> +#endif
>> +#ifdef GRUB_SETUP_SPARC64
>> +  bl.gpt_offset =3D 0;
>> #endif
>>   bl.last_length =3D 0;
>>=20
>> @@ -730,7 +733,6 @@ unable_to_embed:
>> #ifdef GRUB_SETUP_SPARC64
>>   {
>>     grub_partition_t container =3D root_dev->disk->partition;
>> -    bl.gpt_offset =3D 0;
>>=20
>>     if (grub_strstr (container->partmap->name, "gpt"))
>>       bl.gpt_offset =3D grub_partition_get_start (container);
>>=20
>=20
> Works as expected and fixes the problem I reported earlier [1].
>=20
> Tested-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
>=20
> @Eric: Any comments?
>=20

Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>



