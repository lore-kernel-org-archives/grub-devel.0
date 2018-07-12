Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdbzd-00043n-0V
	for mharc-grub-devel@gnu.org; Thu, 12 Jul 2018 09:50:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37155)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fdbzX-00043C-CM
	for grub-devel@gnu.org; Thu, 12 Jul 2018 09:50:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fdbzT-0004Qf-5u
	for grub-devel@gnu.org; Thu, 12 Jul 2018 09:50:43 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:54989)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fdbzS-0004My-Qw
	for grub-devel@gnu.org; Thu, 12 Jul 2018 09:50:39 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1851123AbeGLNug (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 12 Jul 2018 15:50:36 +0200
Date: Thu, 12 Jul 2018 15:50:36 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 2/9] btrfs: Add helper to check the btrfs header.
Message-ID: <20180712135036.GB7005@router-fw-old.local.net-space.pl>
References: <20180619173956.7356-1-kreijack@inwind.it>
	<20180619173956.7356-3-kreijack@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180619173956.7356-3-kreijack@inwind.it>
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
X-List-Received-Date: Thu, 12 Jul 2018 13:50:47 -0000

On Tue, Jun 19, 2018 at 07:39:49PM +0200, Goffredo Baroncelli wrote:
> This helper s used in a few places to help the debugging. As

s/s/is/

> conservative approach the error is only logged.
> This to not impact the error handling.

s/to/does/

> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>

Otherwise, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
You can add it to the next patch release if you do not change
anything except above listed things.

Daniel

