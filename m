Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fGri8-00006R-DV
	for mharc-grub-devel@gnu.org; Thu, 10 May 2018 15:58:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48381)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fGri5-00004w-Vw
	for grub-devel@gnu.org; Thu, 10 May 2018 15:58:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fGri2-00076s-3G
	for grub-devel@gnu.org; Thu, 10 May 2018 15:58:42 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:47782)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fGri1-00075x-NI
	for grub-devel@gnu.org; Thu, 10 May 2018 15:58:38 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835510AbeEJT6c (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 10 May 2018 21:58:32 +0200
Date: Thu, 10 May 2018 21:58:32 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: alexander.boettcher@genode-labs.com
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: Multiboot ELF segment handling patch
Message-ID: <20180510195832.GM25320@router-fw-old.local.net-space.pl>
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
	<20180406122809.GA22814@router-fw-old.local.net-space.pl>
	<a2b0cff0-df48-20cc-7349-16e579f798b8@genode-labs.com>
	<20180417194011.GI21283@router-fw-old.local.net-space.pl>
	<ab777b5a-3c79-b08b-0b6b-a3692183ff2b@genode-labs.com>
	<20180424104257.GC13459@router-fw-old.local.net-space.pl>
	<ad0c869e-ac97-eaab-7413-166a487adb41@genode-labs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ad0c869e-ac97-eaab-7413-166a487adb41@genode-labs.com>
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
X-List-Received-Date: Thu, 10 May 2018 19:58:43 -0000

On Thu, Apr 26, 2018 at 11:55:22PM +0200, Alexander Boettcher wrote:
> On 24.04.2018 12:42, Daniel Kiper wrote:
> > On Mon, Apr 23, 2018 at 08:26:34PM +0200, Alexander Boettcher wrote:
> >> On 17.04.2018 21:40, Daniel Kiper wrote
> >>>> The overriden memory may contain device memory (vga text mode e.g.), which
> >>>> leads to strange boot behaviour.
> >>>
> >>> Have you been able to take a look at memory allocator/relocator code why
> >>> this happened?
> >>
> >> for me it looks like, that either already
> >> grub_relocator_alloc_chunk_addr or at latest
> >> grub_relocator_prepare_relocs should bail out with an error, if the
> >> memory range of the VGA memory (0xa0000 ++) is covered.
> >
> > Exactly!
> >
> >> What I don't know, respectively didn't found in the code, how and where
> >> this information about this VGA text memory area is excluded/reserved
> >> from the allocator/reallocator. Maybe you can give me a hint ?
> >
> > I have skimmed through the code and I think that you should take
> > a look at grub-core/kern/i386/pc/init.c, grub-core/kern/mm.c and
> > grub-core/lib/relocator.c. At first sight it looks that
> > grub-core/kern/i386/pc/init.c:grub_machine_init() is the
> > most interesting thing.
> >
> > I hope that helps. If you have further questions drop me a line.
> >
> > Thank you for taking a stab at this.
>
> The whole lower 1M physical memory is reserved and not available for use
> (done by grub-core/kern/i386/pc/init.c), but effectively ignored by
> grub_relocator_alloc_chunk_addr for the non relocatable case during
> multiboot segment load.
>
> The adjust_limits call in grub_relocator_alloc_chunk_addr mainly sets
> the min_addr to 0 and max_addr to end of physical memory. So
> grub_relocator_alloc_chunk_addr will ever find a piece of (higher)
> memory, mainly ignoring the target address (which is reserved, e.g.
> below 1M).
>
> The showcase code snippet below catches the case now. I don't know
> whether it is correct nor do I like it ...
>
> What do you think ?
>
>
> Alex
>
>
> --- a/grub-core/lib/relocator.c
> +++ b/grub-core/lib/relocator.c
> @@ -1226,7 +1237,7 @@ adjust_limits (struct grub_relocator *rel,
>  grub_err_t
>  grub_relocator_alloc_chunk_addr (struct grub_relocator *rel,
>  				 grub_relocator_chunk_t *out,
> -				 grub_phys_addr_t target, grub_size_t size)
> +				 grub_phys_addr_t target, grub_size_t size, int relocatable)
>  {
>    struct grub_relocator_chunk *chunk;
>    grub_phys_addr_t min_addr = 0, max_addr;
> @@ -1250,6 +1263,10 @@ grub_relocator_alloc_chunk_addr (struct
> grub_relocator *rel,
>  		(unsigned long long) min_addr, (unsigned long long) max_addr,
>  		(unsigned long long) target);
>
> +  if (!relocatable &&
> +      !malloc_in_range (rel, target, target + size, 1, size, chunk, 0, 1))
> +    return grub_error (GRUB_ERR_BUG, "target memory not available");
> +
>    do
>      {
>        /* A trick to improve Linux allocation.  */

AIUI grub_relocator_alloc_chunk_addr() should allocate memory region
with exact properties, i.e, target and size. So, I think that relocatable
argument does not make sense here. However, I have a feeling that this
piece of code is a problem:

1255          /* A trick to improve Linux allocation.  */
1256    #if defined (__i386__) || defined (__x86_64__)
1257          if (target < 0x100000)
1258            if (malloc_in_range (rel, rel->highestnonpostaddr, ~(grub_addr_t)0, 1,
1259                                 size, chunk, 0, 1))
1260              {
1261                if (rel->postchunks > chunk->src)
1262                  rel->postchunks = chunk->src;
1263                break;
1264              }
1265    #endif

There is a chance that if you comment it out then Multiboot/Multiboot2
will work as expected. If it is true then we have to think how to
fix it and do not break Linux boot.

Daniel

