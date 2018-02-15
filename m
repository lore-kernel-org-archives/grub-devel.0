Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emIFo-000827-NC
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 07:03:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emIFm-00080E-6w
	for grub-devel@gnu.org; Thu, 15 Feb 2018 07:03:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emIFi-0001Ly-9T
	for grub-devel@gnu.org; Thu, 15 Feb 2018 07:03:06 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:60308)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emIFi-0001Lg-0q
	for grub-devel@gnu.org; Thu, 15 Feb 2018 07:03:02 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FC1oYC012595; Thu, 15 Feb 2018 12:02:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=GH/C9djl9obzamp9412GZKdGoej//6M/s4ZWwxNn0wE=;
	b=aWUlsBgkbz7VmgRczI+/tsTVGTj+FYSPLdyHnQVv41E8ix/SyMjsuCfD2cUIiIr+VoGE
	DSxZfnjTdXGNYRWJzqfw3Pmm94E8/w9oNRaCGKegDqt27aFasNdZ/L1Zv7Z7yJ4L6Mft
	x24zjNVXkIuEdb8b+DBP2iX2vscvmv3lEXKyQKk+YUOgwBy8+ShQZbPvDH/8CVm8wG9+
	KBoz21UGf9GQsfPFYDhXTyjtwMambwWY/+PqXgJKmvS+1rKsk8QZhfHDo1XcnGj2pJzq
	NZZbBMK7wpEAyZXbIqtpyES9/bQNGW9uYxZudmYMMcatqFqltnwPlc45PlzajZEY8Jps
	Ig== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2g58ecgdgg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 12:02:55 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FC2spR014643
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 12:02:54 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FC2sbA004393;
	Thu, 15 Feb 2018 12:02:54 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 04:02:53 -0800
Date: Thu, 15 Feb 2018 13:02:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 0/8] xen: add pvh guest support
Message-ID: <20180215120250.GB19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-1-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=891
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150151
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 15 Feb 2018 12:03:07 -0000

Hi Juergen,

Sorry for huge delay. It looks that I am recovering slowly and
probably I will have more time for reviews.

On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
> This patch series adds support for booting Linux as PVH guest.
>
> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> platform grub is booted as a standalone image directly by Xen.
>
> For booting Linux kernel it is using the standard linux kernel
> loader. The only modification of the linux loader is to pass the
> ACPI RSDP address via boot parameters to the kernel, as that table
> might not be located at the usual physical address just below 1MB.

AIUI PVH is quite generic idea and can be implemented by different
virtualization platforms. IIRC Maran Wilson works on PVH for KVM.
So, would not it make more sense to have platform independent GRUB2
PVH code and then on top of that build Xen and KVM support? Could
you do that?

Thank you for your work.

Daniel

