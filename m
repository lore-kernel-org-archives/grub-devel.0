Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTSSG-0004PU-2r
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 09:38:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTSSD-0004O3-Mp
	for grub-devel@gnu.org; Thu, 14 Jun 2018 09:38:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTSS8-0001NX-SZ
	for grub-devel@gnu.org; Thu, 14 Jun 2018 09:38:21 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38106)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fTSS8-0001NK-Gn
	for grub-devel@gnu.org; Thu, 14 Jun 2018 09:38:16 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1844848AbeFNNiN (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 14 Jun 2018 15:38:13 +0200
Date: Thu, 14 Jun 2018 15:38:13 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: leif.lindholm@linaro.org
Cc: daniel.kiper@oracle.com, grub-devel@gnu.org
Subject: Re: [PATCH 0/2] efi/fdt: set #address-cells/#size-cells on empty tree
Message-ID: <20180614133813.GJ6436@router-fw-old.local.net-space.pl>
References: <20180611162459.9178-1-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180611162459.9178-1-leif.lindholm@linaro.org>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Thu, 14 Jun 2018 13:38:22 -0000

On Mon, Jun 11, 2018 at 05:24:57PM +0100, Leif Lindholm wrote:
> Set #address-cells and #size-cells properties (to 2) for ARM*/UEFI
> systems when creating an empty DT at boot time. This resolves an issue
> seen in the wild with kexec on certain 64-bit ARM systems.
>
> First part is moving out the prop_entry_size macro from lib/fdt.c
> and make it available in <grub/fdt.h> (with the required name
> change).
>
> Second part is adding the two properties to the empty tree.

In general LGTM. Though I would prefer "?" instead of "if" in patch #2.
Or at least drop curly braces. Anyway, if you are OK with proposed
changes I can incorporate them before push.

Daniel

