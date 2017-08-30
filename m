Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dn0xV-0001Z8-Rq
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 07:14:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dn0xU-0001Vr-3o
	for grub-devel@gnu.org; Wed, 30 Aug 2017 07:14:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dn0xQ-0000vV-1V
	for grub-devel@gnu.org; Wed, 30 Aug 2017 07:14:56 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37482)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dn0xP-0000up-Mb
	for grub-devel@gnu.org; Wed, 30 Aug 2017 07:14:51 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1798796AbdH3LOs (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 30 Aug 2017 13:14:48 +0200
Date: Wed, 30 Aug 2017 13:14:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, elliott@hpe.com, mchang@suse.com,
	Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH v5 1/2] efi: Move grub_reboot() into kernel
Message-ID: <20170830111448.GA25272@router-fw-old.local.net-space.pl>
References: <20170829192648.55830-1-agraf@suse.de>
	<20170829192648.55830-2-agraf@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170829192648.55830-2-agraf@suse.de>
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
X-List-Received-Date: Wed, 30 Aug 2017 11:14:57 -0000

On Tue, Aug 29, 2017 at 09:26:47PM +0200, Alexander Graf wrote:
> The reboot function calls machine_fini() and then reboots the system.
> Currently it lives in lib/ which means it gets compiled into the
> reboot module which lives on the heap.
>
> In a following patch, I want to free the heap on machine_fini()
> though, so we would free the memory that the code is running in. That
> obviously breaks with smarter UEFI implementations.
>
> So this patch moves it into the core. That way we ensure that all
> code running after machine_fini() in the UEFI case is running from
> memory that got allocated (and gets deallocated) by the UEFI core.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

