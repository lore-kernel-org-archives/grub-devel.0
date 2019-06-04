Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hXzJP-0004Sk-Sg
	for mharc-grub-devel@gnu.org; Mon, 03 Jun 2019 22:36:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hXzJN-0004Qk-3k
	for grub-devel@gnu.org; Mon, 03 Jun 2019 22:36:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hXzJL-0008Fo-5L
	for grub-devel@gnu.org; Mon, 03 Jun 2019 22:36:28 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:56478)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hXzJJ-0008D0-DC
	for grub-devel@gnu.org; Mon, 03 Jun 2019 22:36:27 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x542Xgg6129810; Tue, 4 Jun 2019 02:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=0sFsDN+PxzQbotPA6Z3q0Hhh71B0glY4qWolaOD/rYg=;
	b=KnUQ6SXxsk+jZ4dJ915WFgSTTEn7ySsm3xZfMyqs0leqggqMO8P9BzhxH8eyHiwcXQ9U
	miRSQTMw1ZDOKiYlRgA4cLGmGYKo2zCFSLmWgDRg9QNJY4rBKaySdbpS/DAV4+WUAilx
	chIYiEMNjtuHFLyocBp+2Y3fbgybFeJpYglWkZiWvANslmCUrM3PCz9lqp/Wyp3FOgvk
	f4mJ/S5JvchFHxP0cbfOkvPSjAjgvZAxnRI6uPQx40FjFaPbkhfMCWs5fxyMrqih4N4D
	FzsAfdLNtDlvQZxJxfey2Ruz81HQicr8NEcqOaFdXPaUov+CyOYqMOyvLS3G/VfTZHEo
	zg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by aserp2130.oracle.com with ESMTP id 2suevdagxq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 04 Jun 2019 02:36:16 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x542ZaoP012163; Tue, 4 Jun 2019 02:36:16 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3030.oracle.com with ESMTP id 2svbbvesu0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 04 Jun 2019 02:36:16 +0000
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x542aDlZ014563;
	Tue, 4 Jun 2019 02:36:13 GMT
Received: from [10.39.232.232] (/10.39.232.232)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 03 Jun 2019 19:36:13 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: GRUB failed to install on Fujitsu M10-4
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAKKxTjRL4LAZf5DiqUuLi20Jua91cDSVKoDTNgq5B4b1+WV0ew@mail.gmail.com>
Date: Mon, 3 Jun 2019 20:36:09 -0600
Cc: adrian John Paul Glaubitz <glaubitz@physik.fu-berlin.de>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E541166E-C10F-4C35-B962-42A9568DCD4C@oracle.com>
References: <CAKKxTjT5v-KqyxMV6ew=gEGZ+LBJO85=emAQqCNPvBXZTK5J2g@mail.gmail.com>
	<AA4525C2-9E35-4ED5-BA29-52199CDA6F6E@oracle.com>
	<CAKKxTjRL4LAZf5DiqUuLi20Jua91cDSVKoDTNgq5B4b1+WV0ew@mail.gmail.com>
To: Sonnie Hook <sonnie.hook@gmail.com>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9277
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1906040015
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9277
	signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1906040015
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
X-List-Received-Date: Tue, 04 Jun 2019 02:36:30 -0000


> On Jun 3, 2019, at 6:56 PM, Sonnie Hook <sonnie.hook@gmail.com> wrote:
>=20
> Model: LSI Logical Volume (scsi)
> Disk /dev/sda: 599GB
> Sector size (logical/physical): 512B/4096B
> Partition Table: gpt
> Disk Flags:=20
>=20
> Number  Start   End     Size    File system     Name  Flags
>  1      1049kB  10.5MB  9437kB                        bios_grub
>  2      10.5MB  533GB   533GB   ext4
>  3      533GB   599GB   66.4GB  linux-swap(v1)
>=20
> Now I re-installed from cdrom. When installing GRUB on disk, I got =
this message:
> It seems that this computer is configured to boot via EFI, but maybe =
that configuration will not work for booting from the hard drive. Some =
EFI firmware implementations do not meet the EFI specification ... =
blabla
>=20
> I chose "No" and finished the installation.=20

This is not coming from GRUB, so I=E2=80=99ll refer to Adrian on what =
you have selected =E2=80=9CNo" to.

>=20
> When booting from disk(the path from ` grub-ofpathname /dev/sda2`), I =
got "Can't open boot device=E2=80=9D.

With the partition table above, this does not look correct.  I=E2=80=99m =
assuming /dev/sda2 is your /boot partition. But GRUB is installed on the =
BIOS boot partition, /dev/sda1 in your system.  Try getting the =
ofpathname for /dev/sda1 and booting from it instead within OBP.


