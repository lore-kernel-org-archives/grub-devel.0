Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b2FCQ-0006r5-5G
	for mharc-grub-devel@gnu.org; Mon, 16 May 2016 05:52:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43651)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1b2FCN-0006o8-Vy
	for grub-devel@gnu.org; Mon, 16 May 2016 05:52:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1b2FCJ-0002oQ-Nl
	for grub-devel@gnu.org; Mon, 16 May 2016 05:52:26 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:20329)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1b2FCJ-0002oE-DV
	for grub-devel@gnu.org; Mon, 16 May 2016 05:52:23 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u4G9qFtW015171
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 16 May 2016 09:52:15 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u4G9qEjM031797
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 16 May 2016 09:52:15 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u4G9q8qv021352;
	Mon, 16 May 2016 09:52:13 GMT
Received: from olila.local.net-space.pl (/10.175.182.226)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 16 May 2016 02:52:08 -0700
Date: Mon, 16 May 2016 11:52:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: arvidjaar@gmail.com, phcoder@gmail.com, grub-devel@gnu.org
Cc: andrew.cooper3@citrix.com, cardoe@cardoe.com, david.vrabel@citrix.com,
	eric.snowberg@oracle.com, fu.wei@linaro.org, gang.wei@intel.com,
	jgross@suse.com, konrad.wilk@oracle.com, ning.sun@intel.com,
	pgnet.dev@gmail.com, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, seth.goldberg@oracle.com,
	xen-devel@lists.xenproject.org
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Message-ID: <20160516095201.GS26469@olila.local.net-space.pl>
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Mon, 16 May 2016 09:52:29 -0000

Hey,

On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
> Hi,
>
> This patch series:
>   - enables EFI boot services usage in loaded images
>     by multiboot2 protocol,
>   - add support for multiboot2 protocol compatible
>     relocatable images.

Any chance to get it merged soon?

By the way, I am going to update multiboot2 proto doc and add description
of new features introduced by this patch series. Should I base my work
on multiboot2 branch found in git://git.savannah.gnu.org/grub.git?

Daniel

