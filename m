Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emHlF-0006gY-ND
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:31:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38754)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHl7-0006aO-T0
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:31:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emHl4-0000ZZ-Kj
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:31:25 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:44374)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emHl4-0000Yw-Ak
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:31:22 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBREjI067874; Thu, 15 Feb 2018 11:31:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=B4l9awP/EDV2IwHJbPFkFh7uyG6QHkgvQJubJumrXuk=;
	b=tKucVpfpYG6OMiaZF7ssnsa4p+8YYP8tc6SBi7EtCh+l5/uOz5HZC/2ih/74dyU0+wAO
	Ml852MFnu9qj58pFYb7GPv987N5WEjazmCNlgsZMgpGEyVHI4vqbQn61xwNGWwsWIMwv
	+7g6BYAqul+NitguneFZ0yA/nnQdm3S+wZMRTM8zwh/yfhe0vZJshJHc1i0RQxzktf65
	lRBjYK8Ikv+L7ddsda6g2uy3+SU4d7iOG2LIMhF4L9N6EdnWSyOnbNcGlyZjHb2jY+dE
	LCqgmQ/IwX1IXiD48Y7qIv7AHN2lXmVrXaVw8aVA3DaRrhwHPY9fWdeO1u/4XLGpVgBp
	qw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2g58nm05pw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:31:19 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBVIRv016220
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:31:19 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBVHLB008301;
	Thu, 15 Feb 2018 11:31:17 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:31:17 -0800
Date: Thu, 15 Feb 2018 12:31:13 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 4/8] xen: add xen pvh guest support to grub-core
Message-ID: <20180215113113.GW19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-5-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-5-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=941
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150143
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 15 Feb 2018 11:31:29 -0000

On Wed, Nov 29, 2017 at 02:46:46PM +0100, Juergen Gross wrote:
> Add all the grub-core code needed for Xen PVH guest support. This
> includes:
>
> - The new PVH entry point of grub
> - PVH specific initialization code
> - machine specific header files
> - modifications in Xen specific code to work in PVH environment
> - modifications in other core code to be reusable with PVH
>
> Enabling all this code is done later.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/tsc.c             |   2 +-
>  grub-core/kern/i386/xen/pvh.c         | 344 ++++++++++++++++++++++++++++++++++
>  grub-core/kern/i386/xen/startup_pvh.S |  80 ++++++++
>  grub-core/kern/xen/init.c             |  66 ++++---
>  include/grub/i386/pc/int.h            |   3 +
>  include/grub/i386/tsc.h               |   2 +-
>  include/grub/i386/xen/hypercall.h     |   5 +-
>  include/grub/i386/xenpvh/boot.h       |   1 +
>  include/grub/i386/xenpvh/console.h    |   1 +
>  include/grub/i386/xenpvh/int.h        |   1 +
>  include/grub/i386/xenpvh/kernel.h     |  30 +++
>  include/grub/i386/xenpvh/memory.h     |  54 ++++++
>  include/grub/i386/xenpvh/time.h       |   1 +
>  include/grub/kernel.h                 |   4 +-
>  include/grub/offsets.h                |   3 +
>  include/grub/xen.h                    |   6 +
>  16 files changed, 573 insertions(+), 30 deletions(-)
>  create mode 100644 grub-core/kern/i386/xen/pvh.c
>  create mode 100644 grub-core/kern/i386/xen/startup_pvh.S
>  create mode 100644 include/grub/i386/xenpvh/boot.h
>  create mode 100644 include/grub/i386/xenpvh/console.h
>  create mode 100644 include/grub/i386/xenpvh/int.h
>  create mode 100644 include/grub/i386/xenpvh/kernel.h
>  create mode 100644 include/grub/i386/xenpvh/memory.h
>  create mode 100644 include/grub/i386/xenpvh/time.h

May I ask you to split this patch into smaller logical entities?

Daniel

