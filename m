Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8XTa-0005Mn-OL
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 17:49:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:44359)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8XTV-0004ov-7U
	for grub-devel@gnu.org; Mon, 25 Mar 2019 17:49:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8XLO-0000Uw-7q
	for grub-devel@gnu.org; Mon, 25 Mar 2019 17:41:23 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:44254)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h8XLN-0000U8-UH
	for grub-devel@gnu.org; Mon, 25 Mar 2019 17:41:22 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2PLSiw7045557; Mon, 25 Mar 2019 21:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=eFE+dU4tmSNB3I2NSH8K7R4gvX2UKY72E67D8EtqgoA=;
	b=szooOB8QQx2JOh6mbSdwq7b47SxUhylNyVAuZNMVBXURF9q8K2BFVj44pNL7u+hTuH9i
	aODKLmiN4OHFEGHV04xUcPqJaDo9Tt26ajNu0psllPjyM+s+J6wuy95v3w9TYIWtoBl5
	Q7iUTMUvPnq+qawqKZ8MiOON8VIRX1ZoZYLxnfRxENi4JGs4juGm5AW61Qi8YkcIi2ih
	RUe4H2y+nWgsErny5xb+vTxXQmMuwQm9nA1dMWZIoVlz10xKiNqlGTS06Isg9udL+C0e
	yPA/roieohT+lkSq0VS5YHp1njPOjfePVCAblyoJsXRQAWHQVgueFVGOIA5m2Ie5ZwPg
	Ow== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2re6g0prjq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 25 Mar 2019 21:41:19 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2PLfCvu012177
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 25 Mar 2019 21:41:13 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2PLfCus029283;
	Mon, 25 Mar 2019 21:41:12 GMT
Received: from dhcp-10-65-147-241.vpn.oracle.com (/10.65.147.241)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 25 Mar 2019 14:41:12 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] ieee1275: Include a.out header in assembly of sparc64
	boot loader
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <4fc64ce3-a24f-56ff-56da-6d73495dfd8c@physik.fu-berlin.de>
Date: Mon, 25 Mar 2019 15:41:12 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A1E179A9-CA84-4CE8-9DE7-16DD68B134C0@oracle.com>
References: <20190322063553.10295-1-glaubitz@physik.fu-berlin.de>
	<20190325114519.eh2rlizprw5hfbos@tomti.i.net-space.pl>
	<D8718D52-AB8F-4B00-BE73-0ECB582AE3BD@oracle.com>
	<f673a552-f9ce-e144-38a4-9bd5f368fc9d@physik.fu-berlin.de>
	<30CF0162-AC22-4FFE-9908-B8E835A43203@oracle.com>
	<4fc64ce3-a24f-56ff-56da-6d73495dfd8c@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9206
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=3 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=733
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903250153
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Mon, 25 Mar 2019 21:49:46 -0000


> On Mar 25, 2019, at 3:11 PM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> On 3/25/19 9:41 PM, Eric Snowberg wrote:
>>> Is this on Solaris? I want to try reproducing it, so I can figure =
what happened.
>>>=20
>>=20
>> I=E2=80=99m using Oracle Linux for SPARC (6.9).
>=20
> Ok, so it can only be a matter of the older binutils version =
implicitly
> assuming the output format to be a.out.
>=20
> Could you try the modified patch? I'm explicitly passing "-O binary"
> now for the sparc64_ieee1275_objcopyflags.
>=20

Yes, that fixes the problem.


