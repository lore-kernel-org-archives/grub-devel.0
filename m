Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QgLAw-0003G3-IX
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2011 14:25:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:41343)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QgLAt-0003FR-Lk
	for grub-devel@gnu.org; Mon, 11 Jul 2011 14:25:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QgLAr-0000Af-Oh
	for grub-devel@gnu.org; Mon, 11 Jul 2011 14:25:43 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:33506)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1QgLAr-0000AU-Bn
	for grub-devel@gnu.org; Mon, 11 Jul 2011 14:25:41 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 8FA3BB4A6; Mon, 11 Jul 2011 14:25:39 -0400 (EDT)
Date: Mon, 11 Jul 2011 14:25:39 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Skip partitions during OS probing
Message-ID: <20110711182539.GO7143@caffeine.csclub.uwaterloo.ca>
References: <4E18CB86.8040806@gmx.de> <4E1B1333.6050505@cfl.rr.com>
	<4E1B1D09.9030703@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4E1B1D09.9030703@gmx.de>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Phillip Susi <psusi@cfl.rr.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Jul 2011 18:25:45 -0000

On Mon, Jul 11, 2011 at 05:55:53PM +0200, Axel Kellermann wrote:
> > Partition numbers tend to get moved around quite frequently, so this
> > would be a fragile configuration, and require manual entry.  It would be
> Good point. I guess the proposed solution works well with internal HDDs,
> as they tend to always get the same device names during system
> initialization (at least I never observed different behaviour on my
> machine), but could be fragile for external drives.

I have observed it on internal drives.  If you have two controllers with
different drivers and disks on both then there is no predicting which
driver will load and initiallize first in some cases.  Switching to UUIDs
made the box much more reliable to boot (it was a 50/50 chance it would
boot with the disks in the "right" order and work).

> > better to automatically notice that the partition is a Win7 system
> I agree. But I guess on my machine it is not really grubs fault that the
> Win7 system partition is marked as bootable. I only have one of those
> Win7 licenses that come with recovery media, so I'm not able to do a
> manual, clean install and it seems the recovery installation always
> makes the system partition bootable. I'm probably not the only one
> experiencing this kind of faulty setup...
> 
> > partition, and ignore it.  If you must explicitly exclude manually
> > chosen partitions, they should be specified by UUID.
> I guess we could work with UUIDs instead of partition names, but it also
> turns this little patch into something a bit more complicated. I'd be
> happy to look into it, but we should first decide if we really cover a
> use-case here or if the whole thing isn't worth the effort.

-- 
Len Sorensen

