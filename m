Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1abTsq-0000WP-L6
	for mharc-grub-devel@gnu.org; Thu, 03 Mar 2016 09:05:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60750)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1abTsj-0000Kn-24
	for grub-devel@gnu.org; Thu, 03 Mar 2016 09:05:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1abTse-0002R2-2J
	for grub-devel@gnu.org; Thu, 03 Mar 2016 09:05:32 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:19656)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1abTsd-0002QR-T1
	for grub-devel@gnu.org; Thu, 03 Mar 2016 09:05:28 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u23E5Nji023203
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 3 Mar 2016 14:05:24 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u23E5NkG022166
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 3 Mar 2016 14:05:23 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u23E5N3u011064;
	Thu, 3 Mar 2016 14:05:23 GMT
Received: from olila.local.net-space.pl (/10.175.229.14)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 03 Mar 2016 06:05:22 -0800
Date: Thu, 3 Mar 2016 15:05:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v7 00/11] grub-xen: support booting huge pv-domains
Message-ID: <20160303140518.GO3500@olila.local.net-space.pl>
References: <1456997896-14063-1-git-send-email-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1456997896-14063-1-git-send-email-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: grub-devel@gnu.org, phcoder@gmail.com, mchang@suse.com,
	xen-devel@lists.xen.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Mar 2016 14:05:39 -0000

On Thu, Mar 03, 2016 at 10:38:05AM +0100, Juergen Gross wrote:
> The Xen hypervisor supports starting a dom0 with large memory (up to
> the TB range) by not including the initrd and p2m list in the initial
> kernel mapping. Especially the p2m list can grow larger than the
> available virtual space in the initial mapping.
>
> The started kernel is indicating the support of each feature via
> elf notes.
>
> This series enables grub-xen to do the same as the hypervisor.

Looks good to me. Thanks for doing the work!

I think that maybe it is worth trying to include this
in 2.02 release. If you wish please ask about that
in this http://lists.gnu.org/archive/html/grub-devel/2016-03/msg00047.html
thread. CC me if you do that.

Daniel

