Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLm10-0004sC-Fd
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 08:40:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35094)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLm0y-0004s2-Rr
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:40:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37215)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLm0x-0005lo-5j
 for grub-devel@gnu.org; Thu, 02 Sep 2021 08:40:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50410 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1966956AbhIBMkO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Sep 2021 14:40:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Sep 2021 14:40:12 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org,
 Leif Lindholm <leif@nuviainc.com>, Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3 2/6] mm: Allow dynamically requesting additional
 memory regions
Message-ID: <20210902124012.jg672of3psba4ie3@tomti.i.net-space.pl>
References: <cover.1629025332.git.ps@pks.im>
 <3f0ec2a76c1b3aa722efdd540b4d3ecce1789750.1629025332.git.ps@pks.im>
 <87sfyo5p3b.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87sfyo5p3b.fsf@dja-thinkpad.axtens.net>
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
X-List-Received-Date: Thu, 02 Sep 2021 12:40:21 -0000

On Thu, Sep 02, 2021 at 12:48:24AM +1000, Daniel Axtens wrote:
> Patrick Steinhardt <ps@pks.im> writes:
>
> > Currently, all platforms will set up their heap on initialization of the
> > platform code. While this works mostly fine, it poses some limitations
> > on memory management on us. Most notably, allocating big chunks of
> > memory in the gigabyte range would require us to pre-request this many
> > bytes from the firmware and add it to the heap from the beginning on
> > some platforms like EFI. As this isn't needed for most configurations,
> > it is inefficient and may even negatively impact some usecases when,
> > e.g., chainloading. Nonetheless, allocating big chunks of memory is
> > required sometimes, where one example is the upcoming support for the
> > Argon2 key derival function in LUKS2.
> >
> > In order to avoid pre-allocating big chunks of memory, this commit
> > implements a runtime mechanism to add more pages to the system. When a
> > given allocation cannot be currently satisfied, we'll call a given
> > callback set up by the platform's own memory management subsystem,
> > asking it to add a memory area with at least `n` bytes. If this
> > succeeds, we retry searching for a valid memory region, which should now
> > succeed.
> >
>
> I implemented this for ieee1275-powerpc. I set the initial memory claim
> to 1MB to match EFI and to exercise the code.
>
> Thoughts as I progressed:
>
>  - You probably need to think about how to satisfy requests with
>    particular alignments: currently there is no way to specify that with
>    the current interface, and I saw powerpc-ieee1275 return bunch of
>    allocations at e.g 0x2a561e which is not particularly well aligned!

I think at "firmware memory allocation" level we could always allocate
page aligned regions. Of course this may not satisfy allocations
aligned at larger values than a page. Though I think we can solve this
by allocating larger regions from firmware. Please look below for more
details...

>  - You haven't included in the calculations the extra space required for
>    mm housekeeping. For example, I'm seeing an allocation for 32kB be
>    requested via grub_mm_add_region_fn. I dutifully allocate 32kB, with
>    no alignment requirements, and pass that pointer to
>    grub_mm_init_region. grub_mm_init_region throws away bytes at the
>    start to get to GRUB_MM_ALIGN, then uses some bytes for the
>    grub_mm_header_t, then any actual allocation uses bytes for the
>    malloc metadata. So the actual underlying allocation cannot be
>    satisfied.
>
>    I think you get away with this on EFI because you use BYTES_TO_PAGES
>    and get page-aligned memory, but I think you should probably round up
>    to the next power of 2 for smaller allocations or to the next page or
>    so for larger allocations.

I think we could allocate at least e.g. 128 MiB from firmware if there is
not enough memory available in the GRUB mm. This way we would avoid frequent
calls to firmware and could satisfy requests for larger alignments.

>  - After fixing that in the ieee1275 code, all_functional_test
>    hangs trying to run the cmdline_cat test. I think this is from a slow
>    algorithm somewhere - the grub allocator isn't exactly optimised for
>    a proliferation of regions.

Could you try the solution proposed above? Maybe it will solve problem of
frequent additions of memory to the GRUB mm.

>  - I noticed that nearly all the allocations were under 1MB. This seems
>    inefficient for a trip out to firmware. So I made the ieee1275 code
>    allocate at least max(4MB, (size of allocation rounded up nearest
>    1MB) + 4kB). This makes the tests run with only the usual failures,
>    at least on pseries with debug on... still chasing some bugs beyond
>    that.

Yeah, this is similar to what I proposed above. Though I would want to see
larger numbers tested as I said earlier.

>  - The speed impact depends on the allocation size. I'll post something
>    on that tomorrow, hopefully, but larger minimum allocations work
>    noticably better.
>
>  - We only have 4GB max to play with because (at least) powerpc-ieee1275
>    is technically defined to be 32 bit. So I'm a bit nervous about
>    further large allocations unless we have a way to release them back
>    to _firmware_, not just to grub.

Ugh... This can be difficult. I am not sure the GRUB mm is smart enough
to release memory regions if they are not used anymore by it.

> I would think a better overall approach would be to allocate the 1/4 of
> ram when grub starts, and create a whole new interface for large slabs

I am not very happy with allocating 1/4 of memory at start of the day.
I think allocating larger chunks of memory from firmware should be
enough to make things working as expected.

> of memory that are directly allocated from, and directly returned to,
> the firmware.

Daniel

