Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4QTe-0007gr-De
	for mharc-grub-devel@gnu.org; Fri, 06 Apr 2018 08:28:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48818)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f4QTb-0007gB-Qi
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:28:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f4QTY-0007gI-L3
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:28:19 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:57830)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f4QTY-0007fD-4J
	for grub-devel@gnu.org; Fri, 06 Apr 2018 08:28:16 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835001AbeDFM2J (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Apr 2018 14:28:09 +0200
Date: Fri, 6 Apr 2018 14:28:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: alexander.boettcher@genode-labs.com
Cc: grub-devel@gnu.org
Subject: Re: Multiboot ELF segment handling patch
Message-ID: <20180406122809.GA22814@router-fw-old.local.net-space.pl>
References: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bff37177-f1b5-d1b2-aef4-622634d9d7fc@genode-labs.com>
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
X-List-Received-Date: Fri, 06 Apr 2018 12:28:21 -0000

On Thu, Mar 29, 2018 at 11:20:37AM +0200, Alexander Boettcher wrote:
> Hello,
>
> our project uses various (micro)kernels booted via GRUB2 using the
> Multiboot & Multiboot2 protocol. Some of the kernels have several ELF
> segments which are not necessarily placed close together.
>
> When booting such kernels with GRUB2 in BIOS legacy mode we observed
> that the screen shows colored blinking scrambled output, until the
> graphic drivers takes over. (Looks very fancy, but our customers don't
> like it ;-) ). We could track down the issue and have a fix for GRUB2,

That is sad... ;-)))

> which is attached.
>
> Can you please have a look and check regarding what should/could be
> changed to get it upstream? We did not test the dynamic relocation part,

Sure thing, please take a look below...

> since we have no such (kernel) setup. Thanks in advance.

You can use Xen (git://xenbits.xen.org/xen.git) for tests.
Just compile hypervisor without any tools and use xen.gz.
It produces nice output and you can see it is relocated or not.
Of course you have to use Multiboot2 protocol.

> Regards,
>
> Alex.
>
> --
> Alexander Boettcher
> Genode Labs
>
> http://www.genode-labs.com - http://www.genode.org -
> https://github.com/genodelabs/genode
>
> Genode Labs GmbH - Amtsgericht Dresden - HRB 28424 - Sitz Dresden
> Gesch??ftsf??hrer: Dr.-Ing. Norman Feske, Christian Helmuth


> From 605ca41045f97f92fb698ea49d7267e1cb29f40c Mon Sep 17 00:00:00 2001
> From: Alexander Boettcher <alexander.boettcher@genode-labs.com>
> Date: Tue, 20 Mar 2018 09:21:06 +0100
> Subject: [PATCH] multiboot: use per segment a separate relocator chunk
>
> If the segments are not dense packed, the original code set up a huge
> relocator chunk comprising all segments.
>
> During the final relocation in grub_relocator_prepare_relocs, the chunk
> is moved to its desired place and overrides memory which are actually not
> covered/touched by the specified segments.
>
> The overridden memory may contain reserved memory
> (vga text mode, acpi tables e.g.), which leads to strange boot behaviour.

Well, this should not happen. I think that this is GRUB2 memory
allocator and/or relocator issue. Both should not touch anything
which is not real RAM. If you know how to trigger this could you
dive in it a bit deeper and check why this happens? Otherwise we
will be hit by the issue sooner or later again. Even if this patch
in any form is accepted.

However, this does not mean that I will not take this patch. Though
it requires some tweaking.

First of all, lack of SOB.

> ---
>  grub-core/loader/multiboot_elfxx.c | 59 +++++++++++++++++++-------------------
>  1 file changed, 29 insertions(+), 30 deletions(-)
>
> diff --git a/grub-core/loader/multiboot_elfxx.c b/grub-core/loader/multiboot_elfxx.c
> index 67daf59..0d10c64 100644
> --- a/grub-core/loader/multiboot_elfxx.c
> +++ b/grub-core/loader/multiboot_elfxx.c
> @@ -57,7 +57,7 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>    char *phdr_base;
>    grub_err_t err;
>    grub_relocator_chunk_t ch;
> -  grub_uint32_t load_offset, load_size;
> +  grub_uint32_t load_size;
>    int i;
>    void *source;
>
> @@ -99,29 +99,6 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>
>    load_size = highest_load - mld->link_base_addr;
>
> -  if (mld->relocatable)
> -    {
> -      if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - load_size)
> -	return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or load size");
> -
> -      err = grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relocator), &ch,
> -					      mld->min_addr, mld->max_addr - load_size,
> -					      load_size, mld->align ? mld->align : 1,
> -					      mld->preference, mld->avoid_efi_boot_services);
> -    }
> -  else
> -    err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
> -					   mld->link_base_addr, load_size);
> -
> -  if (err)
> -    {
> -      grub_dprintf ("multiboot_loader", "Cannot allocate memory for OS image\n");
> -      return err;
> -    }
> -
> -  mld->load_base_addr = get_physical_target_address (ch);
> -  source = get_virtual_current_address (ch);
> -
>    grub_dprintf ("multiboot_loader", "link_base_addr=0x%x, load_base_addr=0x%x, "
>  		"load_size=0x%x, relocatable=%d\n", mld->link_base_addr,
>  		mld->load_base_addr, load_size, mld->relocatable);
> @@ -133,21 +110,44 @@ CONCAT(grub_multiboot_load_elf, XX) (mbi_load_data_t *mld)
>    /* Load every loadable segment in memory.  */
>    for (i = 0; i < ehdr->e_phnum; i++)
>      {
> -      if (phdr(i)->p_type == PT_LOAD)
> +      if (phdr(i)->p_type != PT_LOAD)
> +        continue;
> +
> +      if (mld->relocatable)
>          {
> +          if (load_size > mld->max_addr || mld->min_addr > mld->max_addr - load_size)
> +            return grub_error (GRUB_ERR_BAD_OS, "invalid min/max address and/or load size");
> +
> +          err = grub_relocator_alloc_chunk_align (GRUB_MULTIBOOT (relocator), &ch,
> +                                                  mld->min_addr, mld->max_addr - load_size,
> +                                                  phdr(i)->p_memsz, mld->align ? mld->align : 1,
> +                                                  mld->preference, mld->avoid_efi_boot_services);

If we have relocatable image with multiple PT_LOAD segments then
this means that all of them will be put in random places. And we
are able to pass only one load_base_addr value to the image (look
at multiboot_tag_load_base_addr in include/multiboot2.h). Hence,
image itself is able to calculate proper addresses only for one
segment. Not good... So, I think that the lowest segment should
be allocated first using grub_relocator_alloc_chunk_align() and
load_offset should be calculated. Then other segments should be
allocated using grub_relocator_alloc_chunk_addr() and loaded using
calculated offset. This way everything should work. Of course this
is not flexible as it should be. However, at first it is sufficient.
If somebody needs more flexible solution then he/she should extend
Multiboot2 protocol. No more no less.

> +        } else {
> +          err = grub_relocator_alloc_chunk_addr (GRUB_MULTIBOOT (relocator), &ch,
> +                                                 phdr(i)->p_paddr, phdr(i)->p_memsz);
> +        }

Daniel

