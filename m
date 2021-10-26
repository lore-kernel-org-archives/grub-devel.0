Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mfLzb-0001cf-7R
	for mharc-grub-devel@gnu.org; Tue, 26 Oct 2021 08:55:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfLzG-0001bE-To
 for grub-devel@gnu.org; Tue, 26 Oct 2021 08:55:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52272)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mfLzE-0006QV-VP
 for grub-devel@gnu.org; Tue, 26 Oct 2021 08:55:30 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41066 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2094985AbhJZMzY (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 26 Oct 2021 14:55:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 26 Oct 2021 14:55:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] i386-pc: build btrfs zstd support into separate module
Message-ID: <20211026125521.wtggtplqqjul34i2@tomti.i.net-space.pl>
References: <20210831071228.8282-1-mchang@suse.com>
 <20210901163822.5vq766pc2wdjveef@tomti.i.net-space.pl>
 <20210902054830.GA9354@mazu>
 <20210902121252.fa3heoxb6afza7tq@tomti.i.net-space.pl>
 <20210903012139.GA6661@mazu>
 <20210908193752.u4pkfbkommbjkazq@tomti.i.net-space.pl>
 <20210910092222.GA11439@mazu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210910092222.GA11439@mazu>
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
X-List-Received-Date: Tue, 26 Oct 2021 12:55:39 -0000

On Fri, Sep 10, 2021 at 05:22:22PM +0800, Michael Chang via Grub-devel wrote:
> On Wed, Sep 08, 2021 at 09:37:52PM +0200, Daniel Kiper wrote:
> > On Fri, Sep 03, 2021 at 09:21:39AM +0800, Michael Chang via Grub-devel wrote:
> > > On Thu, Sep 02, 2021 at 02:12:52PM +0200, Daniel Kiper wrote:
> > > > On Thu, Sep 02, 2021 at 01:48:30PM +0800, Michael Chang via Grub-devel wrote:
> > > > > On Wed, Sep 01, 2021 at 06:38:22PM +0200, Daniel Kiper wrote:
> > > > > > On Tue, Aug 31, 2021 at 03:12:28PM +0800, Michael Chang via Grub-devel wrote:
>
> [snip]
>
> > > just that I can't resist to fix problem from our users who opted to use
> > > "btrfs partition" which differs to "short mbr gap" with a lot more user
> > > base and sensible usecases.
> > >
> > > FWIW we want to address this problem, because mbr gap is adjustable via
> > > re-partitioning but btrfs bootloader area is not.
> >
> > Huh! The "btrfs partition" sounds like not resizable MBR gap! I am not
> > happy with it just at the beginning. Anyway, could you explain your use
> > case in more details including example commands and why core.img seems
> > landing in the "btrfs partition". I am especially curious about the
> > latter because I think the "btrfs partition" and things like that was
> > designed for something else, e.g., storing grubenv data. And why this
> > solution is i386 specific?
>
> Installing to btrfs partition is not something exotic to grub, it is
> actually a supported usecase by grub for a long time. Also zfs has
> similar design, see:
>
>   c7ba4f698     Support BtrFS embedding.
>   ba102053c     Support ZFS embedding.
>
> To make it happen, you just have to point the btrfs device to
> grub-install and it will setup and embed image there. That worked quite
> nicely until the zstd support came into play.
>
> On current git head, the command fails with core.img is too large.
>
> # ./grub-install -d ./grub-core /dev/vda2
>   Installing for i386-pc platform.
>   ./grub-install: warning: your core.img is unusually large.  It won't fit in the embedding area.
>   ./grub-install: error: filesystem `btrfs' doesn't support blocklists.
>
> With this patch, the embedding still works but warns the user zstd is
> disabled, also instructing them to use MBR if they need the zstd feature
> to work.
>
> # ./grub-install -d ./grub-core /dev/vda2
> Installing for i386-pc platform.
> ./grub-install: warning: btrfs zstd compression is disabled, please change install device to disk.
> Installation finished. No error reported.
>
> It is very i386-pc centric, as it is often used by legacy mbr boot code
> with which active partition is chainloaded. Some people still thinks
> this is the right thing to do and feels more comfortable this way to
> manage their multiple distrubution booting, compared with os-prober.

I do not like this solution because it is similar to all the patches
trying to solve small MBR problem. Though, after chatting with Btrfs
folks in Oracle, it seems to me there is better solution for this issue.
I think we should make the GRUB installer smarter. If it cannot put the
core image in first 64 KiB before primary superblock it should install
the core image behind the primary superblock, i.e. starting from
64 KiB + 4 KiB but below 1 MiB. Please take a look at [1] which nicely
explains the Btrfs bootloader support. Does it make sense for you?

Daniel

[1] https://btrfs.wiki.kernel.org/index.php/Manpage/btrfs(5)#BOOTLOADER_SUPPORT

