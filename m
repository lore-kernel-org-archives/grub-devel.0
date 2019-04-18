Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH5v8-0005XT-05
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 08:13:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:59567)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hH5v5-0005XG-P2
	for grub-devel@gnu.org; Thu, 18 Apr 2019 08:13:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hH5v4-0003zv-U2
	for grub-devel@gnu.org; Thu, 18 Apr 2019 08:13:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49171)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hH5v4-0003wt-JT
	for grub-devel@gnu.org; Thu, 18 Apr 2019 08:13:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43924 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S999682AbfDRMNc (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 18 Apr 2019 14:13:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 18 Apr 2019 14:13:29 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/8] fix gcc9 build with
	-Werror=address-of-packed-member
Message-ID: <20190418121329.uk2wlbdfttfutzcz@tomti.i.net-space.pl>
References: <20190411091409.17129-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190411091409.17129-1-mchang@suse.com>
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
X-List-Received-Date: Thu, 18 Apr 2019 12:13:36 -0000

On Thu, Apr 11, 2019 at 05:14:01PM +0800, Michael Chang wrote:
> This patch set attempts to resolve the build failure in openSUSE build
> service equipped with new gcc 9 compiler, which has added a new warning
> flag -Waddress-of-packed-member.
>
> The new warning performs the check for taking the address of packed
> member directly to a pointer variable with higher alignment requirement
> and the outcome is risky to memory alignment fault on some architecture
> when deferencing it.
>
> Please help to review.
>
> Thanks.
>
> v2: Disable -Werror=address-of-packed-member if its diagnose turns out
> to be false positive.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> for whole patch series.

If there are no objections I will apply this next week.

Daniel

