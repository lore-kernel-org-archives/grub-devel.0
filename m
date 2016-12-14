Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cH9WP-0005WT-07
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2016 08:23:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34646)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cH9WN-0005VT-5Z
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:23:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cH9WI-0001mm-EW
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:22:59 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:36111)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cH9WI-0001lx-37
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:22:54 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1704726AbcLNNWt (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Dec 2016 14:22:49 +0100
Date: Wed, 14 Dec 2016 14:22:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: stanislav.kholmanskikh@oracle.com, grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: Re: [V3] Implementing the receive buffer for ofnet
Message-ID: <20161214132249.GA9050@router-fw-old.local.net-space.pl>
References: <1481555019-15777-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<20161212164256.GD6640@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161212164256.GD6640@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Wed, 14 Dec 2016 13:23:00 -0000

On Mon, Dec 12, 2016 at 05:42:56PM +0100, Daniel Kiper wrote:
> On Mon, Dec 12, 2016 at 06:03:37PM +0300, Stanislav Kholmanskikh wrote:
> > Hi!
> >
> > This is V3 of the series:
> >
> > http://lists.gnu.org/archive/html/grub-devel/2016-04/msg00015.html
> >
> > Changes since V2:
> >
> > http://lists.gnu.org/archive/html/grub-devel/2016-12/msg00005.html
> >
> > - Removed the patch which adds a check for error for grub_netbuff_reserve(nb, 2)
> > - Keep 'return 0' in search_net_devices() if we fail to allocate
> >   memory for txbuf or rcvbuf
> > - Removed the patch which frees memory on module unload.
> > - Put the ofnet_alloc_netbuf() wrapper into the patch enabling
> >   the receive buffer.
>
> If there are no more objections I will apply this patch series in 2-3 days.

Applied! Thanks a lot for doing the work!

Daniel

