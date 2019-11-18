Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iWfwM-0006f4-Ir
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2019 07:15:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56735)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iWfwK-0006dD-CP
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:15:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iWfwJ-0006Uw-EO
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:15:32 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53427)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iWfwJ-0006UX-2B
 for grub-devel@gnu.org; Mon, 18 Nov 2019 07:15:31 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49288 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1932248AbfKRMP2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 18 Nov 2019 13:15:28 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 18 Nov 2019 13:15:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Subject: Re: error: the initrd is too big
Message-ID: <20191118121524.wgtdllwbdnfq3ypk@tomti.i.net-space.pl>
References: <1f0f4e3d-bef5-4b58-05f9-76163efa8ad0@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1f0f4e3d-bef5-4b58-05f9-76163efa8ad0@molgen.mpg.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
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
X-List-Received-Date: Mon, 18 Nov 2019 12:15:33 -0000

On Fri, Nov 15, 2019 at 03:33:35PM +0100, Paul Menzel wrote:
> Dear GRUB folks,
>
> I built Linux 5.4-rc7 with an initrd and additional options
> like KASAN selected. When starting the 9.8 MB LZ4 compressed
> initrd on a Dell Latitude E7250 with 16 GB RAM GRUB shows:
>
>     error: the initrd is too big
>
> UEFI is used and GRUB 2.04 from Debian Sid/unstable.
>
> Any idea, how to debug this?

Did you try to extract initrd and see what it contains? Additionally,
"set debug=all" and "set pager=0" are your friends.

Daniel

