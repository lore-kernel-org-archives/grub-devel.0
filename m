Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1yQT-0005yF-8s
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 14:11:29 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41583)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h1yQR-0005wG-1V
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:11:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h1yQQ-0005DL-80
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:11:27 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:33330)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h1yQP-0005C8-U0
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:11:26 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x27J3aGU078192; Thu, 7 Mar 2019 19:11:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=pDbahnZnnoGZRCKBfeHEt6qhr2AiN+iPcGVK+sDUhKk=;
	b=lvraU6gC3qC2lxelLGC765fmKxalTfJFhxxaCxsjUNIiZI+WyYto3fjbja1c7Hq2CQFV
	Vdp0R3G+Q3MXImWaTvy8YXuxIvwMxb5bv1gtbfNK7ofpYT332gaRzoRWyqBmgMgcTsHm
	9HNQY9A/Lgzdziy4eC20yj3zY9aV/dfkV2o3cnnuXM01kSx4ob294kDyA38qtdHBs1Ii
	J8f0g3hWs0Gu144WInN23Ae9GjiC45iVsMNeWQ9ivCt+Ns13fggqaoXiCiF2dJxUNbA9
	iTHJucn97EonkGetHA408aKuiauupg6hNDKZEslRqsknpg+OosgQD/83j+kAC3kTn/c3
	QA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2qyjfrv455-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 07 Mar 2019 19:11:23 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x27JBHMp024990
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 7 Mar 2019 19:11:17 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x27JBHOX025744;
	Thu, 7 Mar 2019 19:11:17 GMT
Received: from tomti.i.net-space.pl (/10.175.199.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 07 Mar 2019 11:11:16 -0800
Date: Thu, 7 Mar 2019 20:11:13 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] sparc64: add bios boot partition support
Message-ID: <20190307191113.nnvo7gm7firvg6wm@tomti.i.net-space.pl>
References: <1551749641-41374-1-git-send-email-eric.snowberg@oracle.com>
	<20190306105241.rnavl7ltccfm5p7q@tomti.i.net-space.pl>
	<A3FA83E1-6DF3-4CFE-990E-0EF83C8F7A1F@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <A3FA83E1-6DF3-4CFE-990E-0EF83C8F7A1F@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9188
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903070129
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
X-List-Received-Date: Thu, 07 Mar 2019 19:11:28 -0000

On Wed, Mar 06, 2019 at 08:56:53AM -0700, Eric Snowberg wrote:
> > On Mar 6, 2019, at 3:52 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote:
> > On Mon, Mar 04, 2019 at 05:34:01PM -0800, Eric Snowberg wrote:
> >> Add BIOS Boot Partition support for sparc64 platforms.  This will work a
> >> little different than x86.  With GPT, both the OBP "load" and "boot" commands
> >> are partition aware and neither command can see the partition table.  Therefore
> >> the entire boot-loader is stored within the BIOS Boot Partition and nothing
> >> is stored within the bootstrap code area of MBR.
> >>
> >> To use it, the end user will issue the boot command with the path pointing to
> >> the BIOS Boot Partition.
> >>
> >> For example with the disk below:
> >>
> >> Model: Unknown (unknown)
> >> Disk /dev/nvme1n1: 1600GB
> >> Sector size (logical/physical): 512B/512B
> >> Partition Table: gpt
> >>
> >> Number  Start   End     Size    File system  Name  Flags
> >> 1      1049kB  1075MB  1074MB   ext3
> >> 2      1075MB  1076MB  1049kB                     bios_grub
> >> 3      1076MB  1600GB  1599GB                     lvm
> >>
> >> To boot grub2 from OBP, you would use:
> >>
> >> boot /pci@302/pci@1/pci@0/pci@13/nvme@0/disk@1:b
> >>
> >> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >
> > Have you tested this patch on the other platforms?
> > If yes then I am OK with the patch.
>
> It has been tested on x86 and SPARC.  It is my understanding that x86
> and SPARC are the only two platforms that can use this file.  If that
> is not correct, let me know.

Great! So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Again, thank you for doing the SPARC work!

Daniel

