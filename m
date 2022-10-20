Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1olVG5-0004JO-6b
	for mharc-grub-devel@gnu.org; Thu, 20 Oct 2022 09:06:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olVG0-0003mx-Md
 for grub-devel@gnu.org; Thu, 20 Oct 2022 09:06:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52086)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1olVFa-0004TO-2d
 for grub-devel@gnu.org; Thu, 20 Oct 2022 09:06:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152259AbiJTNFz (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 20 Oct 2022 15:05:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 20 Oct 2022 15:05:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Zhang Boyang <zhangboyang.id@gmail.com>, grub-devel@gnu.org,
 jim945@mail.ru, glin@suse.com, dja@axtens.net,
 droidbittin@gmail.com, heinrich.schuchardt@canonical.com,
 langner.marcel@myiq.de, marcan@marcan.st
Subject: Re: [RFC PATCH v3 2/2] mm: Separate different types of allocations
 into different regions
Message-ID: <20221020130553.bxpzkicpy4de7g4y@tomti.i.net-space.pl>
References: <20221013012919.173082-1-zhangboyang.id@gmail.com>
 <20221013012919.173082-3-zhangboyang.id@gmail.com>
 <Y0p2sxSR8Vs8xyph@tanuki>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y0p2sxSR8Vs8xyph@tanuki>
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
X-List-Received-Date: Thu, 20 Oct 2022 13:06:45 -0000

On Sat, Oct 15, 2022 at 11:00:35AM +0200, Patrick Steinhardt wrote:
> On Thu, Oct 13, 2022 at 09:29:19AM +0800, Zhang Boyang wrote:
> > This patch add type infomation to heap regions. Currently there are four
> > types: GRUB_MM_SIZE_SMALL, GRUB_MM_SIZE_LARGE, GRUB_MM_CLASS_DATA,
> > GRUB_MM_CLASS_MODULE. Each heap region can have its own mask of
> > acceptable memory allocation types.
> >
> > The GRUB_MM_SIZE_* types denotes the relative size of an allocation.
> > Allocations lesser than GRUB_MM_GROW_SMALL belong to GRUB_MM_SIZE_SMALL,
> > otherwise they belong to GRUB_MM_SIZE_LARGE. Thus small and large chunks
> > can be separated into different heaps. This might help reduce heap
> > fragmentation.
> >
> > The GRUB_MM_CLASS_* types denotes whether an allocation is a module
> > segment. Module segments are allocated with GRUB_MM_CLASS_MODULE flag
> > set. Plain data chunks (and module metadata) are allocated with
> > GRUB_MM_CLASS_DATA flag set. Thus module segments and plain data chunks
> > can be separated into different heaps.
> >
> > On platforms with dynamic heap growth support, when heap space is
> > exhausted, a new region will be allocated from firmware. The new region
> > has same type flags as the allocation request itself. The size of new
> > region will be (size + align + GRUB_MM_MAX_COST) for GRUB_MM_SIZE_LARGE
> > requests, and (GRUB_MM_GROW_SMALL + GRUB_MM_MAX_COST) for
> > GRUB_MM_SIZE_SMALL requests, with GRUB_MM_MAX_COST denotes the extra
> > region management cost.
> >
> > On platforms without dynamic heap growth support, default heap will be
> > created with GRUB_MM_TYPE_ALL, so any type of allocation can be
> > fulfilled by default heap.
>
> I wonder whether we can again split this patch up into at least two
> parts: the first one that starts to round memory allocations, and then
> the second one to introduce memory types. The former would likely not be
> all that controversial. So by splitting this patch up we can already
> land the two patches to reorder disk cache invalidation and round
> requests, both of which should provide immediate benefit to users.
>
> The introduction of memory request types can then be discussed
> separately.

Yeah, I agree. Though first of all I would prefer fully understand all
pros and cons of memory request types in the bootloader. At this point
I would be more than happy if we simplify memory allocator/relocator than
add more futures to it. I think the bootloader does not need complicated
allocators covering all corner cases due to its quite short live time.
I prefer something which is simple and reliable. And probably fast...

Daniel

