Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXpwe-0000jK-DV
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 12:36:24 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34766)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hXpwc-0000hp-KI
	for grub-devel@gnu.org; Mon, 03 Jun 2019 12:36:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hXpwa-00070w-L1
	for grub-devel@gnu.org; Mon, 03 Jun 2019 12:36:21 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:56950)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hXpwZ-0006ru-G7
	for grub-devel@gnu.org; Mon, 03 Jun 2019 12:36:19 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x53GXp3E076418; Mon, 3 Jun 2019 16:36:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : content-type :
	content-transfer-encoding : mime-version : subject : date : references
	: to : in-reply-to : message-id; s=corp-2018-07-02;
	bh=jLTFcqDHK5c9JtTT8hGKRu/Ri9F2rec02Zf+s9r5caw=;
	b=hPXPWTY87FoixiiFIsGDRbUMfFL68KwxKoy3Gja0qaZxsiw6M7KRBvtnEecz1+By1mAJ
	tIfOsoFYxfaxvent+xOvLgyjYgumlK4cUDUbX3qZXSP0QBH/f4xFbhFRkl6ONYzP/VYE
	MBf4KJsy4zMBqXDG4zY5mWoib9/prBAleXIxYNEqvg8W0VG0e0SagjOTwug6kgFYeDex
	IZ93tq+pa7wga588x/+It19HAS2toNlA+NgaeZLdP/jMYRWzV4ejRfvkfvCm8rgXm+Kb
	VCBvPnoAUTM9eMxxdLckia/KZXPaQZLAKq7qRHOrzx0Z9Y1l/zkfM1x9abHQjN8dea2V
	HQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
	by userp2120.oracle.com with ESMTP id 2suj0q83e7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 03 Jun 2019 16:36:15 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
	by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x53GaEu0174748; Mon, 3 Jun 2019 16:36:14 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userp3020.oracle.com with ESMTP id 2svnn8c5pn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 03 Jun 2019 16:36:14 +0000
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x53GaB3O028665;
	Mon, 3 Jun 2019 16:36:11 GMT
Received: from [10.39.232.232] (/10.39.232.232)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 03 Jun 2019 09:36:11 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: GRUB failed to install on Fujitsu M10-4
Date: Mon, 3 Jun 2019 10:36:08 -0600
References: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, sonnie.hook@gmail.com
In-Reply-To: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
Message-Id: <AA4525C2-9E35-4ED5-BA29-52199CDA6F6E@oracle.com>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9277
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1906030115
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9277
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1906030115
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Mon, 03 Jun 2019 16:36:23 -0000


> On Jun 3, 2019, at 7:37 AM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
>=20
> When installing Debian SPARC 10.0(2019-05-24) on Fujitsu M10-4, =
everything seemed OK except that the GRUB installation reported an EFI =
warning. I forced to install GRUB on /dev/sda, finally the installation =
finished without any error...but failed to boot with "Can't open boot =
device".
>=20
> Then I re-installed the whole OS and before rebooting, I executed a =
shell and tried to find the real OBP boot path.=20
> # chroot /target grub-ofpathname /dev/sda
> grub-ofpathname: error: failed to get canonical path of =
`/sys/block/sda'.
>=20
> It seemed that there was something wrong with GRUB installation , so I =
manually executed:
> # chroot /target grub-install  --force-extra-removable --force =
"/dev/sda=E2=80=9D

To debug this, I would recommend removing the =E2=80=94-force above.  =
Adding this option causes all errors to be ignored.

> Installing for sparc64-ieee1275 platform.
> /proc/devices: fopen failed: No such file or directory
> Unknown device "/dev/sda2": No such device
> Unknown device "/dev/sda1": No such device
> Unknown device "/dev/sda1": No such device
> Unknown device "/dev/sda2": No such device
> Unknown device "/dev/sda1": No such device
> Unknown device "/dev/sda2": No such device
> Unknown device "/dev/sda3": No such device
> Unknown device "/dev/sda2": No such device
> /proc/devices: fopen failed: No such file or directory
> Unknown device "/dev/sda2": No such device
> /proc/devices: fopen failed: No such file or directory
> Unknown device "/dev/sda2": No such device
> /proc/devices: fopen failed: No such file or directory
> Unknown device "/dev/sda2": No such device
> Installation finished. No error reported.

as can be seen above.

What does your partition table look like? (parted /dev/sda print)


