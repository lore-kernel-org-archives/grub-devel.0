Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1UAW-0005hj-Hp
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2019 05:53:00 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60713)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h1UAU-0005eC-4S
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:52:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h1UAT-0007SU-26
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:52:58 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:46436)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h1UAO-0007Mo-Pt
	for grub-devel@gnu.org; Wed, 06 Mar 2019 05:52:54 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x26Acm5n029772; Wed, 6 Mar 2019 10:52:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=47zBsQVXck3GWNEc/Qp9paMxpHQAJBY+4MqyDYHNdtE=;
	b=JJlCq5RA3rRrZ69h2Pyn3BauuDFwUiJ/gH5c5WrLLqAeTbGWdBRu0c3pX1cJKCYa5EDB
	LXs+tAMykCpNgce52m9Q6VJ9tZ8z+MXdDckdaVDemVUSLAj29psI/WeU0qXeDrWu/Jt8
	/JMXb9iK8vvVbgprtSTqMoIq4voLjprD6/IWvyqZbkkMTYln6M7H9wu8yEOUeWUipeGo
	2pI5xIgCNBRcXWCwoZxDtFAMOyGMfTTyAOYt1GjwPr6qciGpMFStujyVGkmdEZbbXyRc
	v96Lbs4C8nEbZcLGJ4ycFKUAhF3sFmSXnSRElbQaBfHWPS0n3tERvGBrgHbVTTgsqkZE
	Mw== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2qyjfrjy68-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 06 Mar 2019 10:52:45 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x26AqjSE028885
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 6 Mar 2019 10:52:45 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x26AqiSv019214;
	Wed, 6 Mar 2019 10:52:45 GMT
Received: from tomti.i.net-space.pl (/10.175.202.231)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Mar 2019 02:52:44 -0800
Date: Wed, 6 Mar 2019 11:52:41 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH] sparc64: add bios boot partition support
Message-ID: <20190306105241.rnavl7ltccfm5p7q@tomti.i.net-space.pl>
References: <1551749641-41374-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1551749641-41374-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9186
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=821
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903060074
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
X-List-Received-Date: Wed, 06 Mar 2019 10:52:59 -0000

On Mon, Mar 04, 2019 at 05:34:01PM -0800, Eric Snowberg wrote:
> Add BIOS Boot Partition support for sparc64 platforms.  This will work a
> little different than x86.  With GPT, both the OBP "load" and "boot" commands
> are partition aware and neither command can see the partition table.  Therefore
> the entire boot-loader is stored within the BIOS Boot Partition and nothing
> is stored within the bootstrap code area of MBR.
>
> To use it, the end user will issue the boot command with the path pointing to
> the BIOS Boot Partition.
>
> For example with the disk below:
>
> Model: Unknown (unknown)
> Disk /dev/nvme1n1: 1600GB
> Sector size (logical/physical): 512B/512B
> Partition Table: gpt
>
> Number  Start   End     Size    File system  Name  Flags
> 1      1049kB  1075MB  1074MB   ext3
> 2      1075MB  1076MB  1049kB                     bios_grub
> 3      1076MB  1600GB  1599GB                     lvm
>
> To boot grub2 from OBP, you would use:
>
> boot /pci@302/pci@1/pci@0/pci@13/nvme@0/disk@1:b
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Have you tested this patch on the other platforms?
If yes then I am OK with the patch.

Daniel

