Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fIsIR-0003a3-Gs
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 05:00:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47350)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIsIM-0003Zc-5L
	for grub-devel@gnu.org; Wed, 16 May 2018 05:00:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fIsIC-0003Ns-RO
	for grub-devel@gnu.org; Wed, 16 May 2018 05:00:26 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:56338)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fIsIC-0003NL-FK
	for grub-devel@gnu.org; Wed, 16 May 2018 05:00:16 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839706AbeEPJAL (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 16 May 2018 11:00:11 +0200
Date: Wed, 16 May 2018 11:00:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Eric Sandeen <sandeen@sandeen.net>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, Peter Jones <pjones@redhat.com>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Chris Murphy <lists@colorremedies.com>
Subject: Re: [GRUB PATCH] xfs: accept filesystem with sparse inodes
Message-ID: <20180516090011.GA24959@router-fw-old.local.net-space.pl>
References: <ce584ae1-ee62-2dcb-9366-eb0a6df6e98e@sandeen.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ce584ae1-ee62-2dcb-9366-eb0a6df6e98e@sandeen.net>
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
X-List-Received-Date: Wed, 16 May 2018 09:00:31 -0000

On Tue, May 15, 2018 at 02:55:55PM -0500, Eric Sandeen wrote:
> The sparse inode metadata format became a mkfs.xfs default in
> xfsprogs-4.16.0, and such filesystems are now rejected by grub as
> containing an incompatible feature.
>
> In essence, this feature allows xfs to allocate inodes into fragmented
> freespace.  (Without this feature, if xfs could not allocate contiguous
> space for 64 new inodes, inode creation would fail.)
>
> In practice, the disk format change is restricted to the inode btree,
> which as far as I can tell is not used by grub.  If all you're doing
> today is parsing a directory, reading an inode number, and converting
> that inode number to a disk location, then ignoring this feature
> should be fine, so I've added it to XFS_SB_FEAT_INCOMPAT_SUPPORTED
>
> I did some brief testing of this patch by hacking up the regression
> tests to completely fragment freespace on the test xfs filesystem, and
> then write a large-ish number of inodes to consume any existing
> contiguous 64-inode chunk.  This way any files the grub tests add and
> traverse would be in such a fragmented inode allocation.  Tests passed,
> but I'm not sure how to cleanly integrate that into the test harness.
>
> Signed-off-by: Eric Sandeen <sandeen@redhat.com>

Eric, thank you for posting the patch. LGTM.

Chris, may I ask you to test it and add your "Tested-by:" if it works?

Daniel

