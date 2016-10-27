Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bzlun-00013E-6I
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2016 10:44:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60505)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bzlul-00011r-0q
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:44:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bzluh-00012R-1z
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:44:19 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:18799)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1bzlug-00010B-PT
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:44:14 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u9REi9rU031837
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 27 Oct 2016 14:44:09 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id u9REi9aQ006752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 27 Oct 2016 14:44:09 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u9REi878025758;
	Thu, 27 Oct 2016 14:44:08 GMT
Received: from olila.local.net-space.pl (/10.175.192.85)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 27 Oct 2016 07:44:07 -0700
Date: Thu, 27 Oct 2016 16:43:59 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: xen-devel@lists.xenproject.org, grub-devel@gnu.org
Cc: andrew.cooper3@citrix.com, arvidjaar@gmail.com, cardoe@cardoe.com,
	david.vrabel@citrix.com, eric.snowberg@oracle.com, fu.wei@linaro.org,
	gang.wei@intel.com, jbeulich@suse.com, jgross@suse.com,
	konrad.wilk@oracle.com, ning.sun@intel.com, pgnet.dev@gmail.com,
	phcoder@gmail.com, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, seth.goldberg@oracle.com,
	stefano.stabellini@eu.citrix.com
Subject: Re: [GRUB2 PATCH v6 0/4] multiboot2: Add two extensions
Message-ID: <20161027144359.GW24377@olila.local.net-space.pl>
References: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1459350380-29313-1-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Thu, 27 Oct 2016 14:44:20 -0000

On Wed, Mar 30, 2016 at 05:06:15PM +0200, Daniel Kiper wrote:
> Hi,
>
> This patch series:
>   - enables EFI boot services usage in loaded images
>     by multiboot2 protocol,
>   - add support for multiboot2 protocol compatible
>     relocatable images.

FYI, applied...

Daniel

