Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlYG2-0000SG-1P
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 08:33:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54533)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlYFy-0000N9-Pf
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:33:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlYFx-0005qZ-Nz
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:33:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35000)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlYFx-0005mq-DO
 for grub-devel@gnu.org; Thu, 11 Jul 2019 08:33:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54330 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914723AbfGKMck (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 14:32:40 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 14:32:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@csgraf.de>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org
Subject: Re: [PATCH] configure: disable arm movw/movt relocations for GCC
Message-ID: <20190711123238.2364jejglwscrfbv@tomti.i.net-space.pl>
References: <20190604113916.31758-1-leif.lindholm@linaro.org>
 <26352eb5-7884-563b-4eb0-fb0aa3617446@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <26352eb5-7884-563b-4eb0-fb0aa3617446@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Jul 2019 12:33:04 -0000

On Tue, Jun 04, 2019 at 01:49:51PM +0200, Alexander Graf wrote:
> On 04.06.19 13:39, Leif Lindholm wrote:
> > When building for arm, we already disable movw/movt relocations for clang,
> > since they are incompatible with PE.
> >
> > When building with bare metal GCC toolchains (like the one used in the
> > travis ci scripts), we end up with these relocations again. So add an
> > additional test for the '-mword-relocations' flag used by GCC.
> >
> > Reported-by: Alexander Graf <agraf@csgraf.de>
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
>
> Reviewed-by: Alexander Graf <agraf@csgraf.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

