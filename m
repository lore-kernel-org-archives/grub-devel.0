Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hC5gI-00049u-DT
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2019 12:57:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51419)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hC5gG-00049k-1A
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:57:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hC5gF-0004ry-3p
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:57:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49537)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hC5gE-0004qX-Nv
	for grub-devel@gnu.org; Thu, 04 Apr 2019 12:57:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47876 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S168242AbfDDQ5b (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 4 Apr 2019 18:57:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 4 Apr 2019 18:57:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
Message-ID: <20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 04 Apr 2019 16:57:37 -0000

On Thu, Apr 04, 2019 at 07:54:55AM -0700, Jeffrey Hugo wrote:
> Some UEFI implementations for ARM64 devices apply strict permissions on
> the different allocation types.  In these implementations, DATA
> allocations have XN (execute never) permissions, preventing code execution
> from those pages.
>
> On these implementations, the Linux kernel is loaded to DATA pages, which
> causes a permission fault when GRUB attempts to kick off the kernel.  This
> results in a device crash.
>
> Fix this by allocating CODE pages for the Linux kernel.
>
> Signed-off-by: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>

Make sense for me but I would like to hear Leif's opinion too. I treat
this a fix and if he is OK with it I am happy to take it into release.

Daniel

