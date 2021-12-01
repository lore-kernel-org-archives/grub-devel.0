Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msT7n-0004oO-52
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2021 12:10:31 -0500
Received: from eggs.gnu.org ([209.51.188.92]:50946)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msT7i-0004hA-Ku
 for grub-devel@gnu.org; Wed, 01 Dec 2021 12:10:29 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:54473)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1msT7e-0002cL-NC
 for grub-devel@gnu.org; Wed, 01 Dec 2021 12:10:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55346 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2119634AbhLARKT (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Dec 2021 18:10:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Dec 2021 18:10:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Qu Wenruo <wqu@suse.com>
Cc: grub-devel@gnu.org, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2] fs/btrfs: Make extent item iteration to handle gaps
Message-ID: <20211201171017.2xilrf6suksk66wg@tomti.i.net-space.pl>
References: <20211028094457.161711-1-wqu@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211028094457.161711-1-wqu@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Dec 2021 17:10:29 -0000

On Thu, Oct 28, 2021 at 05:44:57PM +0800, Qu Wenruo via Grub-devel wrote:
> [BUG]
> Grub btrfs implementation can't handle two very basic btrfs file
> layouts:
>
> 1. Mixed inline/regualr extents
>    # mkfs.btrfs -f test.img
>    # mount test.img /mnt/btrfs
>    # xfs_io -f -c "pwrite 0 1k" -c "sync" -c "falloc 0 4k" \
> 	       -c "pwrite 4k 4k" /mnt/btrfs/file
>    # umount /mnt/btrfs
>    # ./grub-fstest ./grub-fstest --debug=btrfs ~/test.img hex "/file"
>
>    Such mixed inline/regular extents case is not recommended layout,
>    but all existing tools and kernel can handle it without problem
>
> 2. NO_HOLES feature
>    # mkfs.btrfs -f test.img -O no_holes
>    # mount test.img /mnt/btrfs
>    # xfs_io -f -c "pwrite 0 4k" -c "pwrite 8k 4k" /mnt/btrfs/file
>    # umount /mnt/btrfs
>    # ./grub-fstest ./grub-fstest --debug=btrfs ~/test.img hex "/file"
>
>    NO_HOLES feature is going to be the default mkfs feature in the incoming
>    v5.15 release, and kernel has support for it since v4.0.
>
> [CAUSE]
> The way GRUB btrfs code iterates through file extents relies on no gap
> between extents.
>
> If any gap is hit, then grub btrfs will error out, without any proper
> reason to help debug the bug.
>
> This is a bad assumption, since a long long time ago btrfs has a new
> feature called NO_HOLES to allow btrfs to skip the padding hole extent
> to reduce metadata usage.
>
> The NO_HOLES feature is already stable since kernel v4.0 and is going to
> be the default mkfs feature in the incoming v5.15 btrfs-progs release.
>
> [FIX]
> When there is a extent gap, instead of error out, just try next item.
>
> This is still not ideal, as kernel/progs/U-boot all do the iteration
> item by item, not relying on the file offset continuity.
>
> But it will be way more time consuming to correct the whole behavior
> than starting from scratch to build a proper designed btrfs module for GRUB.
>
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

