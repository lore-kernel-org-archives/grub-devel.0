Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew5zj-0002rD-C5
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 08:59:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56820)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ew5zg-0002oy-Q0
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:59:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ew5zd-0004X4-OB
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:59:00 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37709)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ew5zd-0004We-Bj
	for grub-devel@gnu.org; Wed, 14 Mar 2018 08:58:57 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1831702AbeCNM6v (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Mar 2018 13:58:51 +0100
Date: Wed, 14 Mar 2018 13:58:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Subject: Re: [PATCH] os-prober: Fix translating device to mach format
Message-ID: <20180314125851.GB21143@router-fw-old.local.net-space.pl>
References: <20180311205820.6314-1-samuel.thibault@ens-lyon.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180311205820.6314-1-samuel.thibault@ens-lyon.org>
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
X-List-Received-Date: Wed, 14 Mar 2018 12:59:01 -0000

On Sun, Mar 11, 2018 at 09:58:20PM +0100, Samuel Thibault wrote:
> grub-probe would currently would currently print e.g.

s/would currently would currently/would currently/?

> "hostdisk//dev/sda,msdos1", i.e. not something we can translate.  We can

Are you sure that this happens upstream? On which arch? Could you
provide more details in the commit message?

Daniel

