Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hCOIh-0003HH-P2
	for mharc-grub-devel@gnu.org; Fri, 05 Apr 2019 08:50:31 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hCOIf-0003Go-2v
	for grub-devel@gnu.org; Fri, 05 Apr 2019 08:50:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hCOIc-000427-Pl
	for grub-devel@gnu.org; Fri, 05 Apr 2019 08:50:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51349)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hCOIZ-0003nO-Ga
	for grub-devel@gnu.org; Fri, 05 Apr 2019 08:50:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49824 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1680792AbfDEMuS (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 5 Apr 2019 14:50:18 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 5 Apr 2019 14:50:15 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
Message-ID: <20190405125015.ayrwtaj7hslnxp2d@tomti.i.net-space.pl>
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
	<20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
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
X-List-Received-Date: Fri, 05 Apr 2019 12:50:30 -0000

On Fri, Apr 05, 2019 at 04:06:57AM +0100, Leif Lindholm wrote:
> On Thu, Apr 04, 2019 at 06:57:29PM +0200, Daniel Kiper wrote:
> > On Thu, Apr 04, 2019 at 07:54:55AM -0700, Jeffrey Hugo wrote:
> > > Some UEFI implementations for ARM64 devices apply strict permissions on
> > > the different allocation types.  In these implementations, DATA
> > > allocations have XN (execute never) permissions, preventing code execution
> > > from those pages.
> > >
> > > On these implementations, the Linux kernel is loaded to DATA pages, which
> > > causes a permission fault when GRUB attempts to kick off the kernel.  This
> > > results in a device crash.
> > >
> > > Fix this by allocating CODE pages for the Linux kernel.
> > >
> > > Signed-off-by: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
> >
> > Make sense for me but I would like to hear Leif's opinion too. I treat
> > this a fix and if he is OK with it I am happy to take it into release.
>
> This complements f826330683675f0deb55b58fd229afd7d65fb053
> ("efi: change heap allocation type to GRUB_EFI_LOADER_CODE"), so I'm
> all for it.
>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Thanks!

> This does bring to mind the clunkiness of the above. Marking
> *everything* executable bypasses the improved security provided by the

Yeah, I agree. However, AIUI this issue is not ARM specific and also
applies to other UEFI platforms.

> firmware. Should I register a bug on Savannah to address this?
> (blatantly not for the upcoming release)

Please do.

Daniel

