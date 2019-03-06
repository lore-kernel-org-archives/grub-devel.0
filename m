Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1Yuo-0007Bv-Kf
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2019 10:57:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35324)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h1Yui-00079e-2I
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:57:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h1Yuh-0002sf-32
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:56:59 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:38324)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h1Yug-0002qO-CT
	for grub-devel@gnu.org; Wed, 06 Mar 2019 10:56:59 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x26FnE3T099660; Wed, 6 Mar 2019 15:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=TvvufEJVQhzm2GbAfHx2I/5HGk4UfV7BvhQNfPrZD3k=;
	b=pznDTstbIAtqrXVtW1avQTwr00ZDakCG/ZaRCtL69Tkco7XiiMFDzEaySgREgUyuWmon
	c8GeZlOqbaU+HuQtyWYw+uIzkS9ZN0cr6jFk5PEsICcRl0Ed5rMlvQA1bcuWnvPYsfJp
	CbNw0M8p/BTRXLFrs/uTZd7KnuNl9/FBtueR8sxCz+WBVZMwOwb6gY/uDMn1xRwxD+io
	BW1c2V01Kno9QDXpKjLYwWdVL8NPO3FKtovZ+YY5i+uuGoaRWcfkU/Ima/CF0kO7zq1I
	H1PDcuY2Ybm4mSX/6ZIq0RoucI5O366KYRtaY1CECi1B3jSq9vuvhWYkdQR2lHkHOydY
	1g== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2qyh8ucmxc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 06 Mar 2019 15:56:55 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x26FusI5019863
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 6 Mar 2019 15:56:54 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x26FuskQ017680;
	Wed, 6 Mar 2019 15:56:54 GMT
Received: from [172.16.177.128] (/174.29.37.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Mar 2019 07:56:54 -0800
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] sparc64: add bios boot partition support
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190306105241.rnavl7ltccfm5p7q@tomti.i.net-space.pl>
Date: Wed, 6 Mar 2019 08:56:53 -0700
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <A3FA83E1-6DF3-4CFE-990E-0EF83C8F7A1F@oracle.com>
References: <1551749641-41374-1-git-send-email-eric.snowberg@oracle.com>
	<20190306105241.rnavl7ltccfm5p7q@tomti.i.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9187
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903060110
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Wed, 06 Mar 2019 15:57:04 -0000


> On Mar 6, 2019, at 3:52 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> On Mon, Mar 04, 2019 at 05:34:01PM -0800, Eric Snowberg wrote:
>> Add BIOS Boot Partition support for sparc64 platforms.  This will =
work a
>> little different than x86.  With GPT, both the OBP "load" and "boot" =
commands
>> are partition aware and neither command can see the partition table.  =
Therefore
>> the entire boot-loader is stored within the BIOS Boot Partition and =
nothing
>> is stored within the bootstrap code area of MBR.
>>=20
>> To use it, the end user will issue the boot command with the path =
pointing to
>> the BIOS Boot Partition.
>>=20
>> For example with the disk below:
>>=20
>> Model: Unknown (unknown)
>> Disk /dev/nvme1n1: 1600GB
>> Sector size (logical/physical): 512B/512B
>> Partition Table: gpt
>>=20
>> Number  Start   End     Size    File system  Name  Flags
>> 1      1049kB  1075MB  1074MB   ext3
>> 2      1075MB  1076MB  1049kB                     bios_grub
>> 3      1076MB  1600GB  1599GB                     lvm
>>=20
>> To boot grub2 from OBP, you would use:
>>=20
>> boot /pci@302/pci@1/pci@0/pci@13/nvme@0/disk@1:b
>>=20
>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>=20
> Have you tested this patch on the other platforms?
> If yes then I am OK with the patch.
>=20

It has been tested on x86 and SPARC.  It is my understanding that x86 =
and SPARC are the only two platforms that can use this file.  If that is =
not correct, let me know.


